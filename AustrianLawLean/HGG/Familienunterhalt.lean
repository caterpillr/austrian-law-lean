import AustrianLawLean.HGG.Bezuege
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.ARG.Feiertage

/-!
# Heeresgebühren: Familienunterhalt, Partnerunterhalt und Wohnkostenbeihilfe (§§ 23 bis 26, 29 bis 32, 35, 54 HGG 2001)

Fassung: RIS, geltende Fassung am 11. Dezember 2026 (gelesen auf der RIS-Webseite am 11. 12. 2026), CC BY 4.0.
Heeresgebührengesetz 2001 (HGG 2001), BGBl. I Nr. 31/2001, Gesetzesnummer `20001214`: § 23 (`NOR40155501`, Fassung ab
1. 1. 2014), § 24 (`NOR40155502`, ab 1. 1. 2014), § 25 (`NOR40262481`, ab 1. 9. 2024), § 26 (`NOR40262482`, ab 1. 9. 2024),
§ 29 (`NOR40113024`, ab 1. 1. 2010), § 30 (`NOR40155503`, ab 1. 1. 2014), § 31 (`NOR40249194`, ab 1. 1. 2023), § 32
(`NOR40155504`, ab 1. 1. 2014), § 35 (`NOR40218289`, ab 1. 12. 2019), § 54 (`NOR40262484`, ab 1. 9. 2024). Ältere
Fassungen des § 31 zum Vergleich (historisch): `NOR40113026` (1. 1. 2010 bis 30. 11. 2019) und `NOR40218287` (1. 12. 2019 bis
31. 12. 2022). Beträge (Mindest- und Höchstbemessungsgrundlage, Grundgebührenpauschbetrag): Verordnung BGBl. II Nr. 220/2026,
siehe `HGG/Bezuege.lean`.

Zitate:
* **§ 23 Abs 1 bis 3 HGG 2001:** „(1) Familienunterhalt, Partnerunterhalt und Wohnkostenbeihilfe kann Anspruchsberechtigten
  gebühren, die den Grundwehrdienst oder den Wehrdienst als Zeitsoldat oder den Ausbildungsdienst leisten, auf deren Antrag
  und für die Dauer eines solchen Wehrdienstes, sofern nicht ausdrücklich anderes bestimmt ist. (2) Wird ein Antrag auf
  Zuerkennung von Familienunterhalt oder Partnerunterhalt oder Wohnkostenbeihilfe später als drei Monate nach Antritt des
  Wehrdienstes eingebracht, so beginnt der Anspruch auf diese Leistung erst mit dem der Antragstellung nachfolgenden
  Monatsersten. (3) Als Wirksamkeit der Einberufung nach diesem Hauptstück gilt 1. die erstmalige Erlassung des
  Einberufungsbefehles oder 2. die Kundmachung einer allgemeinen Bekanntmachung der Einberufung zum jeweiligen Wehrdienst
  nach Abs. 1.“
* **§ 24 Abs 1 und 3 HGG 2001:** „(1) Entstehen die Voraussetzungen für die Zuerkennung von Familienunterhalt oder
  Partnerunterhalt oder Wohnkostenbeihilfe während des Wehrdienstes, so beginnt der Anspruch auf diese Leistungen mit dem Tag
  des Entstehens der Voraussetzungen. Dies gilt auch bei einer Änderung oder einem Wegfall dieser Voraussetzungen.“ „(3) Wird
  ein Antrag auf Zuerkennung oder Erweiterung von Familienunterhalt oder Partnerunterhalt oder Wohnkostenbeihilfe im Falle des
  Abs. 1 später als drei Monate nach Entstehen oder Änderung der Voraussetzungen eingebracht oder erlangt die
  Verwaltungsbehörde im Falle des Abs. 2 später als drei Monate nach der entsprechenden Änderung der Voraussetzungen hievon
  Kenntnis, so beginnt der Anspruch auf neu entstandene oder höhere Leistungen erst mit dem der Antragstellung oder der
  Kenntnisnahme durch die Verwaltungsbehörde nachfolgenden Monatsersten.“
* **§ 25 Abs 1 HGG 2001:** „Anspruchsberechtigten gebührt Familienunterhalt 1. für den Ehegatten, 2. für Kinder, für die ihm
  oder einem nicht dauernd von ihm getrennt lebenden Ehegatten eine Familienbeihilfe auf Grund des
  Familienlastenausgleichsgesetzes 1967, BGBl. Nr. 376, oder eine gleichartige ausländische Beihilfe gewährt wird, und 3. für
  andere Personen, sofern er ihnen auf Grund einer im Familienrecht begründeten gesetzlichen Verpflichtung Unterhalt zu leisten
  hat.“
* **§ 26 Abs 1 Satz 2 und 3 HGG 2001:** „Als Grundbetrag ist das durchschnittliche monatliche Nettoeinkommen der letzten drei
  Kalendermonate vor der Wirksamkeit der Einberufung heranzuziehen. Auf Antrag ist das durchschnittliche monatliche
  Nettoeinkommen der letzten zwölf Kalendermonate für die Berechnung des Grundbetrages heranzuziehen.“
* **§ 26 Abs 5 HGG 2001:** „Als Zuschläge gebühren zur Berücksichtigung des aliquoten Teiles der sonstigen Bezüge folgende
  Hundertsätze des Grundbetrages 1. 4,25 vH bei sonstigen Bezügen von höchstens einem halben Monatsbezug, 2. 8,5 vH bei
  sonstigen Bezügen von höchstens einem Monatsbezug, 3. 12,75 vH bei sonstigen Bezügen von höchstens eineinhalb
  Monatsbezügen und 4. 17 vH bei sonstigen Bezügen von mehr als eineinhalb Monatsbezügen.“
* **§ 29 HGG 2001:** „(1) Als Mindestbemessungsgrundlage für den Familienunterhalt und Partnerunterhalt sind 48 vH des
  Bezugsansatzes, als Höchstbemessungsgrundlage 218 vH des Bezugsansatzes heranzuziehen. (2) Ist die nach den §§ 26 bis 28
  ermittelte Bemessungsgrundlage geringer als die Mindestbemessungsgrundlage oder kann keine Bemessungsgrundlage ermittelt
  werden, so ist der Familienunterhalt und Partnerunterhalt nach der Mindestbemessungsgrundlage zu bemessen. (3) Ist die nach
  den §§ 26 bis 28 ermittelte Bemessungsgrundlage höher als die Höchstbemessungsgrundlage, so ist der Familienunterhalt und
  Partnerunterhalt nach der Höchstbemessungsgrundlage zu bemessen.“
* **§ 30 Abs 1 bis 4 HGG 2001:** „(1) Bei der Bemessung des Familienunterhaltes und des Partnerunterhaltes sind je
  Kalendermonat zu veranschlagen 1. für den Ehegatten oder eingetragenen Partner, der jeweils nicht dauernd vom
  Anspruchsberechtigten getrennt lebt, 50 vH der Bemessungsgrundlage, 2. für jede andere Person, für die ein Anspruch auf
  Familienunterhalt oder Partnerunterhalt besteht und die zum Haushalt des Anspruchsberechtigten gehört oder in seinem
  Haushalt lebt, je 10 vH der Bemessungsgrundlage und 3. für jede andere Person, für die ein Anspruch auf Familienunterhalt
  oder Partnerunterhalt besteht, der vom Anspruchsberechtigten zu leistende Unterhalt, jedoch nicht mehr als 20 vH der
  Bemessungsgrundlage. (2) Fällt ein Familienunterhalt oder Partnerunterhalt nach Abs. 1 Z 1 nicht an, so erhöht sich der für
  Personen nach Abs. 1 Z 2 insgesamt gebührende Familienunterhalt je Kalendermonat um 30 vH der Bemessungsgrundlage. (3)
  Gehören zum Haushalt des Anspruchsberechtigten nur Kinder und ist der Anspruchsberechtigte der einzige
  Unterhaltsverpflichtete, so erhöht sich der Anspruch nach Abs. 2 um die nachgewiesenen Mehrkosten bis zur Höhe jenes
  Betrages, der dem Ehegatten und den Kindern zusammen zustehen würde. (4) Der Familienunterhalt und der Partnerunterhalt
  dürfen gemeinsam in keinem Fall 80 vH der Bemessungsgrundlage je Kalendermonat übersteigen. Die Ansprüche nach den Abs. 1
  bis 3 sind, sofern sie insgesamt 80 vH der Bemessungsgrundlage überschreiten würden, verhältnismäßig zu kürzen.“
* **§ 31 Abs 1 HGG 2001:** „Mit der Wohnkostenbeihilfe sind Anspruchsberechtigten jene Kosten abzugelten, die ihnen
  nachweislich während des Wehrdienstes für die erforderliche Beibehaltung jener eigenen Wohnung entstehen, in der sie nach
  den Bestimmungen des Meldegesetzes 1991 (MeldeG), BGBl. Nr. 9/1992, gemeldet sind. Als eigene Wohnung gelten
  Räumlichkeiten, 1. die der Anspruchsberechtigte als Eigentümer oder Miteigentümer oder Hauptmieter oder Untermieter oder im
  Rahmen anderer vergleichbarer entgeltlicher Rechtsgeschäfte bewohnt, oder 2. die der Anspruchsberechtigte als Heimplatz zum
  Zweck der Absolvierung einer Ausbildung benötigt und deren Nutzung er für die Dauer seiner Anspruchsberechtigung nicht ruhend
  stellen kann.“
* **§ 31 Abs 2 HGG 2001 (Z 1 bis 5):** „1. Ein Anspruch besteht nur für jene Wohnung, in der der Anspruchsberechtigte bereits
  zum Zeitpunkt der Wirksamkeit der Einberufung gegen Entgelt gewohnt hat. 2. Kein Anspruch besteht, wenn das Mietverhältnis
  in jener Wohnung begründet wurde, in welcher der Anspruchsberechtigte zum Zeitpunkt der Vollendung seines 14. Lebensjahres
  gemeldet war, es sei denn es handelt sich hiebei um Räumlichkeiten, die eine abgeschlossene Einheit bilden, in denen der
  Anspruchsberechtigte einen selbständigen Haushalt führt. 3. Wurde der Erwerb einer Wohnung nachweislich bereits vor dem
  Zeitpunkt nach Z 1 eingeleitet, so besteht ein Anspruch auch dann, wenn die Wohnung erst nach diesem Zeitpunkt bezogen
  wird. 4. Hat der Anspruchsberechtigte nach dem Zeitpunkt nach Z 1 eine andere eigene Wohnung bezogen und sich in dieser
  Wohnung gemeldet, so gebühren, sofern nicht Z 3 anzuwenden ist, an Stelle der Kosten für diese Wohnung die ehemaligen
  Kosten jener eigenen Wohnung, in der der Anspruchsberechtigte zu diesem Zeitpunkt gewohnt hat. 5. Ein Anspruch besteht auch
  dann, wenn das Nutzungsrecht des Anspruchsberechtigten an der Wohnung erst nach dem Zeitpunkt nach Z 1 durch Eintritt in den
  Mietvertrag nach § 14 Abs. 2 des Mietrechtsgesetzes (MRG), BGBl. Nr. 520/1981, oder sonstigen Übergang von Todes wegen oder
  auf Grund einer Ehescheidung oder Auflösung einer eingetragenen Partnerschaft entstanden ist.“
* **§ 31 Abs 3 HGG 2001 (Z 4 und Schluss):** „4. ein Grundgebührenpauschbetrag in der Höhe von 0,7 vH des Bezugsansatzes pro
  Kalendermonat. In den Fällen des Abs. 1 Z 1 sind die Kosten nur anteilig abzugelten gemessen am Eigentumsanteil des
  Anspruchsberechtigten oder an der Anzahl der weiteren Mieter oder sonstigen Personen, die sich an den Haushaltskosten
  beteiligen. Allfällige Mieteinnahmen des Anspruchsberechtigten sind entsprechend abzuziehen.“
* **§ 32 HGG 2001:** „(1) Anspruchsberechtigten, die Anspruch auf Familienunterhalt oder Partnerunterhalt für Personen
  haben, mit denen sie im gemeinsamen Haushalt leben, gebührt die Wohnkostenbeihilfe bis zur Höhe von 20 vH der
  Bemessungsgrundlage für den Familienunterhalt. (2) Verfügt der Ehegatte oder eingetragene Partner des Anspruchsberechtigten
  über eigene Einkünfte, so vermindert sich der Anspruch nach Abs. 1 um jenen Betrag, um den diese Einkünfte monatlich den
  nach § 26 Abs. 5 des Pensionsgesetzes 1965 (PG. 1965), BGBl. Nr. 340, gebührenden Mindestsatz übersteigen.“ […] „(3)
  Anspruchsberechtigten, die keinen Anspruch auf Familienunterhalt oder Partnerunterhalt für Personen, mit denen sie im
  gemeinsamen Haushalt leben, oder überhaupt keinen Anspruch auf solche Geldleistungen haben, gebührt die Wohnkostenbeihilfe
  bis zur Höhe von 30 vH jener Bemessungsgrundlage, die für sie im Falle eines Anspruches auf Familienunterhalt oder
  Partnerunterhalt maßgeblich ist oder wäre. Familienunterhalt, Partnerunterhalt und Wohnkostenbeihilfe dürfen jedoch insgesamt
  diese Bemessungsgrundlage nicht übersteigen.“
* **§ 35 Abs 3 Satz 1 HGG 2001:** „Der Familienunterhalt, Partnerunterhalt und die Wohnkostenbeihilfe sind am 15. jeden
  Monates auszuzahlen.“
* **§ 54 Abs 1 Satz 1 HGG 2001:** „Fällt ein in diesem Bundesgesetz normierter Auszahlungstag auf einen Samstag, Sonntag
  oder gesetzlichen Feiertag, so sind diese Beträge an jenem Tag auszuzahlen, der diesem Auszahlungstag unmittelbar vorangeht
  und nicht selbst ein Samstag, Sonntag oder gesetzlicher Feiertag ist.“
* **§ 31 Abs 2 HGG 2001 in der Fassung bis 30. 11. 2019 (`NOR40113026`, historisch):** „Als eigene Wohnung gelten
  Räumlichkeiten, die eine abgeschlossene Einheit bilden und in denen der Anspruchsberechtigte einen selbständigen Haushalt
  führt. Gehören die Räumlichkeiten zu einem Wohnungsverband, so müssen sie eine selbständige Benützbarkeit ohne
  Beeinträchtigung der anderen im Wohnungsverband liegenden Wohnungen gewährleisten.“
* **§ 31 Abs 2 Z 2 HGG 2001 in der Fassung vom 1. 12. 2019 bis 31. 12. 2022 (`NOR40218287`, historisch):** „die der
  Anspruchsberechtigte als Eigentümer oder Miteigentümer oder Hauptmieter bewohnt, jeweils mit weiteren Personen als
  Miteigentümer oder Haupt- oder Untermieter oder sonstigen Personen, die sich an den Haushaltskosten beteiligen, oder“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt auf der RIS-Webseite (11. 12. 2026): VwGH, Norm HGG 2001 mit den Suchworten Familienunterhalt oder
Wohnkostenbeihilfe (31 Treffer), Norm HGG 2001 § 23 (3 Treffer), § 30 (0 Treffer) und § 32 (1 Treffer); gelesen die Volltexte von Ra 2020/11/0191, 2013/11/0096, 2012/11/0150 und 2012/16/0052 sowie
die Rechtssätze unten. Keine Entscheidung unter den Treffern legt die Rechnung des § 30 (Hundertsätze, Kürzung auf 80 vH)
oder die Frist des § 23 Abs 2 aus.

* **VwGH 24. 1. 2023, Ra 2020/11/0191** (ECLI:AT:VWGH:2023:RA2020110191.L00; Rechtssätze .L01 und .L03), zu § 31 Abs 1 Z 2 in der Fassung BGBl. I Nr. 102/2019 (heute gleichlautend § 31 Abs 2 Z 3): »Im Revisionsfall ist vielmehr allein
  entscheidend, ob und wann der Revisionswerber erstmals den späteren Vermietern gegenüber nachweislich verbindlich erklärt
  hat, die verfahrensgegenständliche Wohnung mieten zu wollen. Erst wenn feststeht, wann der Revisionswerber eine
  entsprechende, seinen Bindungswillen zum Ausdruck bringende Offerte abgegeben hat, kann beurteilt werden, ob der Erwerb
  dieser Mietwohnung vor der Erlassung des Einberufungsbefehls eingeleitet wurde.« Dass die Vermieter die Wohnung erst nach
  der Zustellung des Einberufungsbefehls kauften und der schriftliche Mietvertrag noch später geschlossen wurde, war danach
  ohne Bedeutung (Rn 12). **Rechtsprechungssatz** im Modell: `vwgh_offerte_entscheidet` (liegt die Offerte vor der Einberufung,
  ändert kein Vertragstag das Ergebnis). Ein Vertrag vor der Einberufung leitet den Erwerb ebenfalls ein (Lesart (7)). Der
  VwGH hob die Entscheidung auf, weil der Tag der Offerte nicht festgestellt war; das Beispiel `vwgh_offerte_beide_varianten`
  rechnet mögliche Tage (**Anwendung**, keine Entscheidung des VwGH). Die Entscheidung betrifft eine Mietwohnung; für den Kauf
  ist die Regel eine **Analogie**.
* **VwGH 9. 2. 2015, 2013/11/0096** (Entscheidung ECLI:AT:VWGH:2015:2013110096.X00, Rechtssatz .X01): Rechtssatz: »Der Zweck der Wohnkostenbeihilfe liegt darin, dem Präsenzdienst(Zivildienst-)leistenden die Beibehaltung seiner Wohnung während der Dauer des Dienstes zu sichern«; ein mündlicher Mietvertrag kann den Anspruch tragen, »dies gilt sowohl für Haupt- als auch für Untermietverträge« (Entscheidung
  .X00, Punkt 2.1). Die heutige Fassung nennt den Untermieter ausdrücklich (§ 31 Abs 1 Z 1); im Modell `Titel.untermiete`.
* **VwGH 23. 9. 2014, 2012/11/0150** (ECLI:AT:VWGH:2014:2012110150.X01), zur Fassung bis 2019: »Die für die Erlangung der Wohnkostenbeihilfe erforderliche "eigene Wohnung" im Sinne des § 31 Abs. 1 erster Satz und Abs. 2 HGG 2001 setzt eine abgeschlossene Einheit von Räumlichkeiten, in denen ein selbständiger Haushalt geführt wird, voraus« […] »Diese
  Voraussetzungen fehlen jedenfalls dann, wenn Küche, Bad und WC von verschiedenen Personen (Mitbewohnern bzw. Haupt- und
  Untermieter) gemeinsam benützt werden«. Siehe die Spannung unten.
* **VwGH 26. 4. 2013, 2011/11/0188** (ECLI:AT:VWGH:2013:2011110188.X02): »§ 32 Abs. 1 und Abs. 3 HGG 2001 regelt das Ausmaß der
  Wohnkostenbeihilfe und stellt nur insofern auf einen gemeinsamen Haushalt eines Präsenz- oder Zivildieners und seiner
  Lebensgefährtin ab. Ein gemeinsamer Haushalt setzt nach der Rechtsprechung jedenfalls eine auf längere Zeit berechnete
  Wohn- und Wirtschaftsgemeinschaft« […] „voraus“. Ob ein gemeinsamer Haushalt besteht, ist im Modell keine Rechnung, sondern
  die Wahl des Falls in `Ausmass`.
* **VwGH 29. 9. 2005, 2003/11/0164** (ECLI:AT:VWGH:2005:2003110164.X01): Familienunterhalt und Wohnkostenbeihilfe gebühren nur Personen, die Präsenz- oder Ausbildungsdienst leisten; der Rechtssatz stützt das auf § 1 Abs 1 und § 2 Abs 2 Z 3 und ergänzend auf § 23 Abs 1, »der die Gewährung von
  Familienunterhalt und Wohnkostenbeihilfe nur für die Dauer des dort näher bezeichneten Wehrdienstes vorsieht« (der Wortlaut
  des § 23 Abs 1: „für die Dauer eines solchen Wehrdienstes“). Bestätigt den Wortlaut; Quelle, kein eigener Satz.

## Spannungen

### Die „eigene Wohnung“ verlangt keine abgeschlossene Einheit mehr
**Art:** Novelle

**Wortlaut:** § 31 Abs 1 Satz 2 Z 1 HGG 2001 in der Fassung ab 1. 1. 2023: „Als eigene Wohnung gelten Räumlichkeiten, 1. die der
Anspruchsberechtigte als Eigentümer oder Miteigentümer oder Hauptmieter oder Untermieter oder im Rahmen anderer
vergleichbarer entgeltlicher Rechtsgeschäfte bewohnt“ (`NOR40249194`); bis 30. 11. 2019: „Als eigene Wohnung gelten
Räumlichkeiten, die eine abgeschlossene Einheit bilden und in denen der Anspruchsberechtigte einen selbständigen Haushalt
führt.“ (`NOR40113026`); dazwischen, vom 1. 12. 2019 bis 31. 12. 2022, galt ohne abgeschlossene Einheit nur als eigene
Wohnung, was der Anspruchsberechtigte „als Eigentümer oder Miteigentümer oder Hauptmieter bewohnt, jeweils mit weiteren
Personen als Miteigentümer oder Haupt- oder Untermieter oder sonstigen Personen, die sich an den Haushaltskosten beteiligen“
(`NOR40218287`); diese Fassung nennt Untermieter nur als Mitbewohner eines Eigentümers oder Hauptmieters, als Rechtsgrund des
Anspruchsberechtigten selbst ist die Untermiete erst seit 1. 1. 2023 genannt.

**Rechtsprechung:** VwGH 23. 9. 2014, 2012/11/0150: „Diese Voraussetzungen fehlen jedenfalls dann, wenn Küche, Bad und WC von
verschiedenen Personen (Mitbewohnern bzw. Haupt- und Untermieter) gemeinsam benützt werden, selbst wenn diese - nach ihrem
Selbstverständnis - eigene Haushalte führen“ (zur Fassung bis 2019; der Untermieter einer Wohnung seines Bruders bekam keine
Wohnkostenbeihilfe). Eine Entscheidung zur Fassung ab 2023 wurde unter den 31 Treffern nicht gefunden.

**Modell:** folgt dem heutigen Wortlaut: Wer als Untermieter in einer gemeinsam genutzten Wohnung wohnt, hat eine eigene Wohnung,
die Kosten werden anteilig abgegolten (§ 31 Abs 3 vorletzter Satz). `spannung_untermiete_wohngemeinschaft` zeigt den
Sachverhalt von 2012/11/0150 nach beiden Fassungen: früher keine eigene Wohnung, heute Anspruch (unter der Annahme, dass es
nicht die Wohnung ist, in der er mit 14 gemeldet war; der Sachverhalt sagt das nicht). Die abgeschlossene Einheit
kommt im heutigen Wortlaut nur noch in der Ausnahme des Abs 2 Z 2 (Wohnung, in der man mit 14 gemeldet war) vor.

## Befunde

* **Ein Tag zu spät kostet fast vier Monate (`antrag_grenze`, `verspaetet_monatserster`, `verspaetet_nach_antrag`):** Wer am
  6. 7. 2026 einrückt und den Antrag am 6. 10. 2026 stellt, bekommt Familienunterhalt oder Wohnkostenbeihilfe ab dem 6. 7. 2026;
  wer ihn am 7. 10. 2026 stellt, erst ab 1. 11. 2026 (§ 23 Abs 2). Bei einem Grundwehrdienst bis 5. 1. 2027 bleiben dann zwei
  Monate und fünf Tage. Die beiden allgemeinen Sätze sind *ausgewiesen*: Sie folgen unmittelbar aus `folgemonatserster`
  (der Befund ist die Grenze an einem Tag, die von Lesart (1) abhängt). Dieselbe Regel gilt nach dem Wortlaut des § 24 Abs 3
  für Änderungen während des Dienstes (`gleiche_regel_bei_aenderung` zeigt nur, dass beide Definitionen gleich gebaut sind).
* **Partner und drei Kinder sind genau die Obergrenze (`partner_drei_kinder_genau_achtzig`, `viertes_kind_bringt_nichts`,
  `hoechstens_achtzig`):** Für jede Bemessungsgrundlage ergeben Ehegatte (50 vH) und drei Kinder im Haushalt (je 10 vH) genau
  80 vH (*ausgewiesen*: die Rechnung 50 + 3 · 10 = 80 aus § 30 Abs 1); ein viertes Kind ändert den Familienunterhalt nicht mehr, weil § 30 Abs 4 auf 80 vH kürzt. Der Familienunterhalt
  übersteigt nie 80 vH (kaufmännisch auf Cent gerundet).
* **Mehr Angehörige im Haushalt geben nie weniger (`mehr_im_haushalt_nie_weniger`):** für jede Bemessungsgrundlage und jede
  Zusammensetzung der übrigen Angehörigen.
* **Ohne Partner: 40 vH für das erste Kind, mit Mehrkosten nach Lesart (4) bis 60 vH (`alleinerziehend_grenze`,
  `mehrkosten_lesarten`):** § 30 Abs 2 erhöht um 30 vH, Abs 3 um die nachgewiesenen Mehrkosten „bis zur Höhe jenes Betrages,
  der dem Ehegatten und den Kindern zusammen zustehen würde“. Das Modell begrenzt den erhöhten Anspruch auf diesen Betrag
  (60 vH bei einem Kind); nach der Gegenlesart sind die Mehrkosten selbst bis zu diesem Betrag zu ersetzen (dann bis zur Grenze
  von 80 vH des Abs 4). Bei 1 000 € Bemessungsgrundlage, einem Kind und 300 € Mehrkosten: 600 € gegen 700 €.
* **Wohnkostenbeihilfe ohne Familie: höchstens 30 vH der Bemessungsgrundlage, ohne Einkommen also 507,22 €
  (`wkb_mindestbemessungsgrundlage_2026`, `wkb_hoechstens_dreissig`):** Wer vor dem Dienst kein Einkommen hatte (Mindestbemessungsgrundlage 1 690,73 €), bekommt ab 1. 7. 2026 höchstens 30 vH,
  507,22 € im Monat; Kosten von 507,21 € werden voll ersetzt, ab 507,23 € nur 507,22 €.
* **Familienunterhalt und Wohnkostenbeihilfe zusammen höchstens die Bemessungsgrundlage (`wkb_mit_unterhalt_gedeckelt`,
  `wkb_und_familienunterhalt`):** Im Fall des § 32 Abs 3 kürzt die Wohnkostenbeihilfe, was der Familienunterhalt schon
  ausschöpft; für jede Bemessungsgrundlage, alle Kosten und alle Angehörigen auch nach dem Runden.
* **Liegt die Offerte vor der Einberufung, entscheidet sie, nicht der spätere Mietvertrag (`vwgh_offerte_entscheidet`,
  `vwgh_offerte_beide_varianten`):** siehe Rechtsprechung. Ein Vertrag vor der Einberufung genügt im Modell ebenso (Lesart (7));
  eine Eingabe mit einer Offerte nach einem früheren Vertrag ist widersprüchlich und wird nicht abgefangen.
* **Der Offen-Ausgang ist ehrlich (`anspruch_monoton_exakt`, `feststehend_vor_offen`):** Für alle Tatsachen ist die Prüfung dem
  Grunde nach monoton in der einen Wertung (abgeschlossene Einheit, § 31 Abs 2 Z 2), und „offen“ kommt genau dann heraus, wenn
  zwei Entscheidungen der Wertung verschieden ausgehen (`anspruch_offen_gdw`). Ein feststehender Mangel schlägt die offene Wertung.
* **Auszahlung am 15., sonst davor (`auszahlungstag_beispiele`):** Der 15. 8. 2026 ist ein Samstag und Feiertag, ausgezahlt wird
  am 14. 8. 2026; der 15. 11. 2026 ist ein Sonntag, ausgezahlt wird am 13. 11. 2026.

**Annahmen (Lesarten):** (1) „Später als drei Monate nach“ einem Tag: Die drei Monate enden an dem Tag, der durch seine Zahl dem
Ausgangstag entspricht (Klemmregel im kürzeren Monat, `plusMonate`); ein Antrag an diesem Tag ist noch rechtzeitig. Fällt das
Fristende auf einen Samstag, Sonntag oder Feiertag, verschiebt es sich nicht (die Frist entscheidet über den Anspruch, § 33
Abs 2 AVG wird nicht angewandt; `frist_ende_samstag`). (2) Wer
rechtzeitig beantragt, hat den Anspruch ab dem Antritt (§ 23 Abs 1 „für die Dauer eines solchen Wehrdienstes“). (3) § 26 Abs 5:
Die sonstigen Bezüge werden für ein Jahr mit dem Monatsbezug verglichen; ohne sonstige Bezüge gibt es keinen Zuschlag
(„allfälligen Zuschlägen“ in Abs 1). (4) § 30 Abs 2 erhöht nur, wenn es Personen nach Abs 1 Z 2 gibt (es erhöht
sich der „für Personen nach Abs. 1 Z 2 insgesamt gebührende Familienunterhalt“). § 30 Abs 3: Die Grenze „jenes Betrages, der dem Ehegatten und den Kindern zusammen
zustehen würde“ ist 50 vH plus 10 vH je Kind, und sie begrenzt den erhöhten Anspruch; die Mehrkosten erhöhen also um
höchstens 20 vH. Gegenlesart: Sie begrenzt die Mehrkosten selbst (`rohGegenlesart`, `mehrkosten_lesarten`); Materialien
wurden dazu nicht gelesen. (5) § 32 Abs 2: Vermindert wird
der „Anspruch nach Abs. 1“, also die Beihilfe selbst (Kosten, höchstens 20 vH), nicht nur die Obergrenze
(`lesart_verminderung`). (6) „Gesetzlicher Feiertag“ in § 54 Abs 1: die Feiertage des § 7 Abs 2 ARG (`ARG.Feiertage.istFeiertag`;
**Analogie**, das HGG zählt sie nicht auf). (7) Der Erwerb ist „vor dem Zeitpunkt nach Z 1 eingeleitet“, wenn die Offerte vor
dem Tag der Erlassung des Einberufungsbefehls liegt; eine Offerte am selben Tag genügt im Modell nicht (der Tag ist nicht
geteilt). Ist der Bescheid zugestellt worden, rechnen die Beispiele mit dem Tag der Zustellung als Tag der Erlassung. Ein
Vertragsabschluss vor diesem Tag leitet den Erwerb ebenso ein (er setzt eine verbindliche Erklärung voraus). (8)
Beträge in Cent, Zwischenwerte in Cent mal Prozent; gerundet wird am Ende kaufmännisch auf Cent (§ 54 Abs 3). (9) § 31 Abs 3
vorletzter Satz: „die Kosten“ umfassen auch den Grundgebührenpauschbetrag (Z 4); auch er wird anteilig abgegolten.
„Allfällige Mieteinnahmen … sind entsprechend abzuziehen“: Das Modell zieht die Mieteinnahmen des Anspruchsberechtigten
voll vom anteiligen Betrag ab (`kosten`). (10) Ein
`Anspruch.ja` setzt voraus, dass die Beibehaltung „erforderlich“ ist und die Kosten „nachweislich“ entstehen; beides prüft das
Modell nicht.

## Nicht modelliert

* Das Nettoeinkommen selbst (§ 26 Abs 2 bis 4 und 6, § 27 für Selbständige, § 28), die Aufgliederung und die verhältnismäßige
  Kürzung je Person (§ 30 Abs 4 Satz 2, § 33 Abs 3), mehrere Anspruchsberechtigte für dieselbe Person (§ 30 Abs 5).
* Die Vaterschaftsfeststellung (§ 25 Abs 2 und 3), der Partnerunterhalt nach Auflösung (§ 25 Abs 4 Z 2), die Fortgeltung bei
  anschließendem Wehrdienst (§ 24 Abs 4), Zeiten außerhalb der Dienstzeit (§ 2 Abs 2 Z 3).
* Der Mindestsatz nach § 26 Abs 5 PG 1965 und die Einkünfte des Ehegatten (§ 32 Abs 2): Der übersteigende Betrag ist eine
  Eingabe.
* Beim Wohnungswechsel (§ 31 Abs 2 Z 4) die Höhe nach den ehemaligen Kosten (dem Grunde nach modelliert), der Heimplatz im
  Einzelnen (Abs 1 Z 2), die Frage, ob die Beibehaltung „erforderlich“ ist und Kosten „nachweislich“ entstehen (Lesart (10)).
* Verfahren (§§ 33, 34) steht in `HGG.Pflichten`; Auszahlung an wen (§ 35 Abs 1 bis 2), Dienstfreistellung (§ 54 Abs 1 Satz 2), Übergenuss (§ 55),
  Verjährung (§ 56a).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23 bis 26, 29 bis 32, 35, 54 HGG 2001, VwGH Ra 2020/11/0191, 2012/11/0150 | `verspaetet_nach_antrag`, `viertes_kind_bringt_nichts`, `mehr_im_haushalt_nie_weniger`, `mehrkosten_lesarten`, `wkb_und_familienunterhalt`, `anspruch_offen_gdw`

namespace AustrianLawLean.HGG.Familienunterhalt

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Wertung
open GehG.Bezuege (rundeKaufm folgemonatserster vorherArbeitstag)
open HGG.Bezuege

/-- Kaufmännisches Runden ist monoton. -/
theorem rundeKaufm_mono (a b n : Nat) (h : a ≤ b) : rundeKaufm a n ≤ rundeKaufm b n := by
  unfold rundeKaufm
  exact Nat.div_le_div_right (by omega)

/-! ## Beginn des Anspruchs (§ 23 Abs 2, § 24 Abs 1 und 3) -/

/-- Liegt der Antrag `antrag` später als drei Monate nach dem Tag `ereignis` (Lesart (1))? -/
def spaeterAlsDreiMonate (ereignis antrag : Datum) : Bool := lt (plusMonate ereignis 3) antrag

/-- § 23 Abs 1 und 2: Beginn des Anspruchs auf Familienunterhalt, Partnerunterhalt oder Wohnkostenbeihilfe bei Antritt am Tag
    `antritt` und Antrag am Tag `antrag`: rechtzeitig ab dem Antritt (Lesart (2)), sonst ab dem folgenden Monatsersten. -/
def anspruchsbeginn (antritt antrag : Datum) : Datum :=
  if spaeterAlsDreiMonate antritt antrag then folgemonatserster antrag else antritt

/-- § 24 Abs 1 und 3: Beginn bei Entstehen oder Erweiterung der Voraussetzungen während des Dienstes. -/
def beginnBeiAenderung (entstehen antrag : Datum) : Datum :=
  if spaeterAlsDreiMonate entstehen antrag then folgemonatserster antrag else entstehen

/-- § 24 Abs 3 wiederholt für Änderungen die Regel des § 23 Abs 2 (Ausgangstag ist das Entstehen statt des Antritts).
    *Ausgewiesen:* beide Definitionen sind gleich gebaut. -/
theorem gleiche_regel_bei_aenderung : beginnBeiAenderung = anspruchsbeginn := rfl

/-- **Befund, Grenze beidseitig:** Antritt 6. 7. 2026; Antrag am 6. 10. 2026: Anspruch ab 6. 7. 2026; Antrag am 7. 10. 2026: erst
    ab 1. 11. 2026. Im kürzeren Monat (Antritt 30. 11. 2026) endet die Frist am 28. 2. 2027. -/
theorem antrag_grenze :
    anspruchsbeginn ⟨2026, 7, 6⟩ ⟨2026, 10, 6⟩ = ⟨2026, 7, 6⟩ ∧
    anspruchsbeginn ⟨2026, 7, 6⟩ ⟨2026, 10, 7⟩ = ⟨2026, 11, 1⟩ ∧
    anspruchsbeginn ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = ⟨2026, 11, 30⟩ ∧
    anspruchsbeginn ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = ⟨2027, 4, 1⟩ := by decide

/-- Lesart (1), Fristende am Wochenende: Antritt 7. 8. 2026, die drei Monate enden am Samstag 7. 11. 2026; ein Antrag am
    Montag 9. 11. 2026 ist verspätet, der Anspruch beginnt am 1. 12. 2026. -/
theorem frist_ende_samstag :
    wochentag ⟨2026, 11, 7⟩ = 5 ∧
    anspruchsbeginn ⟨2026, 8, 7⟩ ⟨2026, 11, 7⟩ = ⟨2026, 8, 7⟩ ∧
    anspruchsbeginn ⟨2026, 8, 7⟩ ⟨2026, 11, 9⟩ = ⟨2026, 12, 1⟩ := by decide

/-- Wer zu spät beantragt, hat den Anspruch immer erst ab einem Monatsersten. -/
theorem verspaetet_monatserster (antritt antrag : Datum) (h : spaeterAlsDreiMonate antritt antrag = true) :
    (anspruchsbeginn antritt antrag).tag = 1 := by
  simp only [anspruchsbeginn, h, ↓reduceIte, folgemonatserster]
  split <;> rfl

/-- Wer zu spät beantragt, bekommt nichts für die Zeit bis einschließlich des Antragstags: Der Beginn liegt nach dem Antrag. -/
theorem verspaetet_nach_antrag (antritt antrag : Datum) (h : spaeterAlsDreiMonate antritt antrag = true) :
    lt antrag (anspruchsbeginn antritt antrag) = true := by
  simp only [anspruchsbeginn, h, ↓reduceIte, folgemonatserster]
  split <;> simp [lt] <;> omega

/-! ## Bemessungsgrundlage (§ 26 Abs 1 und 5, § 29) -/

/-- § 26 Abs 1 Satz 2 und 3: Grundbetrag, der Durchschnitt der monatlichen Nettoeinkommen (Cent) der letzten drei, auf Antrag
    zwölf Kalendermonate, kaufmännisch auf Cent gerundet (§ 54 Abs 3). -/
def grundbetrag (monate : List Nat) : Nat := rundeKaufm monate.sum monate.length

/-- § 26 Abs 5: Zuschlag in Hundertstel-Prozent nach den sonstigen Bezügen `sonstige` eines Jahres im Verhältnis zum
    Monatsbezug `monatsbezug` (Lesart (3)). -/
def zuschlagSatz (sonstige monatsbezug : Nat) : Nat :=
  if sonstige = 0 then 0
  else if 2 * sonstige ≤ monatsbezug then 425
  else if sonstige ≤ monatsbezug then 850
  else if 2 * sonstige ≤ 3 * monatsbezug then 1275
  else 1700

/-- Alle Stufen und ihre Grenzen bei einem Monatsbezug von 2 000 €: 1 000 € sonstige Bezüge 4,25 vH, 1 000,01 € 8,5 vH,
    2 000 € 8,5 vH, 3 000 € 12,75 vH, 3 000,01 € 17 vH (etwa 13. und 14. Bezug: 4 000 €). -/
theorem zuschlag_grenzen :
    zuschlagSatz 0 200000 = 0 ∧ zuschlagSatz 100000 200000 = 425 ∧ zuschlagSatz 100001 200000 = 850 ∧
    zuschlagSatz 200000 200000 = 850 ∧ zuschlagSatz 200001 200000 = 1275 ∧ zuschlagSatz 300000 200000 = 1275 ∧
    zuschlagSatz 300001 200000 = 1700 ∧ zuschlagSatz 400000 200000 = 1700 := by decide

/-- § 26 Abs 1 und 5: Bemessungsgrundlage eines unselbständig Erwerbstätigen, Grundbetrag mit Zuschlag (gerundet). -/
def bemessungsgrundlageUnselbstaendig (grundbetrag zuschlag : Nat) : Nat :=
  rundeKaufm (grundbetrag * (10000 + zuschlag)) 10000

/-- § 29: maßgebliche Bemessungsgrundlage. `none`: keine Bemessungsgrundlage ermittelbar (Abs 2, Mindestbemessungsgrundlage);
    sonst die ermittelte, mindestens die Mindest- und höchstens die Höchstbemessungsgrundlage. -/
def bemessungsgrundlage (f : Feststellung) (ermittelt : Option Nat) : Nat :=
  match ermittelt with
  | none => f.mindestbemessungsgrundlage
  | some b => min (max b f.mindestbemessungsgrundlage) f.hoechstbemessungsgrundlage

/-- Die maßgebliche Bemessungsgrundlage liegt immer zwischen Mindest- und Höchstbemessungsgrundlage (wenn diese geordnet
    sind, wie in beiden Verordnungen). -/
theorem bemessungsgrundlage_im_rahmen (f : Feststellung)
    (h : f.mindestbemessungsgrundlage ≤ f.hoechstbemessungsgrundlage) (e : Option Nat) :
    f.mindestbemessungsgrundlage ≤ bemessungsgrundlage f e ∧ bemessungsgrundlage f e ≤ f.hoechstbemessungsgrundlage := by
  cases e <;> simp only [bemessungsgrundlage] <;> omega

/-- Grenzen beidseitig (2026): 1 690,72 € wird 1 690,73 €, 1 690,73 € bleibt; 7 678,72 € bleibt, 7 678,73 € wird 7 678,72 €;
    ohne ermittelbare Bemessungsgrundlage 1 690,73 €. -/
theorem bemessungsgrundlage_grenzen :
    bemessungsgrundlage feststellung2026 (some 169072) = 169073 ∧
    bemessungsgrundlage feststellung2026 (some 169073) = 169073 ∧
    bemessungsgrundlage feststellung2026 (some 169074) = 169074 ∧
    bemessungsgrundlage feststellung2026 (some 767872) = 767872 ∧
    bemessungsgrundlage feststellung2026 (some 767873) = 767872 ∧
    bemessungsgrundlage feststellung2026 none = 169073 := by decide

/-! ## Ausmaß des Familien- und Partnerunterhalts (§ 30) -/

/-- Wer Familien- oder Partnerunterhalt begründet (§ 25, § 30 Abs 1 bis 3). Alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Angehoerige where
  /-- § 30 Abs 1 Z 1: Ehegatte oder eingetragener Partner mit Anspruch, nicht dauernd getrennt lebend. -/
  partner : Bool
  /-- § 30 Abs 1 Z 2: weitere Personen mit Anspruch, die zum Haushalt gehören oder im Haushalt leben. -/
  imHaushalt : Nat
  /-- § 30 Abs 1 Z 3: für jede andere Person mit Anspruch der monatlich zu leistende Unterhalt (Cent). -/
  ausserhalb : List Nat
  /-- § 30 Abs 3: Zum Haushalt gehören nur Kinder, und der Anspruchsberechtigte ist der einzige Unterhaltsverpflichtete. -/
  nurKinderAlleinVerpflichtet : Bool
  /-- § 30 Abs 3: nachgewiesene Mehrkosten im Monat (Cent). -/
  mehrkosten : Nat
  deriving Repr

/-- § 30 Abs 1 bis 3 vor der Kürzung, in Cent mal Prozent (Bemessungsgrundlage `bg` in Cent). -/
def roh (bg : Nat) (a : Angehoerige) : Nat :=
  (if a.partner then 50 * bg else 0) +
  10 * bg * a.imHaushalt +
  (if !a.partner && 0 < a.imHaushalt then 30 * bg else 0) +
  (if !a.partner && 0 < a.imHaushalt && a.nurKinderAlleinVerpflichtet then min (100 * a.mehrkosten) (20 * bg) else 0) +
  (a.ausserhalb.map fun u => min (100 * u) (20 * bg)).sum

/-- § 30 Abs 4: Familien- und Partnerunterhalt im Monat (Cent): höchstens 80 vH der Bemessungsgrundlage, kaufmännisch auf
    Cent gerundet. -/
def familienunterhalt (bg : Nat) (a : Angehoerige) : Nat := rundeKaufm (min (roh bg a) (80 * bg)) 100

/-- Beispiel: Haushalt mit Ehegatten (oder eingetragenem Partner) und `n` Kindern, sonst niemand (keine Person außerhalb, kein
    Fall des § 30 Abs 3, keine Mehrkosten). -/
def beispielMitPartner (n : Nat) : Angehoerige := ⟨true, n, [], false, 0⟩

/-- **Befund:** Für jede Bemessungsgrundlage ergeben Ehegatte und drei Kinder im Haushalt genau 80 vH. -/
theorem partner_drei_kinder_genau_achtzig (bg : Nat) : roh bg (beispielMitPartner 3) = 80 * bg := by
  simp [roh, beispielMitPartner]
  omega

/-- **Befund:** Ein viertes Kind ändert den Familienunterhalt nicht mehr (für jede Bemessungsgrundlage). -/
theorem viertes_kind_bringt_nichts (bg : Nat) :
    familienunterhalt bg (beispielMitPartner 4) = familienunterhalt bg (beispielMitPartner 3) := by
  simp only [familienunterhalt]
  have h3 := partner_drei_kinder_genau_achtzig bg
  have h4 : roh bg (beispielMitPartner 4) = 90 * bg := by simp [roh, beispielMitPartner]; omega
  rw [h3, h4]
  congr 1
  omega

/-- Der Familienunterhalt übersteigt nie 80 vH der Bemessungsgrundlage (kaufmännisch gerundet). -/
theorem hoechstens_achtzig (bg : Nat) (a : Angehoerige) :
    familienunterhalt bg a ≤ rundeKaufm (80 * bg) 100 :=
  rundeKaufm_mono _ _ _ (Nat.min_le_right _ _)

/-- **Befund:** Eine weitere Person im Haushalt gibt nie weniger Familienunterhalt. -/
theorem mehr_im_haushalt_nie_weniger (bg : Nat) (a : Angehoerige) :
    familienunterhalt bg a ≤ familienunterhalt bg { a with imHaushalt := a.imHaushalt + 1 } := by
  apply rundeKaufm_mono
  have h : roh bg a ≤ roh bg { a with imHaushalt := a.imHaushalt + 1 } := by
    obtain ⟨p, n, aus, nk, mk⟩ := a
    cases p <;> cases nk <;> by_cases hn : 0 < n <;>
      simp [roh, hn, Nat.mul_add] <;> omega
  omega

/-- Die Gegenlesart zu § 30 Abs 3 (Lesart (4)): Die nachgewiesenen Mehrkosten sind selbst bis zu dem Betrag zu ersetzen, der
    dem Ehegatten und den Kindern zusammen zustünde (50 vH plus 10 vH je Kind); die Grenze von 80 vH des Abs 4 bleibt. Nicht das
    Modell. -/
def rohGegenlesart (bg : Nat) (a : Angehoerige) : Nat :=
  (if a.partner then 50 * bg else 0) +
  10 * bg * a.imHaushalt +
  (if !a.partner && 0 < a.imHaushalt then 30 * bg else 0) +
  (if !a.partner && 0 < a.imHaushalt && a.nurKinderAlleinVerpflichtet then
    min (100 * a.mehrkosten) ((50 + 10 * a.imHaushalt) * bg) else 0) +
  (a.ausserhalb.map fun u => min (100 * u) (20 * bg)).sum

/-- Familienunterhalt nach der Gegenlesart (Vergleich, nicht das Modell). -/
def familienunterhaltGegenlesart (bg : Nat) (a : Angehoerige) : Nat :=
  rundeKaufm (min (rohGegenlesart bg a) (80 * bg)) 100

/-- Lesart (4) macht einen Unterschied: Bemessungsgrundlage 1 000 €, ein Kind im Haushalt, kein Partner, 300 € Mehrkosten:
    nach dem Modell 600 €, nach der Gegenlesart 700 €; bei 200 € Mehrkosten gehen beide gleich aus (600 €). -/
theorem mehrkosten_lesarten :
    familienunterhalt 100000 ⟨false, 1, [], true, 30000⟩ = 60000 ∧
    familienunterhaltGegenlesart 100000 ⟨false, 1, [], true, 30000⟩ = 70000 ∧
    familienunterhalt 100000 ⟨false, 1, [], true, 20000⟩ =
      familienunterhaltGegenlesart 100000 ⟨false, 1, [], true, 20000⟩ := by decide

/-- Beispiele mit der Mindestbemessungsgrundlage 2026 (1 690,73 €): Ehegatte und ein Kind 60 vH = 1 014,44 €; drei Kinder mit
    Ehegatten 80 vH = 1 352,58 €. -/
theorem familienunterhalt_beispiele :
    familienunterhalt 169073 (beispielMitPartner 1) = 101444 ∧ familienunterhalt 169073 (beispielMitPartner 3) = 135258 ∧
    familienunterhalt 169073 (beispielMitPartner 4) = 135258 := by decide

/-- **Befund, Grenze beidseitig (§ 30 Abs 2 und 3):** Ohne Partner, ein Kind im Haushalt, Bemessungsgrundlage 1 000 €: 40 vH =
    400 €; mit 200 € Mehrkosten 600 € (= Ehegatte und Kind, 60 vH); mit 200,01 € Mehrkosten weiter 600 €. Ohne die
    Voraussetzung des Abs 3 zählen die Mehrkosten nicht. -/
theorem alleinerziehend_grenze :
    familienunterhalt 100000 ⟨false, 1, [], true, 0⟩ = 40000 ∧
    familienunterhalt 100000 ⟨false, 1, [], true, 20000⟩ = 60000 ∧
    familienunterhalt 100000 ⟨false, 1, [], true, 20001⟩ = 60000 ∧
    familienunterhalt 100000 ⟨false, 1, [], true, 19999⟩ = 59999 ∧
    familienunterhalt 100000 ⟨false, 1, [], false, 20000⟩ = 40000 := by decide

/-- § 30 Abs 1 Z 3, Grenze beidseitig: Ein Kind außerhalb des Haushalts mit 200 € Unterhalt bei 1 000 € Bemessungsgrundlage:
    200 €; mit 200,01 €: weiter 200 €; mit 199,99 €: 199,99 €. -/
theorem ausserhalb_grenze :
    familienunterhalt 100000 ⟨false, 0, [20000], false, 0⟩ = 20000 ∧
    familienunterhalt 100000 ⟨false, 0, [20001], false, 0⟩ = 20000 ∧
    familienunterhalt 100000 ⟨false, 0, [19999], false, 0⟩ = 19999 := by decide

/-! ## Wohnkostenbeihilfe: Kosten und Ausmaß (§ 31 Abs 3, § 32) -/

/-- § 31 Abs 3: monatliche Kosten der Beibehaltung (Cent): Entgelt samt Betriebskosten (Z 1), Pauschale (Z 2), Rückzahlungen
    (Z 3) und Grundgebührenpauschbetrag (Z 4), in den Fällen des Abs 1 Z 1 anteilig (`zaehler`/`nenner`; beim Heimplatz 1/1),
    abzüglich Mieteinnahmen. -/
def kosten (f : Feststellung) (entgelt pauschale rueckzahlung zaehler nenner mieteinnahmen : Nat) : Nat :=
  rundeKaufm ((entgelt + pauschale + rueckzahlung + f.grundgebuehrenpauschbetrag) * zaehler) nenner - mieteinnahmen

/-- Welche Obergrenze des § 32 gilt. Ob ein gemeinsamer Haushalt besteht (VwGH 2011/11/0188), entscheidet der Aufrufer mit der
    Wahl des Falls. -/
inductive Ausmass where
  /-- § 32 Abs 1 und 2: Anspruch auf Familien- oder Partnerunterhalt für Personen im gemeinsamen Haushalt; `ueberschuss`: um
      wie viel die Einkünfte des Ehegatten oder Partners den Mindestsatz monatlich übersteigen (Cent). -/
  | mitHaushalt (ueberschuss : Nat)
  /-- § 32 Abs 3: kein solcher Anspruch; `unterhalt`: Familien- und Partnerunterhalt, der trotzdem zusteht (Cent, etwa für Kinder
      außerhalb des Haushalts). -/
  | ohneHaushalt (unterhalt : Nat)
  deriving Repr

/-- § 32: Wohnkostenbeihilfe im Monat (Cent) bei Kosten `kosten` (Cent) und Bemessungsgrundlage `bg` (Cent). -/
def wohnkostenbeihilfe (bg kosten : Nat) : Ausmass → Nat
  | .mitHaushalt ue => rundeKaufm (min (100 * kosten) (20 * bg) - 100 * ue) 100
  | .ohneHaushalt fu => rundeKaufm (min (min (100 * kosten) (30 * bg)) (100 * bg - 100 * fu)) 100

/-- Die Gegenlesart zu § 32 Abs 2: Der Überschuss senkt nur die Obergrenze von 20 vH (nicht das Modell). -/
def wohnkostenbeihilfeObergrenzenLesart (bg kosten ue : Nat) : Nat :=
  rundeKaufm (min (100 * kosten) (20 * bg - 100 * ue)) 100

/-- Lesart (5) macht einen Unterschied: Bemessungsgrundlage 2 000 €, Kosten 300 €, Überschuss 150 €: nach dem Modell 150 €,
    nach der Gegenlesart 250 €. -/
theorem lesart_verminderung :
    wohnkostenbeihilfe 200000 30000 (.mitHaushalt 15000) = 15000 ∧
    wohnkostenbeihilfeObergrenzenLesart 200000 30000 15000 = 25000 := by decide

/-- Ohne Familie höchstens 30 vH der Bemessungsgrundlage (für alle Kosten und jeden Unterhalt). -/
theorem wkb_hoechstens_dreissig (bg k fu : Nat) :
    wohnkostenbeihilfe bg k (.ohneHaushalt fu) ≤ rundeKaufm (30 * bg) 100 := by
  apply rundeKaufm_mono
  omega

/-- Mit Familie im Haushalt höchstens 20 vH. -/
theorem wkb_hoechstens_zwanzig (bg k ue : Nat) :
    wohnkostenbeihilfe bg k (.mitHaushalt ue) ≤ rundeKaufm (20 * bg) 100 := by
  apply rundeKaufm_mono
  omega

/-- **Befund, Grenze beidseitig (2026):** Mindestbemessungsgrundlage 1 690,73 €, ohne Familie: Kosten 507,21 € werden voll
    ersetzt, 507,22 € auch, 507,23 € nur mit 507,22 €. Mit der Höchstbemessungsgrundlage sind es höchstens 2 303,62 €. -/
theorem wkb_mindestbemessungsgrundlage_2026 :
    wohnkostenbeihilfe 169073 50721 (.ohneHaushalt 0) = 50721 ∧
    wohnkostenbeihilfe 169073 50722 (.ohneHaushalt 0) = 50722 ∧
    wohnkostenbeihilfe 169073 50723 (.ohneHaushalt 0) = 50722 ∧
    wohnkostenbeihilfe 767872 300000 (.ohneHaushalt 0) = 230362 := by decide

/-- **Befund (§ 32 Abs 3 Satz 2):** Vor dem Runden übersteigen Unterhalt und Wohnkostenbeihilfe zusammen nie die
    Bemessungsgrundlage. -/
theorem wkb_mit_unterhalt_gedeckelt (bg k fu : Nat) (h : fu ≤ bg) :
    min (min (100 * k) (30 * bg)) (100 * bg - 100 * fu) + 100 * fu ≤ 100 * bg := by
  omega

/-- **Befund (§ 32 Abs 3 Satz 2), nach dem Runden:** Für jede Bemessungsgrundlage, alle Kosten und alle Angehörigen ergeben
    der Familienunterhalt und die Wohnkostenbeihilfe ohne Familie im Haushalt zusammen höchstens die Bemessungsgrundlage. -/
theorem wkb_und_familienunterhalt (bg k : Nat) (a : Angehoerige) :
    familienunterhalt bg a + wohnkostenbeihilfe bg k (.ohneHaushalt (familienunterhalt bg a)) ≤ bg := by
  have h1 := hoechstens_achtzig bg a
  have h2 := rundeKaufm_mono (min (min (100 * k) (30 * bg)) (100 * bg - 100 * familienunterhalt bg a))
    (100 * bg - 100 * familienunterhalt bg a) 100 (Nat.min_le_right _ _)
  simp only [wohnkostenbeihilfe]
  unfold rundeKaufm at h1 h2 ⊢
  omega

/-- Beispiel: Vier Kinder außerhalb des Haushalts mit je 20 vH Unterhalt (Bemessungsgrundlage 1 000 €) schöpfen 80 vH aus; von
    600 € Wohnkosten bleiben nur 200 € Wohnkostenbeihilfe (statt 300 €). -/
theorem wkb_unterhalt_beispiel :
    familienunterhalt 100000 ⟨false, 0, [20000, 20000, 20000, 20000], false, 0⟩ = 80000 ∧
    wohnkostenbeihilfe 100000 60000 (.ohneHaushalt 80000) = 20000 ∧
    wohnkostenbeihilfe 100000 60000 (.ohneHaushalt 0) = 30000 := by decide

/-- Kosten 2026: 482,56 € Miete samt Betriebskosten, allein bewohnt, ergeben mit dem Grundgebührenpauschbetrag (24,66 €)
    507,22 €; dieselbe Wohnung zu zweit (Anteil 1/2) 253,61 €. -/
theorem kosten_beispiele :
    kosten feststellung2026 48256 0 0 1 1 0 = 50722 ∧ kosten feststellung2026 48256 0 0 1 2 0 = 25361 := by decide

/-! ## Wohnkostenbeihilfe: Anspruch dem Grunde nach (§ 31 Abs 1 und 2) -/

/-- § 31 Abs 1 Satz 2: Rechtsgrund, auf dem die Räumlichkeiten bewohnt werden. -/
inductive Titel where
  /-- Eigentümer oder Miteigentümer (Z 1). -/
  | eigentum
  /-- Hauptmieter (Z 1). -/
  | hauptmiete
  /-- Untermieter (Z 1). -/
  | untermiete
  /-- anderes vergleichbares entgeltliches Rechtsgeschäft (Z 1). -/
  | vergleichbar
  /-- Heimplatz zur Ausbildung, der nicht ruhend gestellt werden kann (Z 2). -/
  | heimplatz
  /-- keiner der genannten (etwa unentgeltliches Wohnen bei den Eltern). -/
  | keiner
  deriving DecidableEq, Repr

/-- Die Tatsachen und die eine Wertung zur Wohnung. Keine Voreinstellungen. -/
structure Wohnung where
  /-- § 31 Abs 1 Satz 2. -/
  titel : Titel
  /-- § 31 Abs 1 Satz 1: nach dem Meldegesetz gemeldet. -/
  gemeldet : Bool
  /-- § 31 Abs 2 Z 1: zum Zeitpunkt der Wirksamkeit der Einberufung gegen Entgelt bewohnt. -/
  bewohntBeiEinberufung : Bool
  /-- § 31 Abs 2 Z 3 mit VwGH Ra 2020/11/0191: Tag der ersten nachweislich verbindlichen Erklärung (Offerte), die Wohnung zu
      mieten (`none`: keine); für den Kauf einer Wohnung angewandt (**Analogie**, die Entscheidungen betreffen Mietwohnungen). -/
  offerte : Option Datum
  /-- Tag des Vertragsabschlusses (`none`: keiner). Ein Vertrag setzt eine verbindliche Erklärung voraus; zählt also, wenn er
      vor der Einberufung liegt. -/
  vertrag : Option Datum
  /-- § 31 Abs 2 Z 4: Bei der Einberufung bewohnte der Anspruchsberechtigte entgeltlich eine andere eigene Wohnung und ist
      danach umgezogen (dann gebühren die ehemaligen Kosten jener Wohnung). -/
  andereEigeneWohnungBeiEinberufung : Bool
  /-- § 31 Abs 2 Z 5: Das Nutzungsrecht ist erst nach der Einberufung durch Eintritt in den Mietvertrag nach § 14 Abs 2 MRG,
      von Todes wegen oder auf Grund einer Ehescheidung oder Auflösung einer eingetragenen Partnerschaft entstanden. -/
  eintrittNachEinberufung : Bool
  /-- § 31 Abs 2 Z 2: Das Mietverhältnis wurde in der Wohnung begründet, in der der Anspruchsberechtigte mit 14 gemeldet war. -/
  wohnungMit14 : Bool
  /-- § 31 Abs 2 Z 2, Ausnahme: abgeschlossene Einheit mit selbständigem Haushalt (Wertung). -/
  abgeschlosseneEinheit : Wertung
  deriving Repr

/-- Warum kein Anspruch besteht. -/
inductive Mangel where
  /-- Kein Rechtsgrund nach § 31 Abs 1 Satz 2. -/
  | keineEigeneWohnung
  /-- Nicht gemeldet (§ 31 Abs 1 Satz 1). -/
  | nichtGemeldet
  /-- Keiner der Zeitpunkte des § 31 Abs 2 Z 1, 3, 4 oder 5 trifft zu. -/
  | nichtRechtzeitig
  /-- Mietverhältnis in der Wohnung, in der man mit 14 gemeldet war, ohne abgeschlossene Einheit (§ 31 Abs 2 Z 2). -/
  | wohnungMit14
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung dem Grunde nach. -/
inductive Anspruch where
  /-- Die geprüften Voraussetzungen des § 31 Abs 1 und 2 liegen vor. *Nicht* geprüft: ob die Beibehaltung „erforderlich“ ist
      und die Kosten „nachweislich“ entstehen (§ 31 Abs 1 Satz 1); sie sind Annahme jedes `ja`. Die Höhe nach § 32. -/
  | ja
  /-- Kein Anspruch, mit dem feststehenden Mangel. -/
  | nein (m : Mangel)
  /-- Hängt an der offenen Wertung des § 31 Abs 2 Z 2. -/
  | offen
  deriving DecidableEq, Repr

/-- § 31 Abs 2 Z 3: Der Erwerb ist vor der Einberufung (Tag der Erlassung des Einberufungsbefehls, § 23 Abs 3 Z 1) eingeleitet:
    durch eine Offerte oder einen Vertrag vor diesem Tag (Lesart (7)). -/
def erwerbVorEinberufung (einberufung : Datum) (offerte vertrag : Option Datum) : Bool :=
  (match offerte with | some d => lt d einberufung | none => false) ||
  (match vertrag with | some d => lt d einberufung | none => false)

/-- Die feststehenden Mängel aus Tatsachen vor der Wertung des Abs 2 Z 2, in der Reihenfolge des § 31 Abs 1 und 2; `none`:
    keiner. -/
def mangelVorWertung (einberufung : Datum) (w : Wohnung) : Option Mangel :=
  if w.titel = .keiner then some .keineEigeneWohnung
  else if !w.gemeldet then some .nichtGemeldet
  else if !(w.bewohntBeiEinberufung || erwerbVorEinberufung einberufung w.offerte w.vertrag ||
      w.andereEigeneWohnungBeiEinberufung || w.eintrittNachEinberufung) then some .nichtRechtzeitig
  else none

/-- Der Kern der Prüfung: ein feststehender Mangel `o` schlägt die Wertung `v` des § 31 Abs 2 Z 2; diese zählt nur, wenn das
    Mietverhältnis in der Wohnung begründet wurde, in der man mit 14 gemeldet war (`mit14`). -/
def kern (o : Option Mangel) (mit14 : Bool) (v : Wertung) : Anspruch :=
  match o with
  | some m => .nein m
  | none =>
    if mit14 then
      match v with
      | .ja => .ja
      | .nein => .nein .wohnungMit14
      | .offen => .offen
    else .ja

/-- § 31 Abs 1 und 2: Anspruch auf Wohnkostenbeihilfe dem Grunde nach. Feststehende Mängel werden vor der offenen Wertung
    geprüft. -/
def anspruch (einberufung : Datum) (w : Wohnung) : Anspruch :=
  kern (mangelVorWertung einberufung w) w.wohnungMit14 w.abgeschlosseneEinheit

/-- Eine Mietwohnung, gemeldet und bei der Einberufung schon bewohnt. -/
def musterWohnung : Wohnung :=
  ⟨.hauptmiete, true, true, none, none, false, false, false, .offen⟩

/-- Alle Ausgänge. -/
theorem anspruch_ausgaenge :
    anspruch ⟨2026, 5, 4⟩ musterWohnung = .ja ∧
    anspruch ⟨2026, 5, 4⟩ { musterWohnung with titel := .keiner } = .nein .keineEigeneWohnung ∧
    anspruch ⟨2026, 5, 4⟩ { musterWohnung with gemeldet := false } = .nein .nichtGemeldet ∧
    anspruch ⟨2026, 5, 4⟩ { musterWohnung with bewohntBeiEinberufung := false } = .nein .nichtRechtzeitig ∧
    anspruch ⟨2026, 5, 4⟩ { musterWohnung with wohnungMit14 := true } = .offen ∧
    anspruch ⟨2026, 5, 4⟩ { musterWohnung with wohnungMit14 := true, abgeschlosseneEinheit := .nein } =
      .nein .wohnungMit14 ∧
    anspruch ⟨2026, 5, 4⟩ { musterWohnung with wohnungMit14 := true, abgeschlosseneEinheit := .ja } = .ja := by decide

/-- § 31 Abs 2 Z 4 und 5: Wer bei der Einberufung eine andere eigene Wohnung bewohnte, oder wer erst danach durch Eintritt in
    den Mietvertrag, von Todes wegen oder nach Scheidung das Nutzungsrecht bekam, hat den Anspruch dem Grunde nach. -/
theorem anspruch_wechsel_und_eintritt :
    anspruch ⟨2026, 5, 4⟩
      { musterWohnung with bewohntBeiEinberufung := false, andereEigeneWohnungBeiEinberufung := true } = .ja ∧
    anspruch ⟨2026, 5, 4⟩ { musterWohnung with bewohntBeiEinberufung := false, eintrittNachEinberufung := true } = .ja := by
  decide

/-- Feststehend schlägt offen: Fehlt ein Rechtsgrund, ist das Ergebnis „nein“, gleich wie die Wertung des Abs 2 Z 2 ausfällt. -/
theorem feststehend_vor_offen (e : Datum) (w : Wohnung) (h : w.titel = .keiner) :
    anspruch e w = .nein .keineEigeneWohnung := by
  simp [anspruch, mangelVorWertung, kern, h]

/-- **Rechtsprechungssatz (VwGH Ra 2020/11/0191, Rn 12 und 13):** Liegt die verbindliche Offerte vor der Einberufung, so ist
    der Tag des Vertragsabschlusses gleichgültig: Für jeden Vertragstag, auch nach der Einberufung, und ohne Vertrag ist das
    Ergebnis dasselbe. -/
theorem vwgh_offerte_entscheidet (e d : Datum) (w : Wohnung) (h : lt d e = true) (v : Option Datum) :
    anspruch e { w with offerte := some d, vertrag := v } = anspruch e { w with offerte := some d, vertrag := none } := by
  simp [anspruch, mangelVorWertung, erwerbVorEinberufung, h]

/-- **Anwendung von Ra 2020/11/0191:** Einberufungsbefehl zugestellt am 27. 5. 2020; die Wohnung wurde erst danach bezogen
    (Mietbeginn 1. 7. 2020, Meldung 3. 7. 2020, schriftlicher Mietvertrag 7. 7. 2020). War die Offerte am 30. 4. 2020 oder
    am 26. 5. 2020, besteht ein Anspruch; war sie am 27. 5. 2020 (Tag der Zustellung, als Tag der Erlassung gerechnet,
    Lesart (7)) oder später, keiner. Der VwGH
    hat den Tag nicht festgestellt, sondern das Erkenntnis aufgehoben. -/
theorem vwgh_offerte_beide_varianten :
    let w (d : Datum) : Wohnung :=
      { musterWohnung with bewohntBeiEinberufung := false, offerte := some d, vertrag := some ⟨2020, 7, 7⟩ }
    anspruch ⟨2020, 5, 27⟩ (w ⟨2020, 4, 30⟩) = .ja ∧ anspruch ⟨2020, 5, 27⟩ (w ⟨2020, 5, 26⟩) = .ja ∧
    anspruch ⟨2020, 5, 27⟩ (w ⟨2020, 5, 27⟩) = .nein .nichtRechtzeitig := by decide

/-! ### Schnittstelle für den Offen-Ausgang -/

open Grundlagen.WertungSchnittstelle in
/-- `Anspruch` ist ein flacher Ergebnistyp mit dem Offen-Ausgang `offen`. -/
instance : Verfeinerbar Anspruch := Verfeinerbar.flach Anspruch.offen

open Grundlagen.WertungSchnittstelle in
/-- Der Kern ist monoton in der Wertung: Wer sie entscheidet, macht aus „offen“ ein „ja“ oder „nein“ und ändert nie ein
    entschiedenes Ergebnis. -/
theorem kern_monoton (o : Option Mangel) (b : Bool) : Monoton (kern o b) := by
  intro v v' h
  show kern o b v = .offen ∨ kern o b v = kern o b v'
  rcases h with h | h
  · subst h
    cases o <;> cases b <;> cases v' <;> simp [kern]
  · subst h
    exact Or.inr rfl

open Grundlagen.WertungSchnittstelle in
/-- Der Offen-Ausgang des Kerns ist exakt: Ist das Ergebnis offen, führen die beiden Entscheidungen der Wertung zu
    verschiedenen entschiedenen Ergebnissen (`ja` und `nein`). -/
theorem kern_exakt (o : Option Mangel) (b : Bool) : Exakt (kern o b) := by
  intro v ho
  have ho' : kern o b v = .offen := Decidable.of_not_not ho
  refine ⟨.ja, .nein, ?_, ?_, ?_, ?_, ?_⟩ <;>
    cases o <;> cases b <;> cases v <;>
    simp_all [kern, Verfeinerbar.Verfeinert, Verfeinerbar.Entschieden, Wertung.Verfeinert]

open Grundlagen.WertungSchnittstelle in
/-- **Satz (Monotonie und Exaktheit, Schnittstelle):** Für jede Einberufung und alle Tatsachen ist die Prüfung als Funktion
    der Wertung des § 31 Abs 2 Z 2 monoton und ihr Offen-Ausgang exakt. -/
theorem anspruch_monoton_exakt (e : Datum) (w : Wohnung) :
    Monoton (fun v => anspruch e { w with abgeschlosseneEinheit := v }) ∧
      Exakt (fun v => anspruch e { w with abgeschlosseneEinheit := v }) :=
  ⟨kern_monoton (mangelVorWertung e w) w.wohnungMit14, kern_exakt (mangelVorWertung e w) w.wohnungMit14⟩

open Grundlagen.WertungSchnittstelle in
/-- **Satz (offen genau bei zwei verschiedenen Entscheidungen):** Die Prüfung dem Grunde nach ist genau dann offen, wenn zwei
    Entscheidungen der Wertung des § 31 Abs 2 Z 2 zu verschiedenen entschiedenen Ergebnissen führen (aus
    `anspruch_monoton_exakt` mit `WertungSchnittstelle.offen_gdw`). -/
theorem anspruch_offen_gdw (e : Datum) (w : Wohnung) (v : Wertung) :
    anspruch e { w with abgeschlosseneEinheit := v } = .offen ↔
      ∃ v1 v2 : Wertung, Verfeinerbar.Verfeinert v v1 ∧ Verfeinerbar.Verfeinert v v2 ∧
        anspruch e { w with abgeschlosseneEinheit := v1 } ≠ .offen ∧
        anspruch e { w with abgeschlosseneEinheit := v2 } ≠ .offen ∧
        anspruch e { w with abgeschlosseneEinheit := v1 } ≠ anspruch e { w with abgeschlosseneEinheit := v2 } :=
  Decidable.not_not.symm.trans
    (offen_gdw (Verfeinerbar.flach_maximal Anspruch.offen) (anspruch_monoton_exakt e w).1 (anspruch_monoton_exakt e w).2 v)

/-- `anspruch_offen_gdw` an einer Wohnung, in der der Anspruchsberechtigte mit 14 gemeldet war: Bei offener Wertung ist das
    Ergebnis offen, weil `ja` und `nein` verschieden ausgehen; ohne diesen Umstand ist es auch bei offener Wertung `ja`. -/
example : anspruch ⟨2026, 5, 4⟩ { musterWohnung with wohnungMit14 := true, abgeschlosseneEinheit := .offen } = .offen ∧
    anspruch ⟨2026, 5, 4⟩ { musterWohnung with wohnungMit14 := true, abgeschlosseneEinheit := .ja } = .ja ∧
    anspruch ⟨2026, 5, 4⟩ { musterWohnung with wohnungMit14 := true, abgeschlosseneEinheit := .nein } =
      .nein .wohnungMit14 ∧
    anspruch ⟨2026, 5, 4⟩ { musterWohnung with abgeschlosseneEinheit := .offen } = .ja := by decide

/-- Die übrigen Rechtsgründe des § 31 Abs 1 Satz 2: Eigentum, ein vergleichbares entgeltliches Rechtsgeschäft und der Heimplatz
    (Z 2) tragen den Anspruch wie die Hauptmiete. -/
example : anspruch ⟨2026, 5, 4⟩ { musterWohnung with titel := .eigentum } = .ja ∧
    anspruch ⟨2026, 5, 4⟩ { musterWohnung with titel := .vergleichbar } = .ja ∧
    anspruch ⟨2026, 5, 4⟩ { musterWohnung with titel := .heimplatz } = .ja := by decide

/-- `vwgh_offerte_entscheidet` an der Wohnung aus Ra 2020/11/0191 mit einer Offerte am 26. 5. 2020: Ob der Vertrag am
    7. 7. 2020 oder gar nicht geschlossen wurde, ändert nichts. -/
example :
    anspruch ⟨2020, 5, 27⟩
        { { musterWohnung with bewohntBeiEinberufung := false } with
          offerte := some ⟨2020, 5, 26⟩, vertrag := some ⟨2020, 7, 7⟩ } =
      anspruch ⟨2020, 5, 27⟩
        { { musterWohnung with bewohntBeiEinberufung := false } with
          offerte := some ⟨2020, 5, 26⟩, vertrag := none } :=
  vwgh_offerte_entscheidet _ _ _ (by decide) _

/-! ## Die allgemeinen Sätze an konkreten Zahlen -/

/-- `verspaetet_monatserster` und `verspaetet_nach_antrag`: Antritt 6. 7. 2026, Antrag 7. 10. 2026 (verspätet): Beginn an einem
    Monatsersten und nach dem Antrag. -/
example : (anspruchsbeginn ⟨2026, 7, 6⟩ ⟨2026, 10, 7⟩).tag = 1 ∧
    lt ⟨2026, 10, 7⟩ (anspruchsbeginn ⟨2026, 7, 6⟩ ⟨2026, 10, 7⟩) = true :=
  ⟨verspaetet_monatserster _ _ (by decide), verspaetet_nach_antrag _ _ (by decide)⟩

/-- `bemessungsgrundlage_im_rahmen` mit der Verordnung 2026 und einem Grundbetrag von 9 000 €. -/
example : feststellung2026.mindestbemessungsgrundlage ≤ bemessungsgrundlage feststellung2026 (some 900000) ∧
    bemessungsgrundlage feststellung2026 (some 900000) ≤ feststellung2026.hoechstbemessungsgrundlage :=
  bemessungsgrundlage_im_rahmen feststellung2026 (by decide) _

/-- `mehr_im_haushalt_nie_weniger` und `hoechstens_achtzig` bei 1 690,73 €: Ehegatte und ein Kind 1 014,44 €, mit einem
    zweiten Kind 1 183,51 €; höchstens 1 352,58 €. -/
example : familienunterhalt 169073 (beispielMitPartner 1) ≤ familienunterhalt 169073 (beispielMitPartner 2) ∧
    familienunterhalt 169073 (beispielMitPartner 2) = 118351 ∧
    familienunterhalt 169073 (beispielMitPartner 2) ≤ rundeKaufm (80 * 169073) 100 :=
  ⟨mehr_im_haushalt_nie_weniger _ _, by decide, hoechstens_achtzig _ _⟩

/-- `wkb_hoechstens_zwanzig`, `wkb_hoechstens_dreissig` und `wkb_und_familienunterhalt` bei 2 184,00 € und 700 € Kosten: mit
    Familie im Haushalt höchstens 436,80 €, ohne Familie höchstens 655,20 €; Ehegatte und ein Kind (1 310,40 €) und die
    Wohnkostenbeihilfe ohne Familie im Haushalt zusammen nie über 2 184,00 €. -/
example : wohnkostenbeihilfe 218400 70000 (.mitHaushalt 0) = 43680 ∧
    wohnkostenbeihilfe 218400 70000 (.mitHaushalt 0) ≤ rundeKaufm (20 * 218400) 100 ∧
    wohnkostenbeihilfe 218400 70000 (.ohneHaushalt 0) = 65520 ∧
    wohnkostenbeihilfe 218400 70000 (.ohneHaushalt 0) ≤ rundeKaufm (30 * 218400) 100 ∧
    familienunterhalt 218400 (beispielMitPartner 1) +
      wohnkostenbeihilfe 218400 70000 (.ohneHaushalt (familienunterhalt 218400 (beispielMitPartner 1))) ≤ 218400 :=
  ⟨by decide, wkb_hoechstens_zwanzig _ _ _, by decide, wkb_hoechstens_dreissig _ _ _, wkb_und_familienunterhalt _ _ _⟩

/-! ## Spannung: eigene Wohnung vor 2019 und heute -/

/-- § 31 Abs 2 in der Fassung bis 30. 11. 2019 mit VwGH 2012/11/0150: eigene Wohnung nur bei einer abgeschlossenen Einheit
    mit selbständigem Haushalt; jedenfalls nicht, wenn Küche, Bad und WC gemeinsam benützt werden. -/
def eigeneWohnungBis2019 (abgeschlossen kuecheBadWcGemeinsam : Bool) : Bool := abgeschlossen && !kuecheBadWcGemeinsam

/-- Der Sachverhalt von VwGH 2012/11/0150 (Untermieter in der Wohnung des Bruders, Küche, Bad und WC gemeinsam, Gesamtkosten
    1 023 €, davon trug er 511,50 €): nach der Fassung bis 2019 keine eigene Wohnung; nach dem heutigen Wortlaut ein Anspruch
    dem Grunde nach (bei der Einberufung schon bewohnt angenommen), und die Kosten sind zur Hälfte abzugelten. -/
theorem spannung_untermiete_wohngemeinschaft :
    eigeneWohnungBis2019 false true = false ∧
    anspruch ⟨2026, 5, 4⟩ { musterWohnung with titel := .untermiete } = .ja ∧
    kosten feststellung2026 102300 0 0 1 2 0 = 52383 := by decide

/-! ## Auszahlungstag (§ 35 Abs 3, § 54 Abs 1) -/

/-- § 54 Abs 1: weder Samstag noch Sonntag noch gesetzlicher Feiertag (Lesart (6): Feiertage nach § 7 Abs 2 ARG). -/
def auszahlungsfaehig (d : Datum) : Bool :=
  decide (wochentag d < 5) && !ARG.Feiertage.istFeiertag d

/-- § 35 Abs 3 und § 54 Abs 1: Auszahlungstag im Monat `monat` des Jahres `jahr`: der 15., sonst der nächste frühere Tag, der
    kein Samstag, Sonntag oder Feiertag ist. -/
def auszahlungstag (jahr monat : Nat) : Datum := vorherArbeitstag auszahlungsfaehig 10 ⟨jahr, monat, 15⟩

/-- Beispiele: Juli 2026 am 15. (Mittwoch); August 2026 am 14. (der 15. ist Samstag und Feiertag); November 2026 am 13. (der 15.
    ist ein Sonntag); August 2027 am 13. (der 15. ist ein Sonntag und Feiertag). -/
theorem auszahlungstag_beispiele :
    auszahlungstag 2026 7 = ⟨2026, 7, 15⟩ ∧ auszahlungstag 2026 8 = ⟨2026, 8, 14⟩ ∧
    auszahlungstag 2026 11 = ⟨2026, 11, 13⟩ ∧ auszahlungstag 2027 8 = ⟨2027, 8, 13⟩ := by decide

end AustrianLawLean.HGG.Familienunterhalt

import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MaklerG.Allgemein

/-!
# Maklerprovision und Erstauftraggeberprinzip (§§ 6, 7, 17a MaklerG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, Maklergesetz (Gesetzesnummer `10003415`): § 6 (`NOR12038518`), § 7 (`NOR12038519`), § 17a (`NOR40251274`).

Zitate:
* **§ 6 MaklerG** (`NOR12038518`):
  * § 6 Abs 1: „Der Auftraggeber ist zur Zahlung einer Provision für den Fall verpflichtet, daß das zu vermittelnde Geschäft durch die vertragsgemäße verdienstliche Tätigkeit des Maklers mit einem Dritten zustandekommt.“
  * § 6 Abs 2: „Die bloße Namhaftmachung des Dritten begründet keinen Provisionsanspruch, sofern nicht für den betreffenden Geschäftszweig ein abweichender Gebrauch besteht.“
  * § 6 Abs 3: „Der Makler hat auch dann Anspruch auf Provision, wenn auf Grund seiner Tätigkeit zwar nicht das vertragsgemäß zu vermittelnde Geschäft, wohl aber ein diesem nach seinem Zweck wirtschaftlich gleichwertiges Geschäft zustandekommt.“
  * § 6 Abs 4 Satz 1: „Dem Makler steht keine Provision zu, wenn er selbst Vertragspartner des Geschäfts wird.“
  * § 6 Abs 4 Satz 2: „Dies gilt auch, wenn das mit dem Dritten geschlossene Geschäft wirtschaftlich einem Abschluß durch den Makler selbst gleichkommt.“
  * § 6 Abs 4 Satz 3: „Bei einem sonstigen familiären oder wirtschaftlichen Naheverhältnis zwischen dem Makler und dem vermittelten Dritten, das die Wahrung der Interessen des Auftraggebers beeinträchtigen könnte, hat der Makler nur dann Anspruch auf Provision, wenn er den Auftraggeber unverzüglich auf dieses Naheverhältnis hinweist.“
  * § 6 Abs 5 Satz 1: „Liegen die Provisionsvoraussetzungen für ein vermitteltes Geschäft bei zwei oder mehreren Maklern vor, so schuldet der Auftraggeber gleichwohl die Provision nur einmal.“
  * § 6 Abs 5 Satz 2: „Provisionsberechtigt ist der Makler, dessen Verdienstlichkeit an der Vermittlung eindeutig überwogen hat.“
  * § 6 Abs 5 Satz 3: „Läßt sich ein solches Überwiegen nicht feststellen, so ist die Provision nach Maßgabe der Verdienstlichkeit aufzuteilen, im Zweifel zu gleichen Teilen.“
  * § 6 Abs 5 Satz 4: „Hat der Auftraggeber einem von mehreren beteiligten Maklern ohne grobe Fahrlässigkeit zuviel an Provision bezahlt, so ist er von seiner Schuld im Betrag der Überzahlung gegenüber sämtlichen verdienstlichen Maklern befreit.“
  * § 6 Abs 5 Satz 5: „Dadurch verkürzte Makler können von den anderen Maklern den Ausgleich verlangen.“
* **§ 7 MaklerG** (`NOR12038519`):
  * § 7 Abs 1 Satz 1: „Der Anspruch auf Provision entsteht mit der Rechtswirksamkeit des vermittelten Geschäfts.“
  * § 7 Abs 1 Satz 2: „Der Makler hat keinen Anspruch auf einen Vorschuß.“
  * § 7 Abs 2 Satz 1: „Der Anspruch auf Provision entfällt, wenn und soweit feststeht, daß der Vertrag zwischen dem Dritten und dem Auftraggeber aus nicht vom Auftraggeber zu vertretenden Gründen nicht ausgeführt wird.“
  * § 7 Abs 2 Satz 2: „Bei Leistungsverzug des Dritten hat der Auftraggeber nachzuweisen, daß er alle zumutbaren Schritte unternommen hat, um den Dritten zur Leistung zu veranlassen.“
* **§ 17a MaklerG** (`NOR40251274`):
  * § 17a Abs 1: „Wenn ein Vermieter oder ein von diesem dazu Berechtigter im eigenen Namen als erster Auftraggeber einen Immobilienmakler mit der Vermittlung eines Wohnungsmietvertrags beauftragt hat, kann der Immobilienmakler nur mit dem Vermieter bzw. dem von diesem Berechtigten eine Provision vereinbaren.“
  * § 17a Abs 2: „Mit einem Wohnungssuchenden kann ein Immobilienmakler nur dann eine Provision vereinbaren, wenn ihn dieser als erster Auftraggeber mit der Vermittlung eines Wohnungsmietvertrags beauftragt hat.“
  * § 17a Abs 3 Satz 1: „Auch mit dem Wohnungssuchenden als erstem Auftraggeber kann der Immobilienmakler keine Provision vereinbaren, wenn“
  * § 17a Abs 3 Z 1: „der Vermieter oder der Verwalter am Unternehmen des Immobilienmaklers oder an einem mit diesem verbundenen Unternehmen (§ 189a Z 8 UGB) unmittelbar oder mittelbar beteiligt ist oder selbst, durch Organwalter oder durch andere maßgebliche Personen Einfluss auf dieses Unternehmen ausüben kann, oder wenn der Immobilienmakler am Unternehmen des Vermieters oder Verwalters oder an einem mit diesem verbundenen Unternehmen unmittelbar oder mittelbar beteiligt ist oder selbst, durch Organwalter oder durch andere maßgebliche Personen Einfluss auf dieses Unternehmen ausüben kann, oder“
  * § 17a Abs 3 Z 2: „der Vermieter oder eine in Z 1 erster Satz genannte Person vom Abschluss eines Maklervertrags abgesehen hat, damit der Wohnungssuchende als Erstauftraggeber provisionspflichtig wird, oder“
  * § 17a Abs 3 Z 3: „der Immobilienmakler eine zu vermietende Wohnung mit Einverständnis des Vermieters inseriert oder zumindest für einen eingeschränkten Interessentenkreis auf andere Weise bewirbt.“
  * § 17a Abs 4 Satz 1: „Der Immobilienmakler hat jeden Maklervertrag über die Vermittlung eines Wohnungsmietvertrags unter Beifügung des Datums schriftlich oder auf einem anderen dauerhaften Datenträger festzuhalten.“
  * § 17a Abs 4 Satz 2: „Bei Geltendmachung eines Provisionsanspruchs hat er dem Wohnungssuchenden darzulegen, dass kein Fall des Abs. 1 oder des Abs. 3 vorliegt.“
  * § 17a Abs 5 Satz 1: „Eine Vereinbarung ist unwirksam, soweit sie“
  * § 17a Abs 5 Z 1: „den Wohnungssuchenden zu einer Provision oder sonstigen Leistung im Zusammenhang mit der Vermittlung oder dem Abschluss eines Wohnungsmietvertrags an den nicht provisionsberechtigten Immobilienmakler oder an den Vermieter verpflichtet oder“
  * § 17a Abs 5 Z 2: „den Wohnungssuchenden zu einer sonstigen Leistung im Zusammenhang mit der Vermittlung oder dem Abschluss eines Wohnungsmietvertrags ohne gleichwertige Gegenleistung an den früheren Mieter oder an einen sonstigen Dritten verpflichtet.“
  * § 17a Abs 5 Schlussteil: „§ 27 MRG bleibt unberührt.“
  * § 17a Abs 6: „Die Abs. 1 bis 5 und 7 gelten nicht für die Vermittlung von Wohnungsmietverträgen, die von Dienstgebern als Mieter geschlossen werden, um Dienstnehmern eine Dienst-, Natural- oder Werkswohnung (§ 1 Abs. 2 Z 2 MRG) zur Verfügung zu stellen.“
  * § 17a Abs 7 Satz 1: „Sofern die Tat nicht bereits von § 27 Abs. 5 MRG erfasst ist, begeht eine Verwaltungsübertretung“
  * § 17a Abs 7 Z 1: „wer als Immobilienmakler oder für ihn handelnder Vertreter entgegen Abs. 1, Abs. 3 oder Abs. 5 eine Provision oder sonstige Leistung vereinbart, fordert oder entgegennimmt,“
  * § 17a Abs 7 Z 2: „wer als Vermieter oder für ihn handelnder Vertreter, als früherer Mieter oder sonstiger Dritter entgegen Abs. 5 Leistungen vereinbart, fordert oder entgegennimmt, oder“
  * § 17a Abs 7 Z 3: „wer es als Immobilienmakler entgegen Abs. 4 unterlässt, einen Maklervertrag schriftlich oder auf einem anderen dauerhaften Datenträger festzuhalten“
  * § 17a Abs 7 Schlussteil: „und ist in den Fällen der Z 1 und Z 2 mit einer Geldstrafe bis 3600 Euro, im Fall der Z 3 mit einer solchen bis 1500 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modul rechnet den Provisionsanspruch dem Grunde nach (§§ 6 und 7), die Aufteilung zwischen mehreren Maklern (§ 6 Abs 5), den Wegfall bei Nichtausführung (§ 7 Abs 2) und das Erstauftraggeberprinzip für Wohnungsmietverträge samt Dokumentationspflicht, Unwirksamkeit und Verwaltungsstrafe (§ 17a). Die Höhe der Provision steht in `MaklerG.Hoehe`, die Aufklärungspflichten und die Mäßigung in `MaklerG.Allgemein`.

Ohne den Tag, an dem der Maklervertrag geschlossen wurde, bleibt das Ergebnis `offen` (`Uebergang.stammgesetzAnwendbar`, `Uebergang.regime17a`); für vor dem 1. 7. 1996 geschlossene Verträge ist das Gesetz nicht anwendbar, § 17a erfasst nur ab dem 1. 7. 2023 geschlossene Verträge.

## Rechtsprechung

Abfragen am 22. Dezember 2026 (RIS Justiz, je erste zehn Treffer): § 6 (45), § 7 (23), § 17a (0). VfGH: G168/2024. VwGH: keine zu §§ 6, 7 oder 17a.

* **OGH RS0062747** (`ECLI:AT:OGH0002:1995:RS0062747`): »Eine verdienstliche Tätigkeit liegt dann vor, wenn sie den Anforderungen des Vermittlungsvertrags entspricht und ihrer Art nach geeignet ist, für den Geschäftsherrn Vertragspartner aufzufinden beziehungsweise diese zum Vertragsabschluss zu bewegen, wenn - bei Immobilienmaklern - die Namhaftmachung des Dritten für das spätere Zustandekommen des Kaufvertrages nützlich war.« Das Modell führt die Verdienstlichkeit samt Ursächlichkeit als eine Wertung.
* **OGH RS0062723** (`ECLI:AT:OGH0002:1955:RS0062723`): »Für den Geschäftszweig der Realitätenvermittler gilt die bloße Nachweisung der Kaufgelegenheit auch ohne besondere Zuführung oder Vermittlungstätigkeit als genügend, um einen Provisionsanspruch zu begründen. Kausalität und Verdienstlichkeit müssen dabei aber gegeben sein.« Der abweichende Gebrauch des § 6 Abs 2 ist Eingabe.
* **OGH RS0062878** (`ECLI:AT:OGH0002:1970:RS0062878`): »Zwischen der Tätigkeit des Handelsvertreters und dem Zustandekommen des Geschäftes ist zum Entstehen des Provisionsanspruches ein adäquater Kausalzusammenhang erforderlich.« (zum Handelsvertreter)
* **OGH RS0062752** (`ECLI:AT:OGH0002:1987:RS0062752`): »umgekehrt dann, wenn es wegen der Höhe des geforderten Preises zu keinem Abschluss und auch zu keinen Verhandlungen kam, Kausalität der geraume Zeit später einsetzenden, zum Vertragsabschluss führenden Vermittlungstätigkeit anzunehmen.« Kausalität auch bei später einsetzender Tätigkeit; Teil der Wertung.
* **OGH RS0029415** (`ECLI:AT:OGH0002:1970:RS0029415`): »Kein adäquater Kausalzusammenhang zwischen dem Zusammenbringen zweier Kaufvertragsinteressenten durch den Mäkler und einem fünf Jahre später abgeschlossenen Mietvertrag über die Liegenschaft zwischen denselben Personen.«
* **OGH RS0062777** (`ECLI:AT:OGH0002:1987:RS0062777`): »Der mit einem Vermittlungsauftrag angestrebten Geschäftserfolg kann auch im Geschäftsabschluss mit einer vom Auftraggeber verschiedenen dritten Person liegen, in deren Interesse der Auftrag erteilt wird.« Zählt zum ‚vermittelten Geschäft‘ (Eingabe).
* **OGH RS0114079** (`ECLI:AT:OGH0002:2000:RS0114079`): »Bei der Beurteilung, ob familiäre oder wirtschaftliche Nahebeziehungen die Wahrung der Auftraggeberinteressen beeinträchtigen könnten, muss stets auf den Einzelfall abgestellt werden.« Das Naheverhältnis ist Wertung.
* **OGH RS0062491** (`ECLI:AT:OGH0002:1982:RS0062491`): »Die Namhaftmachung des Interessenten muss dem Auftraggeber des Immobilienmaklers gegenüber erfolgen.«
* **OGH RS0128478** (`ECLI:AT:OGH0002:2012:RS0128478`): »Voraussetzung für die Anwendung der Bestimmung des § 7 Abs 2 MaklerG ist der rechtswirksame Abschluss des Geschäfts.« Deshalb prüft `anspruch` die Rechtswirksamkeit vor dem Abs 2.
* **OGH RS0062806** (`ECLI:AT:OGH0002:1985:RS0062806`): »Bedarf der vom Makler vermittelte Vertrag zu seiner Wirksamkeit einer behördlichen Genehmigung (zB der Grundverkehrsbehörde), so erwirbt der Makler den Provisionsanspruch erst mit der Erteilung der Genehmigung.«
* **OGH RS0062555** (`ECLI:AT:OGH0002:1958:RS0062555`): »Für einen unter einer Bedingung abgeschlossenen Vertrag, den ein Mäkler vermittelt, gebührt keine Provision, wenn die Bedingung nicht erfüllt wird.« Beides ist in der Wertung zur Rechtswirksamkeit enthalten.
* **OGH RS0029675** (`ECLI:AT:OGH0002:1954:RS0029675`): »Dem Vermittler gebührt grundsätzlich für einen ungültigen Vertrag keine Provision. Voraussetzung ist aber, dass die Rechtswirkung des nichtigen Grundgeschäftes entweder gar nicht eingetreten oder aufgehoben worden sind.«
* **OGH RS0062829** (`ECLI:AT:OGH0002:1975:RS0062829`): »Der Geschäftsherr hat zu beweisen, dass für die nachträgliche Vertragsaufhebung wichtige Gründe maßgebend waren, an denen ihn kein Verschulden trifft; er darf sich also nicht ohne weiteres auf ein unberechtigtes Stornobegehren des Dritten einlassen« (ältere Rechtsprechung zum Vertragsstorno; Beweislast beim Auftraggeber).
* **OGH RS0062994** (`ECLI:AT:OGH0002:1977:RS0062994`): »Der Geschäftsherr muss das vermittelte Geschäft nicht abschließen. Hat er dies aber getan und unterbleibt die Ausführung, so muss er, um sich von der Provisionspflicht zu befreien, beweisen, dass die Ausführung ohne sein Verschulden infolge einer nachträglichen Änderung der Verhältnisse unmöglich oder unzumutbar geworden ist.« (zum § 29 HVG, ältere Fassung)
* **VfGH G168/2024** (`ECLI:AT:VFGH:2025:G168.2024`): »Abweisung eines Individualantrags auf Aufhebung des § 17a MaklerG idF BGBl I 24/2023.« und »Gemäß §17a Abs1 und 2 MaklerG kann der Immobilienmakler eine Provisionszahlung mit einem Wohnungssuchenden nur dann vereinbaren, wenn dieser als erster Auftraggeber mit einem Vermittlungsauftrag an den Immobilienmakler herantritt.« Bestätigt die Verfassungsmäßigkeit und die Lesart des Abs 2 als notwendige Bedingung.

**Weitere Rechtssätze zu §§ 6 und 7** (Listen am 22. Dezember 2026 abgerufen: § 6 45, § 7 23 Rechtssätze; über die ersten zehn hinaus nur die Rechtssatztexte durchgesehen, keine Entscheidungen gelesen). Für das Modell wichtig:
* **§ 6 Abs 4 Satz 3 (Naheverhältnis, Hinweis):** RS0115497 und RS0115498: Gegenüber Verbrauchern muss der Hinweis schriftlich sein (§ 30b Abs 1 KSchG), ein bloß mündlicher genügt nicht, und ohne ihn entsteht kein Anspruch. RS0123073: ‚unverzüglich‘ heißt vor Aufnahme der Tätigkeit (RS0114505: bei Unternehmern auch kurz nach Vertragsabschluss noch). RS0135327 und RS0114078: Naheverhältnis und Eigengeschäft nach den Umständen. Das Merkmal `unverzueglichHingewiesen` ist diese Wertung; bei Verbrauchern ist nur ein schriftlicher Hinweis eine.
* **§ 6 Abs 1 und 3 (Verdienstlichkeit, Gleichwertigkeit):** RS0062800 (Mitveranlassung genügt), RS0062768 (Inadäquanz), RS0106605 (Gleichwertigkeit auch bei einer anderen Person, in deren Interesse der Auftrag erteilt ist), RS0115339 und RS0115341 (ohne Vereinbarung ist der Erwerb in der Zwangsversteigerung weder gleichwertig noch vom Maklervertrag erfasst), RS0116647 (das gleichwertige Geschäft fällt unter § 6 Abs 3, nicht unter § 15). Alles Teile der Wertungen der Eingaben.
* **§ 7 Abs 2 (Nichtausführung):** RS0116248 und RS0062739 (fehlendes Geld des Auftraggebers befreit nicht), RS0134245 (Leistungsstörung des Auftraggebers mit Anfechtungslage), RS0116249 (bei bloßer Nichtausführung eines wirksamen Geschäfts kein Rückgriff auf § 15 Abs 1 Z 1; `MaklerG.Beendigung`).
* Die übrigen nur als Liste gesehen.

**Gelesen, nicht modelliert:** RS0062940 (bloßer Nachweis der Kaufgelegenheit), RS0062684 und RS0062685 (konkludenter Vertragsabschluss durch Sichgefallenlassen), RS0062777, RS0118180 (Einzelfall), RS0062747 wie oben.

## Spannungen

**Wortlautfragen** (nicht als Spannung geführt):
* § 7 Abs 2 sagt ‚soweit‘: der Anspruch entfällt nur zum Teil, wenn nur ein Teil nicht ausgeführt wird. Das Modell rechnet den Anteil am Gesamtwert, gibt aber nur dann eine Zahl an, wenn Auf- und Abrunden dasselbe ergeben.
* § 6 Abs 5 Satz 4 spricht von der Befreiung ‚im Betrag der Überzahlung‘; der Zahlende sei ohne grobe Fahrlässigkeit. Bei grober Fahrlässigkeit sagt der Satz nichts; das Modell rechnet dann ohne die Überzahlung.
* § 17a Abs 5 nennt die Vereinbarung unwirksam, ‚soweit‘ sie den Wohnungssuchenden zu den Leistungen verpflichtet. Bei Z 2 (‚ohne gleichwertige Gegenleistung‘) ist offen, ob die ganze Leistung oder nur der übersteigende Teil unwirksam ist; das Modell rechnet beide Lesarten.

## Befunde

* **Feststehendes Nein schlägt Offenes (`ohne_geschaeft_keine_provision`, `maklerIstPartner_keine_provision`, `ohne_rechtswirksamkeit_kein_anspruch`).**
* **Wer zuerst bestellt, zahlt (`vermieter_zuerst_dann_nie_der_suchende`), aber erst für ab dem 1. 7. 2023 geschlossene Verträge (`alter_vertrag_kein_bestellerprinzip`).**
* **Auch als Erstauftraggeber nicht immer (`moeglich_nur_bei_erstauftrag_ohne_verflechtung`).**

**Annahmen:** (1) ‚Verträge‘ in § 41 Abs 5 meint für die Wohnungsmiete den Maklervertrag. (2) In § 6 Abs 5 Satz 4 ist die Überzahlung der Betrag über dem Anteil, der dem Empfänger zusteht. (3) Beträge in Cent.

## Nicht modelliert

* @nicht-modelliert p17a/abs5/s1: § 27 MRG bleibt unberührt (Hinweis; das Verbot steht in `MRG.Abloese`).
* @nicht-modelliert p17a/abs4/satz2: Darlegungslast im Streit (‚darzulegen‘) ohne eigene Rechtsfolge im Text; der Anspruch hängt an den Abs 1 bis 3.
* Die Höchstbeträge der Immobilienmaklerverordnung 1996 und die Höhe der Provision (`MaklerG.Hoehe`); die Verordnung ist nicht gelesen.
* § 27 MRG (Ablöse) in `MRG.Abloese`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 17a MaklerG, OGH RS0062747, RS0128478, VfGH G168/2024 | `vermieter_zuerst_dann_nie_der_suchende`, `alter_vertrag_kein_bestellerprinzip`, `moeglich_nur_bei_erstauftrag_ohne_verflechtung`, `ohne_geschaeft_keine_provision`, `provision_bei_ausfall_grenzfaelle`

namespace AustrianLawLean.MaklerG.Provision

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MaklerG.Allgemein (ausTatsache)

/-! ## Entstehen des Anspruchs (§§ 6 und 7) -/

/-- Was mit dem Dritten zustande gekommen ist. -/
inductive Zustande where
  /-- Das zu vermittelnde Geschäft (§ 6 Abs 1; auch mit einer anderen Person, in deren Interesse der Auftrag erteilt wurde, RS0062777). -/
  | vermittelt
  /-- Ein anderes Geschäft; die Wertung sagt, ob es dem zu vermittelnden nach seinem Zweck wirtschaftlich gleichwertig ist (§ 6 Abs 3). -/
  | anderes (zweckgleichwertig : Wertung)
  /-- Kein Geschäft. -/
  | nichts
  deriving DecidableEq, Repr

/-- Die Ausführung des Vertrags (§ 7 Abs 2). -/
inductive Ausfuehrung where
  /-- Es steht nicht fest, dass der Vertrag nicht ausgeführt wird. -/
  | nichtAlsUnterbliebenFestgestellt
  /-- Es steht fest, dass der Vertrag (ganz) nicht ausgeführt wird. `vomAuftraggeberZuVertreten` ist Wertung; bei Leistungsverzug des Dritten muss der Auftraggeber die zumutbaren Schritte nachweisen. -/
  | ganzUnterblieben (vomAuftraggeberZuVertreten : Wertung) (leistungsverzugDesDritten : Bool) (zumutbareSchritteNachgewiesen : Wertung)
  /-- Nur ein Teil des Vertrags wird nicht ausgeführt, mit denselben Merkmalen. -/
  | teilweiseUnterblieben (vomAuftraggeberZuVertreten : Wertung) (leistungsverzugDesDritten : Bool) (zumutbareSchritteNachgewiesen : Wertung)
  deriving DecidableEq, Repr

/-- @key p6/abs1, p6/abs2, p6/abs3, p6/abs4/satz1, p6/abs4/satz2, p6/abs4/satz3, p7/abs1/satz1, p7/abs2/satz1, p7/abs2/satz2

    Die Vermittlung. Alle Felder sind Pflichtfelder. -/
structure Vermittlung where
  /-- Der Tag, an dem der Maklervertrag geschlossen wurde. -/
  maklervertrag : Option Datum
  /-- Was mit dem Dritten zustande gekommen ist (`none`: unbekannt). -/
  zustande : Option Zustande
  /-- Die vertragsgemäße verdienstliche Tätigkeit des Maklers hat das Geschäft bewirkt (§ 6 Abs 1, RS0062747). -/
  verdienstlichUndUrsaechlich : Wertung
  /-- Der Makler hat den Dritten nur namhaft gemacht (§ 6 Abs 2). -/
  nurNamhaftmachung : Option Bool
  /-- Für den Geschäftszweig besteht ein abweichender Gebrauch, bei dem die Namhaftmachung genügt (§ 6 Abs 2, RS0062723). -/
  abweichenderGebrauch : Wertung
  /-- Der Makler ist selbst Vertragspartner des Geschäfts (§ 6 Abs 4 Satz 1). -/
  selbstVertragspartner : Option Bool
  /-- Das Geschäft kommt wirtschaftlich einem Abschluss durch den Makler gleich (§ 6 Abs 4 Satz 2). -/
  wirtschaftlichGleichkommend : Wertung
  /-- Ein sonstiges familiäres oder wirtschaftliches Naheverhältnis, das die Interessen beeinträchtigen könnte (§ 6 Abs 4 Satz 3). -/
  beeintraechtigendesNaheverhaeltnis : Wertung
  /-- Der Makler hat unverzüglich darauf hingewiesen (§ 6 Abs 4 Satz 3). -/
  unverzueglichHingewiesen : Wertung
  /-- Das vermittelte Geschäft ist rechtswirksam (§ 7 Abs 1; Genehmigung RS0062806, Bedingung RS0062555). -/
  rechtswirksam : Wertung
  /-- Die Ausführung (§ 7 Abs 2). -/
  ausfuehrung : Ausfuehrung
  deriving DecidableEq, Repr

/-- Gründe, aus denen kein Provisionsanspruch besteht. -/
inductive Grund where
  /-- § 6 Abs 1 und 3: weder das vermittelte noch ein gleichwertiges Geschäft ist zustande gekommen. -/
  | keinGeschaeft
  /-- § 6 Abs 1: nicht durch vertragsgemäße verdienstliche Tätigkeit. -/
  | nichtVerdienstlich
  /-- § 6 Abs 2: bloße Namhaftmachung. -/
  | nurNamhaftmachung
  /-- § 6 Abs 4 Satz 1 und 2. -/
  | maklerIstPartner
  /-- § 6 Abs 4 Satz 3. -/
  | naheverhaeltnisNichtOffengelegt
  /-- § 7 Abs 1: noch nicht entstanden. -/
  | nochNichtEntstanden
  /-- § 7 Abs 2: entfallen. -/
  | entfallen
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung dem Grunde nach. -/
inductive Anspruch where
  | besteht
  /-- § 7 Abs 2: Der Anspruch besteht, entfällt aber für den nicht ausgeführten Teil (`nachAusfall`). -/
  | teilweiseEntfallen
  | bestehtNicht (grund : Grund)
  /-- Das Maklergesetz gilt für diesen Vertrag nicht (Art 3 Abs 2). -/
  | nichtAnwendbar
  | offen
  deriving DecidableEq, Repr

/-- § 7 Abs 2: Steht fest, dass der Anspruch (ganz oder teilweise) entfällt? Der Auftraggeber darf die Nichtausführung nicht zu vertreten haben; bei Leistungsverzug des Dritten muss er die zumutbaren Schritte nachweisen (Satz 2). -/
def entfaellt (zuVertreten : Wertung) (leistungsverzug : Bool) (schritte : Wertung) : Wertung :=
  und (nicht zuVertreten) (if leistungsverzug then schritte else .ja)

/-- Die Voraussetzungen eines Anspruchs, in der Reihenfolge des Gesetzes. -/
def voraussetzungen (v : Vermittlung) : List (Wertung × Grund) :=
  [ (match v.zustande with
      | none => .offen
      | some .vermittelt => .ja
      | some (.anderes g) => g
      | some .nichts => .nein, .keinGeschaeft),
    (v.verdienstlichUndUrsaechlich, .nichtVerdienstlich),
    (oder (nicht (ausTatsache v.nurNamhaftmachung)) v.abweichenderGebrauch, .nurNamhaftmachung),
    (und (nicht (ausTatsache v.selbstVertragspartner)) (nicht v.wirtschaftlichGleichkommend), .maklerIstPartner),
    (oder (nicht v.beeintraechtigendesNaheverhaeltnis) v.unverzueglichHingewiesen, .naheverhaeltnisNichtOffengelegt),
    (v.rechtswirksam, .nochNichtEntstanden) ]

/-- Ergebnis aus Voraussetzungen und Ausführung: ein feststehendes Nein nennt seinen Grund, sonst bleibt ein offenes Merkmal offen. -/
def ergebnis (bedingungen : List (Wertung × Grund)) (ausfuehrung : Ausfuehrung) : Anspruch :=
  match bedingungen.find? (fun b => b.1 == .nein) with
  | some b => .bestehtNicht b.2
  | none =>
    if bedingungen.any (fun b => b.1 == .offen) then .offen
    else match ausfuehrung with
      | .nichtAlsUnterbliebenFestgestellt => .besteht
      | .ganzUnterblieben zv lv sn =>
        match entfaellt zv lv sn with
        | .ja => .bestehtNicht .entfallen
        | .nein => .besteht
        | .offen => .offen
      | .teilweiseUnterblieben zv lv sn =>
        match entfaellt zv lv sn with
        | .ja => .teilweiseEntfallen
        | .nein => .besteht
        | .offen => .offen

/-- Provisionsanspruch nach §§ 6 und 7 MaklerG. Zuerst das zeitliche Regime (Art 3 Abs 2), dann die Voraussetzungen. -/
def anspruch (v : Vermittlung) : Anspruch :=
  match Uebergang.stammgesetzAnwendbar v.maklervertrag with
  | .nein => .nichtAnwendbar
  | .offen => .offen
  | .ja => ergebnis (voraussetzungen v) v.ausfuehrung

/-- Eine Vermittlung, bei der alles für den Anspruch spricht (Ausgangspunkt für Beispiele). -/
def muster : Vermittlung :=
  { maklervertrag := some ⟨2026, 3, 2⟩, zustande := some .vermittelt, verdienstlichUndUrsaechlich := .ja, nurNamhaftmachung := some false,
    abweichenderGebrauch := .nein, selbstVertragspartner := some false, wirtschaftlichGleichkommend := .nein,
    beeintraechtigendesNaheverhaeltnis := .nein, unverzueglichHingewiesen := .nein, rechtswirksam := .ja,
    ausfuehrung := .nichtAlsUnterbliebenFestgestellt }

/-- @key p7/abs1/satz2

    § 7 Abs 1 Satz 2 mit §§ 18 und 40: Hat der Makler Anspruch auf einen Vorschuss? Nein; eine abweichende Vereinbarung zum Nachteil des Auftraggebers ist unwirksam. Ohne Anwendbarkeit des Gesetzes offen. -/
def vorschussAnspruch (maklervertrag : Option Datum) : Wertung :=
  match Uebergang.stammgesetzAnwendbar maklervertrag with
  | .ja => .nein
  | _ => .offen

/-- @key p7/abs1/satz1

    § 7 Abs 1 Satz 1: Ist der Anspruch am Tag `tag` entstanden (mit der Rechtswirksamkeit des Geschäfts)? -/
def entstandenAm (wirksamSeit : Option Datum) (tag : Datum) : Wertung :=
  match wirksamSeit with
  | none => .offen
  | some w => ofBool (Datum.le w tag)

/-- § 7 Abs 2 ‚soweit‘: die Provision nach Abzug des auf den nicht ausgeführten Teil entfallenden Anteils; `none`, wenn die Werte nicht passen oder Auf- und Abrunden verschieden ausfallen. -/
def nachAusfall (provision gesamtwert nichtAusgefuehrt : Nat) : Option Nat :=
  if gesamtwert = 0 || gesamtwert < nichtAusgefuehrt then none
  else
    let ab := provision * nichtAusgefuehrt
    if ab % gesamtwert = 0 then some (provision - ab / gesamtwert) else none

/-! ## Mehrere Makler (§ 6 Abs 5) -/

/-- Was über das Überwiegen der Verdienstlichkeit feststeht. -/
inductive Ueberwiegen where
  /-- Ein Makler (seine Nummer) hat eindeutig überwogen (Satz 2). -/
  | eindeutig (makler : Nat)
  /-- Nicht feststellbar (Satz 3); `gewichte` nach der Verdienstlichkeit, leer heißt im Zweifel zu gleichen Teilen. -/
  | nichtFeststellbar (gewichte : List Nat)
  deriving DecidableEq, Repr

/-- Der Anteil eines Maklers als Bruch (Zähler, Nenner). -/
structure Anteil where
  zaehler : Nat
  nenner : Nat
  deriving DecidableEq, Repr

/-- @key p6/abs5/satz1, p6/abs5/satz2, p6/abs5/satz3

    § 6 Abs 5 Satz 1 bis 3: Die Anteile von `n` Maklern, für die die Provisionsvoraussetzungen vorliegen: eindeutiges Überwiegen gibt dem einen alles, sonst nach Verdienstlichkeit, im Zweifel gleich. Die Provision wird nur einmal geschuldet (die Anteile ergeben zusammen eins). `none` für unpassende Eingaben. -/
def anteile (n : Nat) (u : Ueberwiegen) : Option (List Anteil) :=
  if n = 0 then none else
  match u with
  | .eindeutig m => if m < n then some ((List.range n).map fun i => ⟨if i = m then 1 else 0, 1⟩) else none
  | .nichtFeststellbar g =>
    if g.isEmpty then some ((List.range n).map fun _ => ⟨1, n⟩)
    else if g.length = n && 0 < g.sum then some (g.map fun w => ⟨w, g.sum⟩) else none

/-- @key p6/abs5/satz4

    § 6 Abs 5 Satz 4: Was der Auftraggeber nach einer Zahlung an einen Makler noch insgesamt schuldet: Überzahlt er ohne grobe Fahrlässigkeit, ist er im Betrag der Überzahlung gegenüber allen befreit; bei grober Fahrlässigkeit zählt nur der Anteil, der dem Empfänger zusteht. Offen, wenn die Fahrlässigkeit offen ist und es darauf ankommt. -/
def restschuld (gesamt anteilDesEmpfaengers bezahlt : Nat) (grobeFahrlaessigkeit : Wertung) : Option Nat :=
  let befreit := gesamt - min bezahlt gesamt
  let nurAnteil := gesamt - min bezahlt anteilDesEmpfaengers
  match grobeFahrlaessigkeit with
  | .nein => some befreit
  | .ja => some nurAnteil
  | .offen => if befreit = nurAnteil then some befreit else none

/-- @key p6/abs5/satz5

    § 6 Abs 5 Satz 5: Der Ausgleich, den verkürzte Makler vom überzahlten Makler verlangen können: die Überzahlung. -/
def ausgleich (anteilDesEmpfaengers bezahlt : Nat) : Nat := bezahlt - anteilDesEmpfaengers

/-! ## Vermittlung von Wohnungsmietverträgen (§ 17a) -/

/-- Wer den Makler zuerst beauftragt hat (§ 17a Abs 1 und 2). -/
inductive Erstauftraggeber where
  /-- Der Vermieter oder ein von diesem Berechtigter, im eigenen Namen. -/
  | vermieter
  | wohnungssuchender
  deriving DecidableEq, Repr

/-- Gründe, aus denen eine Provision mit dem Wohnungssuchenden nicht vereinbart werden kann. -/
inductive Ausschluss where
  /-- Abs 1 und 2. -/
  | vermieterWarErster
  /-- Abs 3 Z 1. -/
  | verflechtung
  /-- Abs 3 Z 2. -/
  | maklervertragVermieden
  /-- Abs 3 Z 3. -/
  | inseriertMitEinverstaendnis
  deriving DecidableEq, Repr

/-- Ergebnis für die Frage: Darf der Makler vom Wohnungssuchenden eine Provision vereinbaren? -/
inductive Zulaessigkeit where
  /-- Nach § 17a nicht ausgeschlossen (Höhe und §§ 6 und 7 bleiben zu prüfen). -/
  | moeglich
  | ausgeschlossen (grund : Ausschluss)
  /-- § 17a gilt für diesen Vertrag nicht (vor dem 1. 7. 2023 geschlossen). -/
  | altesRecht
  /-- Abs 6: Dienst-, Natural- oder Werkswohnung; § 17a Abs 1 bis 5 regelt es nicht. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- @key p17a/abs1, p17a/abs2, p17a/abs3/satz1, p17a/abs3/z1, p17a/abs3/z2, p17a/abs3/z3, p17a/abs6

    Die Wohnungsmiete (§ 17a). Alle Felder sind Pflichtfelder. -/
structure Wohnungsmiete where
  /-- Der Tag, an dem der Maklervertrag geschlossen wurde. -/
  maklervertrag : Option Datum
  /-- Erstauftraggeber (Abs 1 und 2). -/
  erster : Option Erstauftraggeber
  /-- Abs 3 Z 1: Beteiligung oder Einfluss zwischen Vermieter oder Verwalter und Makler. -/
  verflechtung : Wertung
  /-- Abs 3 Z 2: Vom Maklervertrag wurde abgesehen, damit der Wohnungssuchende provisionspflichtig wird. -/
  maklervertragVermieden : Wertung
  /-- Abs 3 Z 3: Der Makler inseriert oder bewirbt die Wohnung mit Einverständnis des Vermieters. -/
  inseriertMitEinverstaendnis : Option Bool
  /-- Abs 6: Dienstgeber mietet, um eine Dienst-, Natural- oder Werkswohnung zur Verfügung zu stellen. -/
  dienstwohnung : Option Bool
  deriving DecidableEq, Repr

/-- § 17a: Kann der Makler vom Wohnungssuchenden eine Provision vereinbaren? Ein feststehender Ausschlussgrund schlägt offene Merkmale. -/
def vomWohnungssuchenden (w : Wohnungsmiete) : Zulaessigkeit :=
  match Uebergang.regime17a w.maklervertrag with
  | .alt => .altesRecht
  | .offen => .offen
  | .neu =>
    match w.dienstwohnung with
    | some true => .nichtGeregelt
    | none => .offen
    | some false =>
      match w.erster with
      | none => .offen
      | some .vermieter => .ausgeschlossen .vermieterWarErster
      | some .wohnungssuchender =>
        if w.verflechtung = .ja then .ausgeschlossen .verflechtung
        else if w.maklervertragVermieden = .ja then .ausgeschlossen .maklervertragVermieden
        else if w.inseriertMitEinverstaendnis = some true then .ausgeschlossen .inseriertMitEinverstaendnis
        else if w.verflechtung = .offen || w.maklervertragVermieden = .offen || w.inseriertMitEinverstaendnis = none then .offen
        else .moeglich

/-- Muster: ab dem 1. 7. 2023 geschlossener Maklervertrag, der Wohnungssuchende war zuerst, keine Ausnahme. -/
def musterMiete : Wohnungsmiete :=
  { maklervertrag := some ⟨2026, 3, 2⟩, erster := some .wohnungssuchender, verflechtung := .nein, maklervertragVermieden := .nein,
    inseriertMitEinverstaendnis := some false, dienstwohnung := some false }

/-- An wen der Wohnungssuchende leisten soll (§ 17a Abs 5). -/
inductive Empfaenger where
  /-- Ein nicht provisionsberechtigter Immobilienmakler oder der Vermieter (Z 1). -/
  | nichtBerechtigterMaklerOderVermieter
  /-- Der frühere Mieter oder ein sonstiger Dritter (Z 2). -/
  | frueherMieterOderDritter
  deriving DecidableEq, Repr

/-- @key p17a/abs5/satz1, p17a/abs5/z1, p17a/abs5/z2

    § 17a Abs 5: Ist die Verpflichtung des Wohnungssuchenden zu einer Provision oder sonstigen Leistung im Zusammenhang mit der Vermittlung oder dem Mietvertrag unwirksam? Z 2 nur ohne gleichwertige Gegenleistung. Vor dem 1. 7. 2023 geschlossene Verträge und Dienstwohnungen regelt Abs 5 nicht (offen). -/
def vereinbarungUnwirksam (vertrag : Option Datum) (dienstwohnung : Option Bool) (e : Empfaenger) (gleichwertigeGegenleistung : Wertung) : Wertung :=
  if Uebergang.regime17a vertrag ≠ .neu || dienstwohnung ≠ some false then .offen
  else match e with
    | .nichtBerechtigterMaklerOderVermieter => .ja
    | .frueherMieterOderDritter => nicht gleichwertigeGegenleistung

/-- Zu Abs 5 Z 2 (‚soweit‘): der unwirksame Betrag, wenn die Gegenleistung nicht gleichwertig ist: Lesart A der ganze Betrag, Lesart B der den Wert der Gegenleistung übersteigende Teil. Angegeben nur, wenn beide übereinstimmen. -/
def unwirksamerBetrag (betrag wertDerGegenleistung : Nat) : Option Nat :=
  if betrag = betrag - wertDerGegenleistung then some betrag else none

/-- @key p17a/abs4/satz1

    § 17a Abs 4 Satz 1: Ist der Maklervertrag über die Vermittlung eines Wohnungsmietvertrags mit Datum schriftlich oder auf einem anderen dauerhaften Datenträger festgehalten? Ohne neues Regime offen. -/
def dokumentationErfuellt (vertrag : Option Datum) (mitDatum schriftlichOderDauerhaft : Option Bool) : Wertung :=
  if Uebergang.regime17a vertrag ≠ .neu then .offen
  else und (ausTatsache mitDatum) (ausTatsache schriftlichOderDauerhaft)

/-- Wer nach § 17a Abs 7 handelt und was er tut. -/
inductive Tat where
  /-- Z 1: Immobilienmakler oder Vertreter vereinbart, fordert oder nimmt entgegen Abs 1, 3 oder 5 eine Leistung. -/
  | maklerVereinbartFordertNimmt
  /-- Z 2: Vermieter, Vertreter, früherer Mieter oder Dritter vereinbart, fordert oder nimmt entgegen Abs 5 eine Leistung. -/
  | andereVereinbarenFordernNehmen
  /-- Z 3: Immobilienmakler hält den Maklervertrag nicht fest. -/
  | keineDokumentation
  deriving DecidableEq, Repr

/-- Ergebnis der Strafprüfung nach dem Maklergesetz. -/
inductive Strafe where
  /-- Höchststrafe in Cent. -/
  | bisCent (hoechststrafe : Nat)
  /-- Nicht nach § 17a Abs 7 strafbar (kein Verstoß, oder vor dem 1. 7. 2023 gesetzt, oder von § 27 Abs 5 MRG erfasst). -/
  | keineNachMaklerG
  | offen
  deriving DecidableEq, Repr

/-- @key p17a/abs7/satz1, p17a/abs7/z1, p17a/abs7/z2, p17a/abs7/z3, p17a/abs7/s1

    § 17a Abs 7: Höchststrafe 3 600 Euro (Z 1 und 2), 1 500 Euro (Z 3), nur wenn die Tat nicht bereits von § 27 Abs 5 MRG erfasst ist und ab dem 1. 7. 2023 gesetzt wurde. `verstoss` kommt aus den Regeln zu Abs 1, 3, 4 und 5. -/
def verwaltungsstrafe (tathandlung : Option Datum) (tat : Tat) (verstoss : Wertung) (vonMrg27Abs5Erfasst : Wertung) : Strafe :=
  match Uebergang.regimeTathandlung tathandlung with
  | .alt => .keineNachMaklerG
  | .offen => .offen
  | .neu =>
    match und verstoss (nicht vonMrg27Abs5Erfasst) with
    | .nein => .keineNachMaklerG
    | .offen => .offen
    | .ja =>
      match tat with
      | .keineDokumentation => .bisCent 150000
      | _ => .bisCent 360000

/-! ## Sätze -/

/-- Kommt weder das vermittelte noch ein gleichwertiges Geschäft zustande, gibt es keine Provision, was immer sonst offen ist. -/
theorem ohne_geschaeft_keine_provision (v : Vermittlung) (h : v.zustande = some .nichts)
    (hr : Uebergang.stammgesetzAnwendbar v.maklervertrag = .ja) : anspruch v = .bestehtNicht .keinGeschaeft := by
  simp [anspruch, hr, ergebnis, voraussetzungen, h]

/-- Die Beispiele des § 6: Jeder Grund wird erreicht, und jede Voraussetzung ist für den Anspruch nötig. -/
theorem gruende_grenzfaelle :
    anspruch muster = .besteht ∧
    anspruch { muster with zustande := some .nichts } = .bestehtNicht .keinGeschaeft ∧
    anspruch { muster with zustande := some (.anderes .nein) } = .bestehtNicht .keinGeschaeft ∧
    anspruch { muster with zustande := some (.anderes .ja) } = .besteht ∧
    anspruch { muster with zustande := some (.anderes .offen) } = .offen ∧
    anspruch { muster with zustande := none } = .offen ∧
    anspruch { muster with verdienstlichUndUrsaechlich := .nein } = .bestehtNicht .nichtVerdienstlich ∧
    anspruch { muster with nurNamhaftmachung := some true } = .bestehtNicht .nurNamhaftmachung ∧
    anspruch { muster with nurNamhaftmachung := some true, abweichenderGebrauch := .ja } = .besteht ∧
    anspruch { muster with nurNamhaftmachung := none } = .offen := by
  decide

/-- § 6 Abs 4: Makler als Vertragspartner oder ihm gleichkommend, sowie nicht offengelegtes Naheverhältnis. -/
theorem partner_und_naheverhaeltnis_grenzfaelle :
    anspruch { muster with selbstVertragspartner := some true } = .bestehtNicht .maklerIstPartner ∧
    anspruch { muster with wirtschaftlichGleichkommend := .ja } = .bestehtNicht .maklerIstPartner ∧
    anspruch { muster with wirtschaftlichGleichkommend := .offen } = .offen ∧
    anspruch { muster with beeintraechtigendesNaheverhaeltnis := .ja } = .bestehtNicht .naheverhaeltnisNichtOffengelegt ∧
    anspruch { muster with beeintraechtigendesNaheverhaeltnis := .ja, unverzueglichHingewiesen := .ja } = .besteht ∧
    anspruch { muster with beeintraechtigendesNaheverhaeltnis := .ja, unverzueglichHingewiesen := .offen } = .offen := by
  decide

/-- § 6 Abs 4 Satz 1: Wird der Makler selbst Vertragspartner, besteht nie ein Anspruch. -/
theorem maklerIstPartner_keine_provision (v : Vermittlung) (h : v.selbstVertragspartner = some true) : anspruch v ≠ .besteht := by
  have : ∀ a, ergebnis (voraussetzungen v) a ≠ .besteht := by
    intro a
    unfold ergebnis
    cases hf : (voraussetzungen v).find? (fun b => b.1 == .nein) with
    | some b => simp
    | none =>
      exfalso
      have := List.find?_eq_none.mp hf (und (nicht (ausTatsache v.selbstVertragspartner)) (nicht v.wirtschaftlichGleichkommend), Grund.maklerIstPartner)
        (by simp [voraussetzungen])
      apply this
      simp [h, ausTatsache, ofBool, nicht, und]
  unfold anspruch
  split
  · decide
  · decide
  · exact this v.ausfuehrung

/-- § 7 Abs 1: Ohne Rechtswirksamkeit kein Anspruch. -/
theorem ohne_rechtswirksamkeit_kein_anspruch (v : Vermittlung) (h : v.rechtswirksam = .nein) : anspruch v ≠ .besteht := by
  have : ∀ a, ergebnis (voraussetzungen v) a ≠ .besteht := by
    intro a
    unfold ergebnis
    cases hf : (voraussetzungen v).find? (fun b => b.1 == .nein) with
    | some b => simp
    | none =>
      exfalso
      have := List.find?_eq_none.mp hf (v.rechtswirksam, Grund.nochNichtEntstanden) (by simp [voraussetzungen])
      apply this
      simp [h]
  unfold anspruch
  split
  · decide
  · decide
  · exact this v.ausfuehrung

/-- § 7 Abs 1 Satz 2 und § 7 Abs 2: Ausfall des Vertrags, beidseitig. Wird er ganz nicht ausgeführt und hat der Auftraggeber das nicht zu vertreten, entfällt der Anspruch; hat er es zu vertreten oder bei Verzug die Schritte nicht nachgewiesen, bleibt er. -/
theorem ausfall_grenzfaelle :
    anspruch { muster with ausfuehrung := .ganzUnterblieben .nein false .nein } = .bestehtNicht .entfallen ∧
    anspruch { muster with ausfuehrung := .ganzUnterblieben .ja false .ja } = .besteht ∧
    anspruch { muster with ausfuehrung := .ganzUnterblieben .nein true .nein } = .besteht ∧
    anspruch { muster with ausfuehrung := .ganzUnterblieben .nein true .ja } = .bestehtNicht .entfallen ∧
    anspruch { muster with ausfuehrung := .ganzUnterblieben .offen false .ja } = .offen ∧
    anspruch { muster with ausfuehrung := .teilweiseUnterblieben .nein false .nein } = .teilweiseEntfallen ∧
    anspruch { muster with ausfuehrung := .teilweiseUnterblieben .ja false .nein } = .besteht ∧
    anspruch { muster with ausfuehrung := .teilweiseUnterblieben .offen false .nein } = .offen := by
  decide

/-- § 7 Abs 1: Anspruch erst mit der Wirksamkeit, und kein Vorschuss. -/
theorem entstehen_und_vorschuss :
    entstandenAm (some ⟨2026, 5, 4⟩) ⟨2026, 5, 3⟩ = .nein ∧ entstandenAm (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ = .ja ∧
    entstandenAm none ⟨2026, 5, 4⟩ = .offen ∧ vorschussAnspruch (some ⟨2026, 3, 2⟩) = .nein ∧ vorschussAnspruch (some ⟨1995, 3, 2⟩) = .offen ∧
    vorschussAnspruch none = .offen := by
  decide

/-- Art 3 Abs 2: Alte Verträge bekommen nie still das heutige Recht. -/
theorem alter_vertrag_nicht_anwendbar :
    anspruch { muster with maklervertrag := some ⟨1996, 6, 30⟩ } = .nichtAnwendbar ∧ anspruch { muster with maklervertrag := some ⟨1996, 7, 1⟩ } = .besteht ∧
    anspruch { muster with maklervertrag := none } = .offen := by
  decide

/-- § 7 Abs 2 ‚soweit‘: die Hälfte nicht ausgeführt halbiert die Provision; bei Rundungsbedarf oder unpassenden Werten offen. -/
theorem provision_bei_ausfall_grenzfaelle :
    nachAusfall 1000000 30000000 15000000 = some 500000 ∧ nachAusfall 1000000 30000000 0 = some 1000000 ∧
    nachAusfall 1000000 30000000 30000000 = some 0 ∧ nachAusfall 100 3 1 = none ∧ nachAusfall 100 0 0 = none ∧
    nachAusfall 100 10 11 = none := by
  decide

/-- § 6 Abs 5 Satz 1 bis 3: Die Anteile ergeben zusammen die ganze Provision. -/
theorem makler_anteile_beispiele :
    anteile 3 (.eindeutig 1) = some [⟨0, 1⟩, ⟨1, 1⟩, ⟨0, 1⟩] ∧ anteile 3 (.eindeutig 3) = none ∧
    anteile 2 (.nichtFeststellbar []) = some [⟨1, 2⟩, ⟨1, 2⟩] ∧ anteile 2 (.nichtFeststellbar [3, 1]) = some [⟨3, 4⟩, ⟨1, 4⟩] ∧
    anteile 2 (.nichtFeststellbar [1]) = none ∧ anteile 2 (.nichtFeststellbar [0, 0]) = none ∧ anteile 0 (.nichtFeststellbar []) = none ∧
    anteile 2 (.nichtFeststellbar [1, 0]) = some [⟨1, 1⟩, ⟨0, 1⟩] := by
  decide

/-- § 6 Abs 5 Satz 4 und 5: Befreiung ohne grobe Fahrlässigkeit im Betrag der Überzahlung, Ausgleich unter den Maklern. -/
theorem ueberzahlung_grenzfaelle :
    restschuld 1000 500 700 .nein = some 300 ∧ restschuld 1000 500 700 .ja = some 500 ∧ restschuld 1000 500 700 .offen = none ∧
    restschuld 1000 500 400 .offen = some 600 ∧ restschuld 1000 500 500 .nein = some 500 ∧ restschuld 1000 500 2000 .nein = some 0 ∧
    ausgleich 500 700 = 200 ∧ ausgleich 500 500 = 0 := by
  decide

/-- § 17a Abs 1 und 2: Hat der Vermieter zuerst beauftragt, kann mit dem Wohnungssuchenden nie eine Provision vereinbart werden. -/
theorem vermieter_zuerst_dann_nie_der_suchende (w : Wohnungsmiete) (hv : Uebergang.regime17a w.maklervertrag = .neu)
    (hd : w.dienstwohnung = some false) (he : w.erster = some .vermieter) :
    vomWohnungssuchenden w = .ausgeschlossen .vermieterWarErster := by
  simp [vomWohnungssuchenden, hv, hd, he]

/-- § 41 Abs 5: Ein vor dem 1. 7. 2023 geschlossener Vertrag fällt nie unter das Erstauftraggeberprinzip. -/
theorem alter_vertrag_kein_bestellerprinzip (w : Wohnungsmiete) (h : Uebergang.regime17a w.maklervertrag = .alt) :
    vomWohnungssuchenden w = .altesRecht := by
  simp [vomWohnungssuchenden, h]

/-- § 17a Abs 2 und 3: Möglich ist die Provision nur, wenn der Wohnungssuchende zuerst beauftragt hat und feststeht, dass keine Ausnahme vorliegt. -/
theorem moeglich_nur_bei_erstauftrag_ohne_verflechtung (w : Wohnungsmiete) (h : vomWohnungssuchenden w = .moeglich) :
    w.erster = some .wohnungssuchender ∧ w.verflechtung = .nein ∧ w.maklervertragVermieden = .nein ∧
    w.inseriertMitEinverstaendnis = some false := by
  obtain ⟨mv, er, vf, mm, ins, dw⟩ := w
  unfold vomWohnungssuchenden at h
  dsimp only at h ⊢
  cases hr : Uebergang.regime17a mv <;> rw [hr] at h <;> try cases h
  cases dw with
  | none => cases h
  | some d =>
    cases d with
    | true => cases h
    | false =>
      cases er with
      | none => cases h
      | some e =>
        cases e with
        | vermieter => cases h
        | wohnungssuchender =>
          cases vf <;> cases mm <;> cases ins <;> (try rename_i b <;> cases b) <;> simp_all

/-- § 17a: alle Ausgänge. -/
theorem wohnungsmiete_grenzfaelle :
    vomWohnungssuchenden musterMiete = .moeglich ∧
    vomWohnungssuchenden { musterMiete with erster := some .vermieter } = .ausgeschlossen .vermieterWarErster ∧
    vomWohnungssuchenden { musterMiete with verflechtung := .ja } = .ausgeschlossen .verflechtung ∧
    vomWohnungssuchenden { musterMiete with maklervertragVermieden := .ja } = .ausgeschlossen .maklervertragVermieden ∧
    vomWohnungssuchenden { musterMiete with inseriertMitEinverstaendnis := some true } = .ausgeschlossen .inseriertMitEinverstaendnis ∧
    vomWohnungssuchenden { musterMiete with verflechtung := .offen } = .offen ∧
    vomWohnungssuchenden { musterMiete with maklervertragVermieden := .offen } = .offen ∧
    vomWohnungssuchenden { musterMiete with inseriertMitEinverstaendnis := none } = .offen ∧
    vomWohnungssuchenden { musterMiete with verflechtung := .offen, inseriertMitEinverstaendnis := some true } = .ausgeschlossen .inseriertMitEinverstaendnis := by
  decide

/-- § 17a Abs 6 und § 41 Abs 5: Dienstwohnung, alte Verträge, Unbekanntes. -/
theorem wohnungsmiete_sonderfaelle :
    vomWohnungssuchenden { musterMiete with dienstwohnung := some true, erster := some .vermieter } = .nichtGeregelt ∧
    vomWohnungssuchenden { musterMiete with dienstwohnung := none, erster := some .vermieter } = .offen ∧
    vomWohnungssuchenden { musterMiete with maklervertrag := some ⟨2023, 6, 30⟩ } = .altesRecht ∧
    vomWohnungssuchenden { musterMiete with maklervertrag := some ⟨2023, 7, 1⟩ } = .moeglich ∧
    vomWohnungssuchenden { musterMiete with maklervertrag := none } = .offen ∧ vomWohnungssuchenden { musterMiete with erster := none } = .offen := by
  decide

/-- § 17a Abs 5: an Makler oder Vermieter unwirksam, an den früheren Mieter nur ohne gleichwertige Gegenleistung. -/
theorem unwirksamkeit_grenzfaelle :
    vereinbarungUnwirksam (some ⟨2026, 3, 2⟩) (some false) .nichtBerechtigterMaklerOderVermieter .ja = .ja ∧
    vereinbarungUnwirksam (some ⟨2026, 3, 2⟩) (some false) .frueherMieterOderDritter .ja = .nein ∧
    vereinbarungUnwirksam (some ⟨2026, 3, 2⟩) (some false) .frueherMieterOderDritter .nein = .ja ∧
    vereinbarungUnwirksam (some ⟨2026, 3, 2⟩) (some false) .frueherMieterOderDritter .offen = .offen ∧
    vereinbarungUnwirksam (some ⟨2023, 6, 30⟩) (some false) .nichtBerechtigterMaklerOderVermieter .ja = .offen ∧
    vereinbarungUnwirksam (some ⟨2026, 3, 2⟩) (some true) .nichtBerechtigterMaklerOderVermieter .ja = .offen ∧
    unwirksamerBetrag 1000 0 = some 1000 ∧ unwirksamerBetrag 1000 400 = none ∧ unwirksamerBetrag 0 400 = some 0 := by
  decide

/-- § 17a Abs 4: Datum und dauerhafter Datenträger. -/
theorem dokumentation_grenzfaelle :
    dokumentationErfuellt (some ⟨2026, 3, 2⟩) (some true) (some true) = .ja ∧ dokumentationErfuellt (some ⟨2026, 3, 2⟩) (some false) (some true) = .nein ∧
    dokumentationErfuellt (some ⟨2026, 3, 2⟩) (some true) (some false) = .nein ∧ dokumentationErfuellt (some ⟨2026, 3, 2⟩) none (some true) = .offen ∧
    dokumentationErfuellt (some ⟨2023, 6, 30⟩) (some true) (some true) = .offen := by
  decide

/-- § 17a Abs 7: Höchststrafen, Vorrang des § 27 Abs 5 MRG und zeitliche Grenze. -/
theorem strafe_grenzfaelle :
    verwaltungsstrafe (some ⟨2026, 1, 1⟩) .maklerVereinbartFordertNimmt .ja .nein = .bisCent 360000 ∧
    verwaltungsstrafe (some ⟨2026, 1, 1⟩) .andereVereinbarenFordernNehmen .ja .nein = .bisCent 360000 ∧
    verwaltungsstrafe (some ⟨2026, 1, 1⟩) .keineDokumentation .ja .nein = .bisCent 150000 ∧
    verwaltungsstrafe (some ⟨2026, 1, 1⟩) .keineDokumentation .ja .ja = .keineNachMaklerG ∧
    verwaltungsstrafe (some ⟨2026, 1, 1⟩) .keineDokumentation .ja .offen = .offen ∧
    verwaltungsstrafe (some ⟨2026, 1, 1⟩) .keineDokumentation .nein .offen = .keineNachMaklerG ∧
    verwaltungsstrafe (some ⟨2023, 6, 30⟩) .keineDokumentation .ja .nein = .keineNachMaklerG ∧
    verwaltungsstrafe none .keineDokumentation .ja .nein = .offen := by
  decide

end AustrianLawLean.MaklerG.Provision

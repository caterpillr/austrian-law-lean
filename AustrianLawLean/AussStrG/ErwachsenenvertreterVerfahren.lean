import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Geltung

/-!
# Einleitung, Abklärung, Erstanhörung, Rechtsbeistand und einstweiliger Erwachsenenvertreter (§§ 117 bis 120 AußStrG)

Wie das Verfahren über die Bestellung eines gerichtlichen Erwachsenenvertreters beginnt, wann der Erwachsenenschutzverein abklärt, wie die erste Anhörung abläuft, wer die betroffene Person vertritt und wann es schon vor dem
Ende einen einstweiligen Vertreter gibt. **Ab wann:** seit 1. Juli 2018 (§ 207m Abs 1), § 118 Abs 4 (Videoanhörung) seit 14. Juli 2023 (§ 207q), § 120 Abs 3 Satz 1 bis 3 gleichfalls seit 1. Juli 2018 (die Sätze standen schon in der Fassung vom 15. Juli 2018 gleichlautend, `NOR40192612`); für frühere Tage ‚none‘.
Verfahren, die am 1. Juli 2018 anhängig waren, regelt `AussStrG.Geltung.fortsetzung207m`. Die Voraussetzungen der Erwachsenenvertretung selbst stehen in `ABGB.Erwachsenenschutz`, die Zustellungen in
`AussStrG.ErwachsenenschutzVerfahrensrechte`, Bestellung und Ende in `AussStrG.ErwachsenenvertreterBeschluss`.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 117 (`NOR40192609`), § 117a (`NOR40192625`), § 118 (`NOR40254141`), § 119 (`NOR40192611`), § 120 (`NOR40204941`).

Zitate:
* **§ 117 AußStrG:**
  * § 117 Abs 1: „Das Verfahren über die Bestellung eines gerichtlichen Erwachsenenvertreters für eine Person ist einzuleiten, wenn sie selbst die Bestellung beantragt oder von Amts wegen, etwa auf Grund einer Mitteilung.“
  * § 117 Abs 2: „Ist die Person noch minderjährig, so kann das Verfahren frühestens drei Monate vor Erreichen der Volljährigkeit eingeleitet werden; die Bestellung eines gerichtlichen Erwachsenenvertreters wird nicht vor Eintritt der Volljährigkeit wirksam.“
* **§ 117a AußStrG:**
  * § 117a Abs 1 Satz 1: „Liegen konkrete und begründete Anhaltspunkte für die Notwendigkeit der Bestellung eines gerichtlichen Erwachsenenvertreters vor, so hat das Gericht zunächst den Erwachsenenschutzverein (§ 1 ErwSchVG) mit der Abklärung (§ 4a ErwSchVG) zu beauftragen.“
  * § 117a Abs 1 Satz 2: „Es hat Auszüge aus dem Grundbuch und dem Firmenbuch, eine Übersicht über die anhängigen Gerichtsverfahren und über den sozialversicherungsrechtlichen Status (Versicherungsdatenauszug, zuständiger Versicherungsträger) sowie allenfalls weitere erforderliche Unterlagen beizuschaffen und dem Auftrag beizulegen.“
  * § 117a Abs 2: „Die betroffene Person ist unverzüglich von der Befassung des Erwachsenenschutzvereins zu verständigen.“
* **§ 118 AußStrG:**
  * § 118 Abs 1 Satz 1: „Setzt das Gericht das Verfahren fort, so hat es sich einen persönlichen Eindruck von der vom Verfahren betroffenen Person zu verschaffen.“
  * § 118 Abs 1 Satz 2: „Es hat sie über Grund und Zweck des Verfahrens, die Aufgaben eines Rechtsbeistands im Verfahren und die Möglichkeit, einen solchen selbst zu wählen, zu unterrichten und Gelegenheit zur Stellungnahme zu geben.“
  * § 118 Abs 2 Satz 1: „Ist das Erscheinen der betroffenen Person vor Gericht unmöglich, untunlich oder ihrem Wohl abträglich, so hat das Gericht sie aufzusuchen.“
  * § 118 Abs 2 Satz 2: „Eine zwangsweise Vorführung der betroffenen Person ist nicht zulässig.“
  * § 118 Abs 3: „Kann sich das Gericht wegen aus dem Aufenthalt der betroffenen Person resultierender unverhältnismäßiger Schwierigkeiten oder Kosten keinen persönlichen Eindruck von der betroffenen Person verschaffen, so kann die Erstanhörung im Weg der Rechtshilfe erfolgen.“
  * § 118 Abs 4: „Das Gericht kann die Erstanhörung unter Verwendung geeigneter technischer Kommunikationsmittel zur Wort- und Bildübertragung durchführen und der Anhörung beizuziehende Personen teilnehmen lassen, wenn die Gesundheit einer am Verfahren beteiligten Person durch ihre persönliche Teilnahme aufgrund einer allgemein vorherrschenden Krisensituation ernstlich gefährdet wäre und die Gefährdung nicht anders abgewendet werden kann.“
* **§ 119 AußStrG:**
  * § 119 Satz 1: „Ist das Verfahren auf Grund der Ergebnisse der Erstanhörung fortzusetzen, so hat das Gericht für einen Rechtsbeistand der betroffenen Person im Verfahren zu sorgen.“
  * § 119 Satz 2: „Hat sie keinen geeigneten gesetzlichen oder selbstgewählten Vertreter, so hat das Gericht für sie mit sofortiger Wirksamkeit einen Vertreter für das Verfahren zu bestellen.“
  * § 119 Satz 3: „Er ist zu entheben, sobald die betroffene Person einen anderen geeigneten Vertreter gewählt und dem Gericht bekannt gegeben hat.“
* **§ 120 AußStrG:**
  * § 120 Abs 1: „Erfordert es das Wohl der betroffenen Person, so hat ihr das Gericht zur Besorgung dringender Angelegenheiten längstens für die Dauer des Verfahrens einen einstweiligen Erwachsenenvertreter mit sofortiger Wirksamkeit zu bestellen.“
  * § 120 Abs 2 Satz 1: „Ein einstweiliger Erwachsenenvertreter kann erst nach Abklärung durch den Erwachsenenschutzverein und Durchführung der Erstanhörung bestellt werden, es sei denn, dass sonst ein erheblicher und unwiederbringlicher Nachteil für die betroffene Person zu befürchten ist.“
  * § 120 Abs 2 Satz 2: „Die Abklärung und die Erstanhörung sind unverzüglich nachzuholen.“
  * § 120 Abs 3 Satz 1: „Ein einstweiliger Erwachsenenvertreter kann auch für denselben Wirkungsbereich wie ein bereits eingesetzter Vertreter bestellt werden.“
  * § 120 Abs 3 Satz 2: „Ansonsten gelten für die einstweilige Erwachsenenvertretung die Regelungen über die gerichtliche Erwachsenenvertretung.“
  * § 120 Abs 3 Satz 3: „Die einstweilige Erwachsenenvertretung ist im Österreichischen Zentralen Vertretungsverzeichnis einzutragen.“
  * § 120 Abs 3 Satz 4: „§ 123 – ausgenommen Abs. 1 Z 4 und 5 – und § 126 sind sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz, mit Text, alle Treffer geholt: § 117: 20, § 117a: 1, § 118: 8, § 119: 18, § 120: 32. VwGH nicht abgefragt; VfGH abgefragt (Rechtssätze je Norm, 23. Dezember 2026): keine Aufhebung. Zu § 117 G498/2015 und G569/2015 (19. 11. 2015) sowie G286/09 (28. 1. 2010), zu § 118 G139/2018 (12. 6. 2018): Zurückweisungen, ohne Entscheidung über die Bestimmungen. Viele Rechtssätze sind zum
Sachwalterrecht ergangen; das Gesetz verwendet heute den Erwachsenenvertreter.
* § 117, OGH **RS0013479** (`ECLI:AT:OGH0002:1993:RS0013479`, 1Ob523/93; 10Ob97/00p; 2024-09-10): »§ 117 Abs 1 AußStrG verpflichtet das Gericht zum amtswegigen Verfahren, wenn sich begründete Anhaltspunkte für die Notwendigkeit der Bestellung eines Sachwalters zur Wahrung der Belange des Betroffenen ergeben (Maurer in RZ 1986, 76). Die Bestellung eines Sachwalters für einen Behinderten ist eine Maßnahme der Rechtsfürsorge, es geht um den Schutz des Betroffenen.« Einordnung: im Modell berücksichtigt in `einleitung117`: von Amts wegen bei begründeten Anhaltspunkten.
* § 117, OGH **RS0126667** (`ECLI:AT:OGH0002:2011:RS0126667`, 2Ob21/11v; 3Ob73/12z; 2026-09-17): »Es würde dem Zweck des eingeleiteten oder fortgesetzten Überprüfungsverfahrens widersprechen, wenn schon zu Beginn konkrete Feststellungen über vorliegende oder nicht vorliegende psychische Erkrankungen oder geistige Behinderungen sowie konkrete Gefährdungen verlangt werden würden.« Einordnung: gelesen: zu Beginn sind keine Feststellungen zu Erkrankung und Gefährdung zu verlangen; das Modell verlangt Anhaltspunkte als Wertung, keine Feststellungen.
* § 117, OGH **RS0006610** (`ECLI:AT:OGH0002:1985:RS0006610`, 2Ob604/85; 2Ob623/86; 2026-02-25): »Dritte Personen haben kein Antragsrecht und auch keinen Anspruch auf Bestellung eines Sachwalters. Es ist daher auch über eine Mitteilung solcher Personen ein Einstellungsbeschluss nicht erforderlich, wenn nach den Verfahrensergebnissen die Bestellung eines Sachwalters nicht gerechtfertigt ist. Diese Personen haben keinen Anspruch auf eine Entscheidung des Gerichts.« Einordnung: gelesen: Dritte haben kein Antragsrecht und keinen Anspruch auf Bestellung oder auf eine Entscheidung des Gerichts.
* § 117, OGH **RS0122919** (`ECLI:AT:OGH0002:2007:RS0122919`, 10Ob60/07g; 2Ob208/08i; 2008-10-30): »Ein Dritter (sei es auch ein naher Angehöriger der Betroffenen) hat weder nach deutschem Recht noch nach österreichischem Recht - mag er nach deutschem Recht auch ein Interesse an der Bestellung eines Betreuers beziehungsweise Sachwalters haben - im Sachwalterbestellungsverfahren beziehungsweise Betreuungsverfahren ein förmliches Antragsrecht; er ist daher am Verfahren erster Instanz nicht als Partei zu beteiligen.« Einordnung: ebenso: kein förmliches Antragsrecht naher Angehöriger.
* § 117a, OGH **RS0008526** (`ECLI:AT:OGH0002:1989:RS0008526`, 2Ob573/89; 7Ob598/91; 2025-02-25): »Die bloße Behauptung der Notwendigkeit einer Sachwalterbestellung ist für die Einleitung des Verfahrens nicht hinreichend; die Anhaltspunkte müssen konkret und begründet sein; sie haben sich sowohl auf die psychische Krankheit oder geistige Behinderung als auch auf die Notwendigkeit der Sachwalterbestellung zum Schutz der betreffenden Person zu beziehen. Fehlen solche Anhaltspunkte, ist ein Verfahren nach § 236 AußStrG nicht einzuleiten.« Einordnung: gelesen (zu § 236 AußStrG 1854, Kette bis 2025): die bloße Behauptung genügt nicht, die Anhaltspunkte müssen konkret und begründet sein; § 117a Abs 1 verlangt heute ‚konkrete und begründete Anhaltspunkte‘.
* § 118, OGH **RS0124580** (`ECLI:AT:OGH0002:2009:RS0124580`, 10Ob102/08k; 3Ob50/17z; 2026-05-27): »Die Erstanhörung (§ 118 AußStrG) entspricht den für das Sachwalterbestellungsverfahren wesentlichen Grundsätzen der Unmittelbarkeit und des rechtlichen Gehörs.« Einordnung: gelesen: die Erstanhörung entspricht Unmittelbarkeit und rechtlichem Gehör.
* § 118, OGH **RS0131332** (`ECLI:AT:OGH0002:2017:RS0131332`, 3Ob50/17z; 2017-03-29): »Nach einer Zuständigkeitsübertragung gemäß § 111 JN zwischen Erstanhörung und Entscheidung über die Fortsetzung des Sachwalterbestellungsverfahrens muss der nun zuständige Richter sich selbst einen persönlichen Eindruck vom Betroffenen verschaffen, also selbst die Erstanhörung vornehmen.« Einordnung: im Modell berücksichtigt in `erstanhoerungNachZustaendigkeitswechsel`: der neue Richter nimmt sie selbst vor.
* § 118, OGH **RS0124603** (`ECLI:AT:OGH0002:2009:RS0124603`, 7Ob278/08w; 2009-02-11): »Das nicht nach § 121 Abs 3 AußStrG zu rechtfertigende Fernbleiben einer ordnungsgemäß geladenen betroffenen Person kann nicht mit dem Hinweis abgetan werden, sie habe es selbst zu vertreten, wenn sie sich der Mitwirkung an der Verhandlung und damit einer Befragung durch Gericht und Sachverständige entziehe. Um die Entscheidung, ob einer betroffenen Person ein Sachwalter zu bestellen ist, entsprechend den gesetzlich vorgesehenen Kriterien verlässlich treffen zu können, ist vielmehr in einem solchen Fall ein Vorgehen analog § 118 Abs 2 Satz 1 AußStrG in aller Regel unumgänglich.« Einordnung: gelesen: bleibt die geladene Person ungerechtfertigt der Verhandlung fern, ist in aller Regel analog § 118 Abs 2 Satz 1 vorzugehen (Analogie zu § 121, dort nicht gerechnet).
* § 119, OGH **RS0133168** (`ECLI:AT:OGH0002:2020:RS0133168`, 3Ob12/20s; 6Ob208/24t; 2025-04-25): »Der Bestellung eines einstweiligen Erwachsenenvertreters kommt gemäß § 120 Abs 1 AußStrG – ebenso wie der Bestellung eines Rechtsbeistands im Verfahren gemäß § 119 AußStrG – (ex lege) sofortige Wirksamkeit zu. Da es sich hiebei um eine lex specialis zu § 44 AußStrG handelt, ist eine Zuerkennung sofortiger Verbindlichkeit der (ursprünglichen) Erwachsenenvertreterbestellung weder zulässig noch erforderlich, um eine vorübergehende Unterbrechung der Vertretung des Betroffenen zu vermeiden; die Stellung des Revisionsrekurswerbers als einstweiliger Erwachsenenvertreter endet daher – analog § 44 Abs 1 AußStrG – ungeachtet der Aufhebung der Beschlüsse der Vorinstanzen erst mit Wirksamkeit der Bestellung einer anderen Person zum Rechtsbeistand im Verfahren und zum einstweiligen Erwachsenenvertreter des Betroffenen, die bereits mit Zustellung des Bestellungsbeschlusses eintritt.« Einordnung: im Modell berücksichtigt: sofortige Wirksamkeit in `rechtsbeistandSofortWirksam` und `einstweiligSofortWirksam`.
* § 119, OGH **RS0124569** (`ECLI:AT:OGH0002:2008:RS0124569`, 2Ob173/08t; 1Ob3/09m; 2024-12-11): »Die Bestellung eines Verfahrenssachwalters wird (weiterhin) bereits mit der Zustellung des Bestellungsbeschlusses wirksam.« Einordnung: ebenso: mit Zustellung des Bestellungsbeschlusses wirksam.
* § 119, OGH **RS0128198** (`ECLI:AT:OGH0002:2012:RS0128198`, 1Ob97/12i; 6Ob221/14i; 2015-05-21): »Nach § 119 Satz 3 AußStrG endet die Vertretungsbefugnis des Verfahrenssachwalters nicht bereits mit dem Zeitpunkt, in dem dem Gericht die Bevollmächtigung eines von der betroffenen Person selbst gewählten Vertreters angezeigt wird. Der Beschluss des Gerichts, mit dem der Verfahrenssachwalter enthoben wird, wirkt konstitutiv.« Einordnung: im Modell berücksichtigt in `rechtsbeistandEntheben`: die Enthebung wirkt erst mit dem Beschluss (konstitutiv).
* § 119, OGH **RS0133906** (`ECLI:AT:OGH0002:2022:RS0133906`, 5Ob224/21h; 2022-01-27): »Wird – als Ausnahme – bereits vor Durchführung einer Erstanhörung ein einstweiliger Erwachsenenvertreter bestellt, weil entweder die Voraussetzungen des § 120 Abs 2 AußStrG vorliegen oder die betroffene Person durch ihr Verhalten eine Erstanhörung verhindert bzw unbekannten Aufenthalts ist, bedarf es zur Wahrnehmung der Interessen des Betroffenen eines Rechtsbeistands nach § 119 AußStrG, der ihn vertritt und in seinem Namen Verfahrenshandlungen vornehmen (Rechtsmittel ergreifen) kann.« Einordnung: im Modell berücksichtigt in `rechtsbeistand119`: wird ausnahmsweise vor der Erstanhörung ein einstweiliger Vertreter bestellt (§ 120 Abs 2, verhinderte Erstanhörung oder unbekannter Aufenthalt), bedarf es eines Rechtsbeistands.
* § 119, OGH **RS0134418** (`ECLI:AT:OGH0002:2023:RS0134418`, 4Ob238/22m; 2023-04-25): »Der Rechtsbeistand ist hinsichtlich seiner eigenen Bestellung rechtsmittellegitimiert.« Einordnung: gelesen: der Rechtsbeistand kann seine Bestellung anfechten; im Modell nicht nachgebaut (§ 45).
* § 120, OGH **RS0117006** (`ECLI:AT:OGH0002:2002:RS0117006`, 1Ob208/02y; 4Ob83/04s (4Ob84/04p); 2025-04-25): »Die Frage, ob es das Wohl des Betroffenen im Sinne des §238 Abs2 AußStrG erfordert, ihm zur Besorgung (sonstiger) dringender Angelegenheiten für die Dauer des Verfahrens einen einstweiligen Sachwalter zu bestellen, kann regelmäßig nur anhand der jeweiligen Umstände des konkreten Einzelfalls beurteilt werden.« Einordnung: gelesen: ob das Wohl den einstweiligen Vertreter erfordert, ist Einzelfallfrage (Wertung).
* § 120, OGH **RS0117005** (`ECLI:AT:OGH0002:2002:RS0117005`, 1Ob208/02y; 8Ob81/12p; 2023-06-27): »Liegen ausreichende Anhaltspunkte dafür vor, dass der Betroffene nicht in ausreichendem Maße in der Lage ist, seine dringenden Angelegenheiten selbst zu besorgen, hat das Gericht für die Dauer des Verfahrens einen einstweiligen Sachwalter zu bestellen.« Einordnung: gelesen (zum einstweiligen Sachwalter): bei ausreichenden Anhaltspunkten, dass die betroffene Person ihre dringenden Angelegenheiten nicht ausreichend selbst besorgen kann, ist er zu bestellen.
* § 120, OGH **RS0124559** (`ECLI:AT:OGH0002:2009:RS0124559`, 1Ob256/08s; 8Ob117/20v; 2024-12-11): »Der gemäß § 120 AußStrG bestellte einstweilige Sachwalter hat keine Rechtsmittelbefugnis im Bestellungsverfahren im Interesse des Betroffenen. Er kann seine Bestellung nur anfechten, sofern in seine eigene Rechtssphäre eingegriffen wird.« Einordnung: gelesen: der einstweilige Vertreter hat keine Rechtsmittelbefugnis im Bestellungsverfahren im Interesse der betroffenen Person.
* § 120, OGH **RS0113804** (`ECLI:AT:OGH0002:2000:RS0113804`, 7Ob153/00a; 2Ob266/01h; 2024-04-08): »Auch wenn § 238 Abs 2 AußStrG anders als Abs 1 leg cit keine Bestimmung über das Erlöschen der Vertretungsmacht des einstweiligen Sachwalters enthält, muss angenommen werden, dass dessen Funktion mit Rechtskraft des Sachwalterbestellungsbeschlusses gemäß § 244 AußStrG jedenfalls endet und ein dies klarlegender Beschluss nur deklarativ sein kann.« Einordnung: im Modell berücksichtigt in `einstweiligBesteht` (Ende spätestens mit Rechtskraft).
* § 120, OGH **RS0132300** (`ECLI:AT:OGH0002:2018:RS0132300`, 3Ob166/17h; 2018-02-21): »Allein durch die Bestellung des einstweiligen Sachwalters kommt es nicht zur konstitutiven Beschränkung der Geschäftsfähigkeit. Eine solche muss vielmehr vom Gericht ausdrücklich angeordnet werden (so bereits 10 ObS 25/16y).« Einordnung: gelesen: die einstweilige Bestellung beschränkt die Geschäftsfähigkeit nicht konstitutiv; siehe `ABGB.Erwachsenenschutz`.
* § 120, OGH **RS0133034** (`ECLI:AT:OGH0002:2020:RS0133034`, 2Ob203/19w; 2020-01-30): »Die im Rahmen eines Erweiterungsverfahrens in einem Beschluss über die Bestellung zum einstweiligen Erwachsenenvertreter angeordneten Genehmigungsvorbehalte wirken nicht über die rechtskräftige Beendigung des Erweiterungsverfahrens hinaus.« Einordnung: gelesen: Genehmigungsvorbehalte aus einem Erweiterungsverfahren enden mit dessen rechtskräftiger Beendigung.
* § 117: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0008521, RS0008520, RS0008527, RS0112539, RS0047944, RS0120329, RS0122918, RS0124292, RS0125192, RS0005929, RS0007914, RS0007916, RS0007917, RS0005983, RS0005996, RS0007903.
* § 118: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0007919, RS0007921, RS0086088, RS0007923, RS0007922.
* § 119: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0008542, RS0126667, RS0008539, RS0132628, RS0135444, RS0133667, RS0110987, RS0135274, RS0130969, RS0130159, RS0006540, RS0012240, RS0124571.
* § 120: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0007926, RS0008539, RS0135444, RS0133667, RS0110987, RS0133168, RS0008550, RS0048288, RS0135274, RS0007905, RS0133906, RS0007770, RS0081672, RS0129717, RS0006540, RS0124292, RS0125190, RS0007240, RS0007014, RS0006416, RS0099366, RS0007924, RS0007365, RS0007903, RS0007931, RS0007930.

## Spannungen

### § 120 Abs 2: Ob die strengen Voraussetzungen auch gelten, wenn die Erstanhörung an der Person selbst scheitert, ist offen
**Art:** Gerichte

**Wortlaut:** § 120 Abs 2 „Ein einstweiliger Erwachsenenvertreter kann erst nach Abklärung durch den Erwachsenenschutzverein und Durchführung der Erstanhörung bestellt werden, es sei denn, dass sonst ein erheblicher und unwiederbringlicher Nachteil für die betroffene Person zu befürchten ist.“ (`NOR40204941`)

**Rechtsprechung:** OGH 5 Ob 224/21h, Rz 3.4.4 (27. 1. 2022): Die Abklärung war erfolgt, die Erstanhörung wurde vergeblich versucht, der Aufenthalt war unbekannt. Ob dafür die strengen Kriterien gelten, »scheint fraglich«; offen gelassen, weil die Voraussetzungen ohnehin vorlagen. RS0133906 (dieselbe Entscheidung) betrifft den Rechtsbeistand nach § 119 bei einer Bestellung vor der Erstanhörung.

**Modell:** `einstweiligVorAbklaerung` gibt ‚offen‘, wenn abgeklärt ist und die Person die Erstanhörung verhindert, ohne dass der Nachteil feststeht. Ohne Abklärung bleibt es beim Wortlaut.

**Wortlautfragen.**
* § 117 Abs 2: Wie der Tag ‚drei Monate vor Erreichen der Volljährigkeit‘ bei Geburtstagen am Monatsende zu rechnen ist, sagt das Gesetz nicht (Annahme unten).

## Befunde

* **Das Verfahren kann frühestens drei Monate vor dem 18. Geburtstag eingeleitet werden, wirksam wird die Bestellung nicht vor der Volljährigkeit (`ausstr_einleitung_minderjaehrige`).**
* **Die Abklärung durch den Verein ist bei konkreten und begründeten Anhaltspunkten zwingend (`ausstr_clearing117a`).**
* **Eine zwangsweise Vorführung zur Erstanhörung ist unzulässig (`ausstr_erstanhoerung`).**
* **Ein einstweiliger Erwachsenenvertreter setzt Abklärung und Erstanhörung voraus, außer bei drohendem erheblichem und unwiederbringlichem Nachteil (`ausstr_einstweilig`).**

## Annahmen

* Die Volljährigkeit tritt mit Beginn des 18. Geburtstags ein (`Grundlagen.Datum.geburtstag`, § 902 Abs 2 ABGB); ‚drei Monate vor‘ dem Geburtstag ist derselbe Monatstag drei Monate früher, bei fehlendem Tag der letzte des Monats.
* ‚Wohl‘, ‚dringend‘, ‚erheblich‘, ‚unwiederbringlich‘, ‚unmöglich‘, ‚untunlich‘, ‚abträglich‘, ‚unverhältnismäßig‘ und die Krisenlage sind Wertungen.

## Nicht modelliert

* § 1 und § 4a ErwSchVG (Verein und Abklärung), die Art der Verständigung nach § 117a Abs 2 (‚unverzüglich‘ ist in `verstaendigungVonBefassung` nur als Pflicht erfasst), § 4b ErwSchVG.
* § 120 Abs 3 Satz 2: Die Regeln der gerichtlichen Erwachsenenvertretung im Übrigen (ABGB und die folgenden Bestimmungen) sind nicht wiederholt; § 123 und § 126 siehe `ErwachsenenvertreterBeschluss`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 117 bis 120 AußStrG, OGH RS0006610, RS0133906, RS0133168, 5Ob224/21h (Einleitung, Erstanhörung, Rechtsbeistand, einstweiliger Erwachsenenvertreter) | `ausstr_einleitung_minderjaehrige`, `ausstr_clearing117a`, `ausstr_einstweilig`

namespace AustrianLawLean.AussStrG.ErwachsenenvertreterVerfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AussStrG.Geltung (nurAb nurGeltend fassungAb116a)

/-- Wer den Anlass gibt. -/
inductive Anlass117 where
  /-- Die Person selbst beantragt die Bestellung. -/
  | antragDerPerson
  /-- Ein Dritter beantragt oder teilt mit (nur Anregung). -/
  | mitteilungDritter
  /-- Das Gericht selbst von Amts wegen. -/
  | vonAmtsWegen
  deriving DecidableEq, Repr

/-- **§ 117 Abs 1:** Ist das Verfahren einzuleiten? Auf Antrag der Person selbst immer; sonst (amtswegig oder auf Mitteilung), wenn begründete Anhaltspunkte bestehen (RS0013479). Dritte haben kein Antragsrecht
    (RS0006610, RS0122919). Fehlen sie, fehlt die Voraussetzung dieses Eingriffs: ausgeschlossen.
    * @key 20003047/p117/abs1 -/
def einleitung117 (tag : Datum) (a : Anlass117) (begruendeteAnhaltspunkte : Wertung) : Option Ausgang :=
  nurGeltend 117 1 tag
    (match a with
     | .antragDerPerson => .besteht
     | _ => match begruendeteAnhaltspunkte with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

/-- Der früheste Tag der Einleitung bei Minderjährigen: drei Monate vor dem 18. Geburtstag (`geb` Geburtstag). Siehe Annahmen. -/
def fruehesteEinleitung (geb : Datum) : Datum :=
  let g := Datum.geburtstag geb 18
  if g.monat ≤ 3 then ⟨g.jahr - 1, g.monat + 9, min g.tag (Datum.tageImMonat (g.jahr - 1) (g.monat + 9))⟩
  else ⟨g.jahr, g.monat - 3, min g.tag (Datum.tageImMonat g.jahr (g.monat - 3))⟩

/-- **§ 117 Abs 2:** Darf das Verfahren an diesem Tag eingeleitet werden, soweit es um das Alter geht? Vor den drei Monaten vor der Volljährigkeit nicht; danach ist diese Schranke erfüllt, ohne dass daraus schon folgt, dass einzuleiten ist.
    * @key 20003047/p117/abs2 -/
def einleitungWegenAlters (tag geb : Datum) : Option Ausgang :=
  nurGeltend 117 2 tag (if tag.lt (fruehesteEinleitung geb) then .ausgeschlossen else .nichtGeregelt)

/-- **§ 117 Abs 2:** Ist die Bestellung an diesem Tag wirksam? Nur mit Rechtskraft (`AussStrG.ErwachsenenvertreterBeschluss`, § 125) und nicht vor Eintritt der Volljährigkeit.
    * @key 20003047/p117/abs2 -/
def bestellungWirksam117 (tag rechtskraft geb : Datum) : Option Bool :=
  nurGeltend 117 2 tag (!tag.lt rechtskraft && !tag.lt (Datum.geburtstag geb 18))

/-- **§ 117a Abs 1 Satz 1:** Hat das Gericht zunächst den Erwachsenenschutzverein mit der Abklärung zu beauftragen? Ja bei konkreten und begründeten Anhaltspunkten.
    * @key 20003047/p117a/abs1/satz1 -/
def clearingPflicht (tag : Datum) (konkreteUndBegruendeteAnhaltspunkte : Wertung) : Option Ausgang :=
  nurAb fassungAb116a tag (match konkreteUndBegruendeteAnhaltspunkte with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- Die Beilagen des Auftrags an den Verein. -/
structure Beilagen117a where
  grundbuchauszug : Bool
  firmenbuchauszug : Bool
  uebersichtAnhaengigeVerfahren : Bool
  sozialversicherungsstatus : Bool
  /-- Weitere Unterlagen sind erforderlich. -/
  weitereErforderlich : Wertung
  weitereBeigelegt : Bool

/-- **§ 117a Abs 1 Satz 2:** Sind die vom Gericht beizuschaffenden Unterlagen dem Auftrag beigelegt?
    * @key 20003047/p117a/abs1/satz2 -/
def beilagenVollstaendig117a (tag : Datum) (b : Beilagen117a) : Option Wertung :=
  nurAb fassungAb116a tag
    (Wertung.und (Wertung.ofBool (b.grundbuchauszug && b.firmenbuchauszug && b.uebersichtAnhaengigeVerfahren && b.sozialversicherungsstatus))
      (Wertung.oder (Wertung.nicht b.weitereErforderlich) (Wertung.ofBool b.weitereBeigelegt)))

/-- **§ 117a Abs 2:** Ist die betroffene Person zu verständigen? Ja, wenn der Verein befasst wird.
    * @key 20003047/p117a/abs2 -/
def verstaendigungVonBefassung (tag : Datum) (vereinBefasst : Bool) : Option Ausgang :=
  nurAb fassungAb116a tag (if vereinBefasst then .besteht else .nichtGeregelt)

/-- Die Punkte der Erstanhörung (§ 118 Abs 1). -/
structure Erstanhoerung where
  persoenlicherEindruck : Bool
  unterrichtetUeberGrundUndZweck : Bool
  unterrichtetUeberRechtsbeistandUndWahl : Bool
  gelegenheitZurStellungnahme : Bool

/-- **§ 118 Abs 1:** Ist die Erstanhörung vollständig (Eindruck, Unterrichtung, Gelegenheit zur Stellungnahme)? Nur zu prüfen, wenn das Gericht das Verfahren fortsetzt.
    * @key 20003047/p118/abs1/satz1
    * @key 20003047/p118/abs1/satz2 -/
def erstanhoerungVollstaendig (tag : Datum) (e : Erstanhoerung) : Option Bool :=
  nurGeltend 118 1 tag (e.persoenlicherEindruck && e.unterrichtetUeberGrundUndZweck && e.unterrichtetUeberRechtsbeistandUndWahl && e.gelegenheitZurStellungnahme)

/-- **RS0131332:** Muss der nach einem Zuständigkeitswechsel (§ 111 JN) zuständige Richter die Erstanhörung selbst vornehmen? Ja, wenn der Wechsel zwischen Erstanhörung und Fortsetzungsentscheidung liegt. -/
def erstanhoerungNachZustaendigkeitswechsel (tag : Datum) (wechselVorFortsetzungsentscheidung : Bool) : Option Ausgang :=
  nurGeltend 118 1 tag (if wechselVorFortsetzungsentscheidung then .besteht else .nichtGeregelt)

/-- Die Art, die Person anzuhören. -/
inductive Massnahme118 where
  | gerichtsAufsuchenDerPerson
  | zwangsweiseVorfuehrung
  deriving DecidableEq, Repr

/-- **§ 118 Abs 2:** Ist die Maßnahme zulässig? Das Aufsuchen ist geboten, wenn das Erscheinen unmöglich, untunlich oder dem Wohl abträglich ist. Die zwangsweise Vorführung ist unzulässig.
    * @key 20003047/p118/abs2/satz1
    * @key 20003047/p118/abs2/satz2 -/
def massnahme118 (tag : Datum) (m : Massnahme118) (unmoeglich untunlich abtraeglich : Wertung) : Option Ausgang :=
  nurGeltend 118 2 tag
    (match m with
     | .zwangsweiseVorfuehrung => .ausgeschlossen
     | .gerichtsAufsuchenDerPerson =>
       match Wertung.oder unmoeglich (Wertung.oder untunlich abtraeglich) with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- **§ 118 Abs 3:** Darf die Erstanhörung im Weg der Rechtshilfe erfolgen? Ja (ein ‚kann‘), wenn unverhältnismäßige Schwierigkeiten oder Kosten aus dem Aufenthalt den Eindruck verhindern.
    * @key 20003047/p118/abs3 -/
def rechtshilfe118 (tag : Datum) (unverhaeltnismaessigWegenAufenthalt : Wertung) : Option Ausgang :=
  nurGeltend 118 3 tag (match unverhaeltnismaessigWegenAufenthalt with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- **§ 118 Abs 4:** Darf die Erstanhörung mit Bild- und Tonübertragung erfolgen? Wenn eine allgemein vorherrschende Krisensituation die Gesundheit einer beteiligten Person bei persönlicher Teilnahme ernstlich gefährdet und die
    Gefährdung nicht anders abgewendet werden kann (alle drei); sonst sagt Abs 4 nichts.
    * @key 20003047/p118/abs4 -/
def videoErstanhoerung (tag : Datum) (krisensituation gesundheitErnstlichGefaehrdet nichtAndersAbwendbar : Wertung) : Option Ausgang :=
  nurGeltend 118 4 tag
    (match Wertung.und krisensituation (Wertung.und gesundheitErnstlichGefaehrdet nichtAndersAbwendbar) with
     | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- Die Lage zur Vertretung im Verfahren. -/
inductive Rechtsbeistand where
  /-- Das Gericht bestellt einen Vertreter für das Verfahren (mit sofortiger Wirksamkeit). -/
  | bestellen
  /-- Der geeignete gesetzliche oder selbstgewählte Vertreter ist Rechtsbeistand. -/
  | vorhandenerVertreter
  | offen
  /-- Das Verfahren wird nicht fortgesetzt; dazu sagt § 119 nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 119 Satz 1 und 2 (mit RS0133906):** Wer ist Rechtsbeistand, wenn das Verfahren fortgesetzt wird oder schon vor der Erstanhörung ein einstweiliger Vertreter bestellt wurde?
    * @key 20003047/p119/t1/satz1
    * @key 20003047/p119/t1/satz2 -/
def rechtsbeistand119 (tag : Datum) (fortgesetzt einstweiligVorErstanhoerungBestellt : Bool) (geeigneterVertreterVorhanden : Wertung) : Option Rechtsbeistand :=
  nurGeltend 119 1 tag
    (if !(fortgesetzt || einstweiligVorErstanhoerungBestellt) then .nichtGeregelt
     else match geeigneterVertreterVorhanden with | .ja => .vorhandenerVertreter | .nein => .bestellen | .offen => .offen)

/-- **§ 119 Satz 2 (mit RS0133168, RS0124569):** Ist die Bestellung des Rechtsbeistands sofort wirksam? Ja, die Bestimmung sagt es. -/
def rechtsbeistandSofortWirksam (tag : Datum) : Option Ausgang := nurGeltend 119 1 tag .besteht

/-- **§ 119 Satz 3:** Ist der bestellte Verfahrensvertreter zu entheben? Sobald die Person einen anderen geeigneten Vertreter gewählt und dem Gericht bekannt gegeben hat. RS0128198: Die Enthebung wirkt erst mit dem Beschluss.
    * @key 20003047/p119/t1/satz3 -/
def rechtsbeistandEntheben (tag : Datum) (anderenGewaehlt gerichtBekanntgegeben : Bool) (geeignet : Wertung) : Option Ausgang :=
  nurGeltend 119 1 tag
    (if !(anderenGewaehlt && gerichtBekanntgegeben) then .nichtGeregelt
     else match geeignet with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- **§ 120 Abs 1:** Ist ein einstweiliger Erwachsenenvertreter zu bestellen? Erfordert es das Wohl und geht es um dringende Angelegenheiten.
    * @key 20003047/p120/abs1 -/
def einstweiligBestellen (tag : Datum) (wohlErfordert dringendeAngelegenheit : Wertung) : Option Ausgang :=
  nurGeltend 120 1 tag (match Wertung.und wohlErfordert dringendeAngelegenheit with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

/-- **§ 120 Abs 1:** Wirkt die Bestellung sofort? Ja („mit sofortiger Wirksamkeit“, RS0133168). -/
def einstweiligSofortWirksam (tag : Datum) : Option Ausgang := nurGeltend 120 1 tag .besteht

/-- **§ 120 Abs 1 (längstens für die Dauer des Verfahrens; RS0113804):** Kann die einstweilige Vertretung noch bestehen? Nach dem rechtskräftigen Ende des Verfahrens nicht.
    * @key 20003047/p120/abs1 -/
def einstweiligBesteht (tag : Datum) (verfahrenRechtskraeftigBeendet : Bool) : Option Ausgang :=
  nurGeltend 120 1 tag (if verfahrenRechtskraeftigBeendet then .ausgeschlossen else .nichtGeregelt)

/-- **§ 120 Abs 2 Satz 1:** Darf jetzt ein einstweiliger Vertreter bestellt werden? Nach Abklärung und Erstanhörung; davor nur, wenn sonst ein erheblicher und unwiederbringlicher Nachteil zu befürchten ist. Verhindert die Person die
    Erstanhörung und ist abgeklärt, ist das Ergebnis ohne diesen Nachteil offen (5 Ob 224/21h Rz 3.4.4).
    * @key 20003047/p120/abs2/satz1 -/
def einstweiligVorAbklaerung (tag : Datum) (abgeklaert erstanhoert personVerhindertErstanhoerung : Bool) (erheblicherNachteil unwiederbringlicherNachteil : Wertung) : Option Ausgang :=
  nurGeltend 120 2 tag
    (if abgeklaert && erstanhoert then .besteht
     else match Wertung.und erheblicherNachteil unwiederbringlicherNachteil with
       | .ja => .besteht
       | .offen => .offen
       | .nein => if personVerhindertErstanhoerung && abgeklaert then .offen else .ausgeschlossen)

/-- **§ 120 Abs 2 Satz 2:** Sind Abklärung und Erstanhörung nachzuholen? Ja, wenn ohne sie bestellt wurde.
    * @key 20003047/p120/abs2/satz2 -/
def nachholenPflicht (tag : Datum) (ohneAbklaerungOderErstanhoerungBestellt : Bool) : Option Ausgang :=
  nurGeltend 120 2 tag (if ohneAbklaerungOderErstanhoerungBestellt then .besteht else .nichtGeregelt)

/-- **§ 120 Abs 3 Satz 1:** Kann ein einstweiliger Vertreter für denselben Wirkungsbereich wie ein schon eingesetzter bestellt werden? Ja.
    * @key 20003047/p120/abs3/satz1 -/
def einstweiligNebenBestehendemVertreter (tag : Datum) (gleicherWirkungsbereich : Bool) : Option Ausgang :=
  nurAb fassungAb116a tag (if gleicherWirkungsbereich then .besteht else .nichtGeregelt)

/-- **§ 120 Abs 3 Satz 2:** Gelten die Regelungen über die gerichtliche Erwachsenenvertretung auch für die einstweilige? Ja, im Übrigen.
    * @key 20003047/p120/abs3/satz2 -/
def einstweiligRegelnGerichtlich (tag : Datum) : Option Ausgang := nurAb fassungAb116a tag .besteht

/-- **§ 120 Abs 3 Satz 3:** Ist die einstweilige Erwachsenenvertretung im Zentralen Vertretungsverzeichnis einzutragen? Ja.
    * @key 20003047/p120/abs3/satz3 -/
def einstweiligEinzutragen (tag : Datum) : Option Ausgang := nurAb fassungAb116a tag .besteht

theorem ausstr_einleitung117 :
    einleitung117 ⟨2026, 3, 1⟩ .antragDerPerson .nein = some .besteht ∧ einleitung117 ⟨2026, 3, 1⟩ .vonAmtsWegen .ja = some .besteht ∧
    einleitung117 ⟨2026, 3, 1⟩ .vonAmtsWegen .nein = some .ausgeschlossen ∧ einleitung117 ⟨2026, 3, 1⟩ .mitteilungDritter .ja = some .besteht ∧
    einleitung117 ⟨2026, 3, 1⟩ .mitteilungDritter .nein = some .ausgeschlossen ∧ einleitung117 ⟨2026, 3, 1⟩ .mitteilungDritter .offen = some .offen ∧
    einleitung117 ⟨2018, 6, 30⟩ .antragDerPerson .ja = none := by decide

/-- Geboren am 15. Juni 2008: die Volljährigkeit beginnt am 15. Juni 2026, die Einleitung frühestens am 15. März 2026. -/
theorem ausstr_einleitung_minderjaehrige :
    fruehesteEinleitung ⟨2008, 6, 15⟩ = ⟨2026, 3, 15⟩ ∧ fruehesteEinleitung ⟨2008, 2, 29⟩ = ⟨2025, 11, 28⟩ ∧
    fruehesteEinleitung ⟨2008, 3, 31⟩ = ⟨2025, 12, 31⟩ ∧ fruehesteEinleitung ⟨2008, 5, 31⟩ = ⟨2026, 2, 28⟩ ∧ fruehesteEinleitung ⟨2008, 4, 15⟩ = ⟨2026, 1, 15⟩ ∧
    einleitungWegenAlters ⟨2026, 3, 14⟩ ⟨2008, 6, 15⟩ = some .ausgeschlossen ∧ einleitungWegenAlters ⟨2026, 3, 15⟩ ⟨2008, 6, 15⟩ = some .nichtGeregelt ∧
    bestellungWirksam117 ⟨2026, 6, 14⟩ ⟨2026, 5, 1⟩ ⟨2008, 6, 15⟩ = some false ∧ bestellungWirksam117 ⟨2026, 6, 15⟩ ⟨2026, 5, 1⟩ ⟨2008, 6, 15⟩ = some true ∧
    bestellungWirksam117 ⟨2026, 6, 30⟩ ⟨2026, 7, 1⟩ ⟨2008, 6, 15⟩ = some false ∧ bestellungWirksam117 ⟨2026, 7, 1⟩ ⟨2026, 7, 1⟩ ⟨2008, 6, 15⟩ = some true ∧ bestellungWirksam117 ⟨2018, 6, 30⟩ ⟨2018, 5, 1⟩ ⟨2000, 1, 1⟩ = none := by decide

theorem ausstr_clearing117a :
    clearingPflicht ⟨2026, 3, 1⟩ .ja = some .besteht ∧ clearingPflicht ⟨2026, 3, 1⟩ .nein = some .nichtGeregelt ∧ clearingPflicht ⟨2026, 3, 1⟩ .offen = some .offen ∧
    beilagenVollstaendig117a ⟨2026, 3, 1⟩ ⟨true, true, true, true, .nein, false⟩ = some .ja ∧ beilagenVollstaendig117a ⟨2026, 3, 1⟩ ⟨true, true, true, false, .nein, false⟩ = some .nein ∧
    beilagenVollstaendig117a ⟨2026, 3, 1⟩ ⟨true, true, true, true, .ja, false⟩ = some .nein ∧ beilagenVollstaendig117a ⟨2026, 3, 1⟩ ⟨true, true, true, true, .ja, true⟩ = some .ja ∧
    beilagenVollstaendig117a ⟨2026, 3, 1⟩ ⟨true, true, true, true, .offen, false⟩ = some .offen ∧
    beilagenVollstaendig117a ⟨2026, 3, 1⟩ ⟨false, true, true, true, .nein, false⟩ = some .nein ∧ beilagenVollstaendig117a ⟨2026, 3, 1⟩ ⟨true, false, true, true, .nein, false⟩ = some .nein ∧
    beilagenVollstaendig117a ⟨2026, 3, 1⟩ ⟨true, true, false, true, .nein, false⟩ = some .nein ∧
    beilagenVollstaendig117a ⟨2018, 6, 30⟩ ⟨true, true, true, true, .nein, false⟩ = none ∧
    verstaendigungVonBefassung ⟨2026, 3, 1⟩ true = some .besteht ∧ verstaendigungVonBefassung ⟨2026, 3, 1⟩ false = some .nichtGeregelt := by decide

theorem ausstr_erstanhoerung :
    erstanhoerungVollstaendig ⟨2026, 3, 1⟩ ⟨true, true, true, true⟩ = some true ∧ erstanhoerungVollstaendig ⟨2026, 3, 1⟩ ⟨false, true, true, true⟩ = some false ∧
    erstanhoerungVollstaendig ⟨2026, 3, 1⟩ ⟨true, false, true, true⟩ = some false ∧ erstanhoerungVollstaendig ⟨2026, 3, 1⟩ ⟨true, true, false, true⟩ = some false ∧
    erstanhoerungVollstaendig ⟨2026, 3, 1⟩ ⟨true, true, true, false⟩ = some false ∧
    erstanhoerungNachZustaendigkeitswechsel ⟨2026, 3, 1⟩ true = some .besteht ∧ erstanhoerungNachZustaendigkeitswechsel ⟨2026, 3, 1⟩ false = some .nichtGeregelt ∧
    massnahme118 ⟨2026, 3, 1⟩ .zwangsweiseVorfuehrung .ja .ja .ja = some .ausgeschlossen ∧
    massnahme118 ⟨2026, 3, 1⟩ .gerichtsAufsuchenDerPerson .nein .nein .ja = some .besteht ∧
    massnahme118 ⟨2026, 3, 1⟩ .gerichtsAufsuchenDerPerson .ja .nein .nein = some .besteht ∧
    massnahme118 ⟨2026, 3, 1⟩ .gerichtsAufsuchenDerPerson .nein .ja .nein = some .besteht ∧
    massnahme118 ⟨2026, 3, 1⟩ .gerichtsAufsuchenDerPerson .nein .nein .nein = some .nichtGeregelt ∧
    rechtshilfe118 ⟨2026, 3, 1⟩ .ja = some .besteht ∧ rechtshilfe118 ⟨2026, 3, 1⟩ .nein = some .nichtGeregelt ∧
    videoErstanhoerung ⟨2026, 3, 1⟩ .ja .ja .ja = some .besteht ∧ videoErstanhoerung ⟨2026, 3, 1⟩ .ja .ja .nein = some .nichtGeregelt ∧
    videoErstanhoerung ⟨2026, 3, 1⟩ .ja .nein .ja = some .nichtGeregelt ∧ videoErstanhoerung ⟨2026, 3, 1⟩ .nein .ja .ja = some .nichtGeregelt ∧
    videoErstanhoerung ⟨2026, 3, 1⟩ .offen .ja .ja = some .offen ∧ videoErstanhoerung ⟨2023, 7, 13⟩ .ja .ja .ja = none := by decide

theorem ausstr_rechtsbeistand119 :
    rechtsbeistand119 ⟨2026, 3, 1⟩ true false .nein = some .bestellen ∧ rechtsbeistand119 ⟨2026, 3, 1⟩ true false .ja = some .vorhandenerVertreter ∧
    rechtsbeistand119 ⟨2026, 3, 1⟩ true false .offen = some .offen ∧ rechtsbeistand119 ⟨2026, 3, 1⟩ false false .nein = some .nichtGeregelt ∧
    rechtsbeistand119 ⟨2026, 3, 1⟩ false true .nein = some .bestellen ∧ rechtsbeistand119 ⟨2026, 3, 1⟩ false true .ja = some .vorhandenerVertreter ∧
    rechtsbeistandSofortWirksam ⟨2026, 3, 1⟩ = some .besteht ∧
    rechtsbeistandEntheben ⟨2026, 3, 1⟩ true true .ja = some .besteht ∧ rechtsbeistandEntheben ⟨2026, 3, 1⟩ true false .ja = some .nichtGeregelt ∧
    rechtsbeistandEntheben ⟨2026, 3, 1⟩ false true .ja = some .nichtGeregelt ∧ rechtsbeistandEntheben ⟨2026, 3, 1⟩ true true .nein = some .nichtGeregelt ∧
    rechtsbeistandEntheben ⟨2026, 3, 1⟩ true true .offen = some .offen := by decide

theorem ausstr_einstweilig :
    einstweiligBestellen ⟨2026, 3, 1⟩ .ja .ja = some .besteht ∧ einstweiligBestellen ⟨2026, 3, 1⟩ .ja .nein = some .ausgeschlossen ∧
    einstweiligBestellen ⟨2026, 3, 1⟩ .nein .ja = some .ausgeschlossen ∧ einstweiligBestellen ⟨2026, 3, 1⟩ .offen .ja = some .offen ∧
    einstweiligSofortWirksam ⟨2026, 3, 1⟩ = some .besteht ∧
    einstweiligBesteht ⟨2026, 3, 1⟩ true = some .ausgeschlossen ∧ einstweiligBesteht ⟨2026, 3, 1⟩ false = some .nichtGeregelt ∧
    einstweiligVorAbklaerung ⟨2026, 3, 1⟩ true true false .nein .nein = some .besteht ∧
    einstweiligVorAbklaerung ⟨2026, 3, 1⟩ true false false .nein .ja = some .ausgeschlossen ∧
    einstweiligVorAbklaerung ⟨2026, 3, 1⟩ false true false .ja .nein = some .ausgeschlossen ∧
    einstweiligVorAbklaerung ⟨2026, 3, 1⟩ false false false .ja .ja = some .besteht ∧
    einstweiligVorAbklaerung ⟨2026, 3, 1⟩ false false false .offen .ja = some .offen ∧
    einstweiligVorAbklaerung ⟨2026, 3, 1⟩ true false true .nein .nein = some .offen ∧
    einstweiligVorAbklaerung ⟨2026, 3, 1⟩ false false true .nein .nein = some .ausgeschlossen ∧
    nachholenPflicht ⟨2026, 3, 1⟩ true = some .besteht ∧ nachholenPflicht ⟨2026, 3, 1⟩ false = some .nichtGeregelt ∧
    einstweiligNebenBestehendemVertreter ⟨2026, 3, 1⟩ true = some .besteht ∧ einstweiligNebenBestehendemVertreter ⟨2026, 3, 1⟩ false = some .nichtGeregelt ∧
    einstweiligEinzutragen ⟨2026, 3, 1⟩ = some .besteht ∧ einstweiligEinzutragen ⟨2018, 6, 30⟩ = none ∧ einstweiligRegelnGerichtlich ⟨2026, 3, 1⟩ = some .besteht := by decide

/-- Am Tag vor dem Beginn gibt keine Funktion ein Ergebnis (30. Juni 2018). -/
theorem ausstr_beginn117_120 :
    let d : Datum := ⟨2018, 6, 30⟩
    einleitung117 d .antragDerPerson .ja = none ∧ einleitungWegenAlters d ⟨2008, 6, 15⟩ = none ∧ clearingPflicht d .ja = none ∧
    verstaendigungVonBefassung d true = none ∧ erstanhoerungVollstaendig d ⟨true, true, true, true⟩ = none ∧ erstanhoerungNachZustaendigkeitswechsel d true = none ∧
    massnahme118 d .zwangsweiseVorfuehrung .ja .ja .ja = none ∧ rechtshilfe118 d .ja = none ∧ rechtsbeistand119 d true false .nein = none ∧
    rechtsbeistandSofortWirksam d = none ∧ rechtsbeistandEntheben d true true .ja = none ∧ einstweiligBestellen d .ja .ja = none ∧
    einstweiligSofortWirksam d = none ∧ einstweiligBesteht d true = none ∧ einstweiligVorAbklaerung d true true false .ja .ja = none ∧
    nachholenPflicht d true = none ∧ einstweiligNebenBestehendemVertreter d true = none ∧ einstweiligRegelnGerichtlich d = none ∧
    einstweiligEinzutragen d = none ∧ bestellungWirksam117 d d ⟨2000, 1, 1⟩ = none ∧
    beilagenVollstaendig117a d ⟨true, true, true, true, .nein, false⟩ = none := by decide

/-- Am ersten Geltungstag gibt jede Funktion ein Ergebnis (1. Juli 2018). -/
theorem ausstr_erstertag117_120 :
    (einleitung117 ⟨2018, 7, 1⟩ .antragDerPerson .ja).isSome = true ∧ (einleitungWegenAlters ⟨2018, 7, 1⟩ ⟨2008, 6, 15⟩).isSome = true ∧ (clearingPflicht ⟨2018, 7, 1⟩ .ja).isSome = true ∧
    (verstaendigungVonBefassung ⟨2018, 7, 1⟩ true).isSome = true ∧ (erstanhoerungVollstaendig ⟨2018, 7, 1⟩ ⟨true, true, true, true⟩).isSome = true ∧ (erstanhoerungNachZustaendigkeitswechsel ⟨2018, 7, 1⟩ true).isSome = true ∧
    (massnahme118 ⟨2018, 7, 1⟩ .zwangsweiseVorfuehrung .ja .ja .ja).isSome = true ∧ (rechtshilfe118 ⟨2018, 7, 1⟩ .ja).isSome = true ∧ (rechtsbeistand119 ⟨2018, 7, 1⟩ true false .nein).isSome = true ∧
    (rechtsbeistandSofortWirksam ⟨2018, 7, 1⟩).isSome = true ∧ (rechtsbeistandEntheben ⟨2018, 7, 1⟩ true true .ja).isSome = true ∧ (einstweiligBestellen ⟨2018, 7, 1⟩ .ja .ja).isSome = true ∧
    (einstweiligSofortWirksam ⟨2018, 7, 1⟩).isSome = true ∧ (einstweiligBesteht ⟨2018, 7, 1⟩ true).isSome = true ∧ (einstweiligVorAbklaerung ⟨2018, 7, 1⟩ true true false .ja .ja).isSome = true ∧
    (nachholenPflicht ⟨2018, 7, 1⟩ true).isSome = true ∧ (einstweiligNebenBestehendemVertreter ⟨2018, 7, 1⟩ true).isSome = true ∧ (einstweiligRegelnGerichtlich ⟨2018, 7, 1⟩).isSome = true ∧
    (einstweiligEinzutragen ⟨2018, 7, 1⟩).isSome = true ∧ (bestellungWirksam117 ⟨2018, 7, 1⟩ ⟨2018, 7, 1⟩ ⟨2000, 1, 1⟩).isSome = true ∧
    (beilagenVollstaendig117a ⟨2018, 7, 1⟩ ⟨true, true, true, true, .nein, false⟩).isSome = true := by decide

end AustrianLawLean.AussStrG.ErwachsenenvertreterVerfahren

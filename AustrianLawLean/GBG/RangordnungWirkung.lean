import AustrianLawLean.GBG.RangordnungGesuch
import AustrianLawLean.GBG.Rangordnung
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Wirkung der Rangordnung: Jahresfrist, Eintragung im Rang, Insolvenz, Zwischeneintragungen (GBG §§ 55, 56, 57)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 55 (`NOR12025570`), § 56 (`NOR40138276`), § 57 (`NOR40138277`). Frühere Fassungen als Normgeschichte: § 56 (`NOR12025571` bis 30. Juni 2010, `NOR40118685` bis 31. Juli 2010, `NOR40119882`), § 57 (`NOR12025572`).

Zitate:
* **§ 55 GBG:**
  * § 55 Satz 1: „Die Anmerkung der Rangordnung verliert ihre Wirksamkeit mit Ablauf eines Jahres nach ihrer Bewilligung.“
  * § 55 Satz 2: „Dies ist in dem Beschluß unter Angabe des Kalendertages, an dem die Frist endet, auszusprechen.“
* **§ 56 GBG:**
  * § 56 Abs 1 Satz 1: „Das Gesuch um Eintragung des Rechtes oder der Löschung, für die die Rangordnung angemerkt worden ist, ist unter Vorlage der Ausfertigung des die Anmerkung bewilligenden Beschlusses innerhalb der im § 55 festgesetzten Frist anzubringen.“
  * § 56 Abs 1 Satz 2: „Wird über dieses Gesuch die Einverleibung oder Vormerkung bewilligt, so kommt der Eintragung die angemerkte Rangordnung zu.“
  * § 56 Abs 2: „Die Eintragung in der angemerkten Rangordnung kann selbst dann bewilligt werden, wenn die Liegenschaft oder die Hypothekarforderung nach dem Einschreiten um die Anmerkung der Rangordnung an einen Dritten übertragen oder belastet worden wäre.“
  * § 56 Abs 3 Satz 1: „Wird über das Vermögen des Eigentümers der Liegenschaft oder des Hypothekargläubigers vor der Überreichung des Eintragungsgesuches ein Insolvenzverfahren eröffnet, so kann die Eintragung nur dann bewilligt werden, wenn die Urkunde über das Geschäft schon vor dem Tage der Eröffnung des Insolvenzverfahrens ausgefertigt war und der Tag ihrer Ausfertigung durch eine gerichtliche oder notarielle Beglaubigung dargetan ist.“
  * § 56 Abs 3 Satz 2: „Entspricht die Urkunde diesen Voraussetzungen nicht, so ist die Zulässigkeit der Eintragung nach den Vorschriften der Insolvenzordnung zu beurteilen.“
* **§ 57 GBG:**
  * § 57 Abs 1 Satz 1: „Wird die Einverleibung der Veräußerung der Liegenschaft oder der Zession oder Löschung der Forderung in der angemerkten Rangordnung bewilligt, so ist auf Ansuchen der Partei, für die die Einverleibung vorgenommen worden ist, die Löschung der Eintragungen zu verfügen, die etwa in Ansehung dieser Liegenschaft oder Forderung nach Überreichung des Anmerkungsgesuches erwirkt worden sind.“
  * § 57 Abs 1 Satz 2: „Um die Löschung dieser Eintragungen muß jedoch binnen 14 Tagen nach Rechtskraft der in der angemerkten Rangordnung bewilligten Einverleibung angesucht werden.“
  * § 57 Abs 2: „Wird das Eintragungsgesuch nicht vor dem Ende der festgesetzten Frist angebracht oder wird der Betrag, für den die Anmerkung der Rangordnung erfolgt ist, bis zum Ende dieser Frist nicht erschöpft, so wird die Anmerkung unwirksam und ist von Amts wegen zu löschen.“
  * § 57 Abs 3: „Vor Ablauf der gesetzlichen Frist kann die Löschung der Anmerkung nur dann bewilligt werden, wenn die Ausfertigung des Beschlusses über die Bewilligung der Anmerkung vorgelegt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Zeitpunktrechnung des Ranges (§ 29, § 56 Abs 1 Satz 2) steht in `GBG.Rangordnung.rang`; dieses Modul entscheidet, ob die Eintragung den angemerkten Rang
bekommt, wann die Frist endet und was zu löschen ist.

**Normgeschichte des § 56 Abs 3** (`NOR12025571`, `NOR40118685`): Verfällt der Eigentümer der Liegenschaft oder der Hypothekargläubiger vor der Überreichung des Eintragungsgesuches in Konkurs, so kann die Eintragung nur dann bewilligt werden, wenn die Urkunde über das Geschäft schon vor dem Tage der Konkurseröffnung ausgefertigt war. Ein anderes Insolvenzverfahren beschränkte danach nichts (`insolvenz56`).

**Übergangsrecht (§ 137 Abs 5 GBG):** § 56 Abs 1 und § 57 Abs 3 gelten in der Fassung BGBl. I Nr. 30/2012 ab 1. Mai 2012; in der früheren Fassung
(`NOR40119882`, `NOR12025572`) war die Eintragung bzw. Löschung außerdem auf der Ausfertigung anzumerken. Die Wirkungen auf den Rang sind gleich geblieben.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz, höchstens zehn Treffer je Paragraph; § 56 hat 34, § 57 hat 41). Zum Teil zu früheren Fassungen.

* § 55, OGH **RS0134240** (`ECLI:AT:OGH0002:2022:RS0134240`): Zu § 56 Abs 1 mit § 81 Abs 2, nur zitiert. »Die Anordnung des § 10 Abs 1a ERV 2006 (sowie des insoweit gleichlautenden § 11 Abs 3 Satz 2 ERV 2021), dass der Rangordnungsbeschluss im Papieroriginal längstens binnen einer Woche, jedenfalls aber innerhalb der Frist des § 55 GBG (einlangend bei Gericht) nachzureichen ist, entspricht den gesetzlichen Vorgaben des § 56 Abs 1 GBG iVm § 81 Abs 2 GBG.«
* § 55, OGH **RS0130086** (`ECLI:AT:OGH0002:2015:RS0130086`): Zu § 56 Abs 1: das Postfach genügt nicht. »Das Einlegen einer Eingabe (hier: des schriftlichen Rangordnungsbescheids) in ein Postfach der Behörde ist noch kein "Einlangen". Wesentlich ist das Einlangen in der Einlaufstelle.«
* § 55, OGH **RS0113247** (`ECLI:AT:OGH0002:2000:RS0113247`): Die Jahresfrist lässt sich nicht durch einstweilige Verfügung verlängern. »Durch die mit der einstweiligen Verfügung angestrebte Hinterlegung der bezeichneten Urkunden (insbesondere der einzigen Ausfertigung des Rangordnungsbeschlusses) durch den Beklagten kann die von der klagenden Partei angestrebte rangwahrende Wirkung der Anmerkung der Rangordnung für die beabsichtigte Veräußerung über die Jahresfrist des § 55 GBG hinaus nicht erzielt werden. Die begehrte einstweilige Verfügung ist daher kein geeignetes Mittel, den durch die Weigerung des Beklagten, die Urkunden auszufolgen oder zu hinterlegen, drohenden Rangverlust und den dadurch allenfalls zu erwartenden finanziellen Schaden der klagenden Partei abzuwenden. Die begehrte einstweilige Verfügung scheitert daher bereits an der notwendigen Gefahrenbescheinigung, die auch nicht durch eine Sicherheitsleistung ersetzt werden kann (§ 390 Abs 1 EO).«
* § 55, OGH **RS0060880** (`ECLI:AT:OGH0002:1974:RS0060880`): Lesart zu `loeschungVorFristablauf57`: wer löschen lassen darf. »Der Eigentümer ist berechtigt, unter Vorlage des Rangordnungsbeschlusses die vorzeitige Löschung zu verlangen. Bei Eigentümerwechsel geht das Recht, über den angemerkten Rang zu verfügen, auf den neuen bücherlichen Eigentümer über. Das Löschungsgesuch muß von jener Person ausgehen, die über den angemerkten Rang zu verfügen hat.«
* § 56, OGH **RS0060935** (`ECLI:AT:OGH0002:1937:RS0060935`): Lesart zu § 56 Abs 3 (`insolvenz56`): ein vor der Eröffnung errichteter Beglaubigungsvermerk genügt. »Dem im § 56 Abs 3 GBG aufgestellten Erfordernis der Beglaubigung des Tages der Ausfertigung der Urkunde ist dadurch entsprochen, daß die Urkunde in Ansehung der Unterschrift der Partei oder der Parteien, die die Erklärung im Sinne des § 32 b GBG abgeben, einen vor dem Tage der Konkurseröffnung errichteten Beglaubigungsvermerk im Sinne des § 79 NO oder das § 285 AußStrG enthält. Einer besonderen Beglaubigung des Tages der Ausfertigung der Urkunde bedarf es nur dann, wenn das Datum des Beglaubigungsvermerkes auf den Tag der Konkurseröffnung oder in die der Konkurseröffnung nachfolgende Zeit fällt.«
* § 56, OGH **RS0060941** (`ECLI:AT:OGH0002:1981:RS0060941`): Zu § 56 Abs 3 (nur für nachweislich vorher perfektionierte Geschäfte), nur zitiert. »Die Anmerkung der Rangordnung für die beabsichtigte Veräußerung ist nach der Konkurseröffnung wirkungslos, sofern nicht ein nachweislich schon vor der Konkurseröffnung perfektioniertes Rechtsgeschäft verbüchert werden soll. (Hier: Veräußerung der Liegenschaft durch den Masseverwalter).«
* § 56, OGH **RS0121707** (`ECLI:AT:OGH0002:2006:RS0121707`): Zu § 56 Abs 3 und § 25, nur zitiert. »Einverleibungen und Vormerkungen in den öffentlichen Büchern über unbewegliche Sachen können auch nach Konkurseröffnung (oder Eröffnung des Schuldenregulierungsverfahrens) bewilligt und vollzogen werden, wenn der Rang der Eintragung ident ist mit dem Tag, an dem die öffentliche Bekanntgabe des Inhalts des Edikts erfolgt. Erst am darauffolgenden Tag, also jenem, der der Veröffentlichung folgt, treten die Rechtswirkungen des Konkurses im Grundbuch und damit die in § 13 KO normierte Grundbuchssperre ein.«
* § 56, OGH **RS0108657** (`ECLI:AT:OGH0002:1997:RS0108657`): Zu § 56 Abs 2 (`hindertSpaetereVerfuegung56`). »1) Gemäß § 56 Abs 2 GBG kann die Eintragung (insbesondere des Eigentumsrechtes) im angemerkten Rang selbst dann bewilligt werden, wenn die Liegenschaft nach dem Einschreiten um die Anmerkung der Rangordnung an einen Dritten übertragen worden wäre. Das gilt auch dann, wenn die Urkunde, mit der der Eintragungswerber gemäß § 26 GBG seinen Eigentumsverschaffungsanspruch belegt, vom früheren Eigentümer unterfertigt wurde. 2) § 56 Abs 2 GBG durchbricht das in § 21 GBG verankerte Prinzip des bücherlichen Vormanns. 3) Bezogen auf die Regelung des § 440 ABGB, wonach im Fall der Doppelveräußerung einer Liegenschaft demjenigen das Eigentum zufällt, der früher um die Einverleibung angesucht hat, bedeutet dies, dass derjenige Eigentum erwirbt, der dem anderen im Rang seiner Eigentumseinverleibung zuvorkommt.«
* § 56, OGH **RS0005134** (`ECLI:AT:OGH0002:1950:RS0005134`): Zu § 56 Abs 2: auch ein nachträgliches Veräußerungsverbot. »Die Wirkung der Anmerkung der Rangordnung wird durch eine auf Grund einer einstweiligen Verfügung erfolgte nachträgliche Eintragung eines Veräußerungsverbotes nicht beeinträchtigt; die einstweilige Verfügung wirkt somit nicht gegen denjenigen, zu dessen Gunsten bereits eine Rangordnungsanmerkung erfolgt ist. Wirkungen auf den Liegenschaftseigentümer.«
* § 56, OGH **RS0005148** (`ECLI:AT:OGH0002:1937:RS0005148`): Ebenso. »Ein Veräußerungsverbot hindert nicht die Einverleibung eines Rechtes im Range einer dem Veräußerungsverbot vorgehenden bücherlichen Rangordnungsanmerkung.«
* § 56, OGH **RS0060885** (`ECLI:AT:OGH0002:1994:RS0060885`): Zu § 93 und § 56: spätere Änderung unerheblich, nur zitiert. »1) Im Grundbuchsverfahren ist eine Änderung der Entscheidungsgrundlagen im Zeitraum zwischen Einlagen des Gesuches bei Gericht und dessen Erledigung (hier: Abnahme und gerichtliche Verwahrung der Ausfertigung des Rangordnungsbeschlusses aufgrund einer einstweiligen Verfügung durch den Vorsteher des Erstgerichtes) unerheblich. 2) Unter "Zustimmung" des Berechtigten aus einem Veräußerungsverbot und Belastungsverbot zur Veräußerung, die eine solche trotz des haftenden Verbotes zulässig macht, ist nur die Aufgabe des Rechtes zu verstehen, nicht auch eine Zustimmung zur Veräußerung "unter Fortbestand" des zugunsten des Erklärenden eingetragenen Veräußerungsverbotes und Belastungsverbotes.«
* § 57, OGH **RS0061017** (`ECLI:AT:OGH0002:1932:RS0061017`): Lesart zu `loeschungsgesuch57InFrist`: Rechtskraft gegenüber dem Erwerber. »Die im § 57 GBG vorausgesetzte Rechtskraft muß gegenüber dem Erwerber der Liegenschaft oder Forderung, nicht aber gegenüber Pfandgläubigern eingetreten sein.«
* § 57, OGH **RS0060997** (`ECLI:AT:OGH0002:1966:RS0060997`): Lesart zu `zuLoeschen57`: nur beeinträchtigende Eintragungen. »Die Vorschrift des § 57 GBG ist einschränkend dahin auszulegen, dass nach dieser Gesetzesstelle über Antrag des Erwerbers nur jene Zwischeneintragungen zu löschen sind, welche eine Beeinträchtigung der dinglichen Rechte des Erwerbers bedeuten würden, nicht aber solche, die sich auf ein Recht beziehen, das der Anmerkung im Range vorausgeht, oder die keine neue Belastung der dinglichen Rechte des bisher Berechtigten enthalten (vgl Klang 2.Auflage II S 381, Bartsch, Das Österreichische AllgGBG S 484; EvBl 1951/242; JBl 1957,36).«
* § 57, OGH **RS0060988** (`ECLI:AT:OGH0002:1951:RS0060988`): Ebenso (Eintragungen mit vorgehendem Rang bleiben). »Nach § 57 GBG sind die zwischen der Anmerkung der Rangordnung und der Eigentumseinverleibung erfolgten Eintragungen nur dann zu löschen, wenn sie eine neue Verfügung oder Belastung enthalten, nicht aber dann, wenn sie sich auf ein Recht beziehen, das der Anmerkung im Rang vorgeht (wie zB die Anmerkung der Einleitung des Rückstellungsverfahrens hinsichtlich einer vor der Ranganmerkung eingetragenen, jedoch wieder gelöschten Hypothek).«
* § 57, OGH **RS0061019** (`ECLI:AT:OGH0002:1990:RS0061019`): Ebenso: was auch ohne Zustimmung erwirkbar gewesen wäre, bleibt. »Der Erwerber muß sich auch jene Zwischeneintragungen gefallen lassen, die ohne seine Zustimmung hätten erwirkt werden können, wenn er schon im Zeitpunkt der Anmerkung einverleibt gewesen wäre.«
* § 57, OGH **RS0112058** (`ECLI:AT:OGH0002:1999:RS0112058`): Ebenso für die Vormerkung (§ 49 Abs 2), siehe `GBG.Vormerkungsfolgen.loeschung49`. »Die dem vorgemerkten Eigentümer in § 49 Abs 2 GBG eingeräumte Möglichkeit, nach Rechtfertigung der Vormerkung die gegen den Voreigentümer erwirkten Zwischeneintragungen löschen zu lassen, dient gleich der Löschungsmöglichkeit nach § 57 Abs 1 GBG der Umsetzung des Rangprinzips. Zwischeneintragungen, die der mit dem Rang der Vormerkung oder Rangordnungsanmerkung einverleibte Eigentümer auch dann gegen sich gelten lassen müsste, wäre sein Eigentum schon im Zeitpunkt der Vormerkung oder Anmerkung einverleibt gewesen, sind daher nicht zu löschen. Das gilt insbesondere für Eintragungen, die der Durchsetzung eines schon vor der Vormerkung oder Rangordnungsanmerkung begründeten bücherlichen Rechts dienen, etwa für die Anmerkung der Hypothekarklage eines Gläubigers mit besserem Pfandrang (GlU 12.296), für die Streitanmerkung zu einem bücherlich eingetragenen Recht (NZ 1968, 172), für die Anmerkung der Teilungsklage (SZ 39/106), für die Anmerkung der Einleitung des Versteigerungsverfahrens zur Hereinbringung einer vorrangig gesicherten Hypothekarforderung (Hofmeister in NZ 1985, 196) oder für die Anmerkung der Vollstreckbarkeit eines vorrangigen Pfandrechts nach § 89 Abs 1 EO (Hoyer in NZ 1996, 286 zu 5 Ob 104/94).«
* § 57, OGH **RS0060952** (`ECLI:AT:OGH0002:1993:RS0060952`): Lesart zu § 57 Abs 1: Vormerkung in der angemerkten Rangordnung, 14 Tage ab Rechtskraft der Vormerkungsbewilligung. »Die systemgerechte Anwendung des § 57 GBG auf den Fall der Vormerkung des Eigentumsrechts im Rang einer angemerkten Rangordnung erfordert es, dass der durch die Rechtfertigung bedingt berechtigte Eigentümer bereits innerhalb von vierzehn Tagen ab Rechtskraft der Bewilligung der Vormerkung die durch die nachfolgende Rechtfertigung bedingte Löschung der nachfolgenden Eintragungen im Sinne des § 57 Abs 1 GBG begehrt. Auf diese Weise wird sowohl den rechtlichen Bedürfnissen desjenigen, dessen Eigentumsrecht im Range einer angemerkten Rangordnung vorgemerkt wird, als auch den für den öffentlichen Glauben betreffend die Zwischeneintragungen maßgebenden Grundsätzen der Übersichtlichkeit und Aussagekraft des Grundbuches in jeweils systemgerechter Weise Rechnung getragen.«

Nicht übernommen: RS0010949, RS0062313, RS0060803, RS0049636, RS0130624 (WEG § 40, `WEG.BewerberGrundbuch`), RS0060990.

**VwGH und VfGH:** abgefragt am 22. Dezember 2026: nur VfGH B267/80 (`ECLI:AT:VFGH:1984:B267.1980`) zu § 57, zur Gerichtsgebühr; nicht übernommen. Entscheidungstexte (‚Rangordnung UND Grundbuch UND § 55‘, VwGH fünf Treffer) betreffen andere Rechtsfragen (nur Normenliste gesehen).

## Spannungen

### § 57 Abs 1: Zwischeneintragungen
**Art:** Einschränkung

§ 57 Abs 1 spricht von den Eintragungen nach dem Anmerkungsgesuch ohne Einschränkung; nach der Rechtsprechung (RS0060997, RS0060988, RS0061019) sind nur jene zu
löschen, die den Erwerber beeinträchtigen (`zuLoeschen57`, zwei Wertungen).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Ob das Ende der Jahresfrist des § 55 an einem freien Tag rückt, sagt der Text nicht. Gerechnet wird das Rücken (OGH 5 Ob 56/22d teilt die
  Beurteilung des Rekursgerichts, die das ausspricht, die Frist endete dort aber an einem Freitag: mitgesagt; dazu der Rechtssatz RS0060996), beim Karfreitag offen (`fristGB`).
* § 57 Abs 1 nennt die Einverleibung der Veräußerung, Zession oder Löschung, nicht der Verpfändung; dort ist offen.

## Befunde

* **Befund:** Wer im Frühjahr 2020 eine Rangordnung hatte, die vor der Kundmachung abgelaufen scheint, bekommt am verlängerten Tag `offen` statt `nein` (`gesuchInFrist55`).
* **Ein Jahr, auch am 29. Februar (`jahresfrist_55`).**
* **Ohne Vorlage kein Rang (`ohne_vorlage_kein_rang`):** Ausgenommen die Namensrangordnung (§ 57a).
* **Insolvenz am selben Tag (`insolvenz_gleicher_tag`):** Nur eine vor dem Eröffnungstag errichtete Urkunde. Vor dem 1. August 2010 beschränkt nur der Konkurs.
* **Löschung binnen 14 Tagen (`loeschungsgesuch_14_tage`).**
* **Freie Endtage (`jahresfrist_freier_tag`):** Das Ende rückt auf den nächsten Werktag; für § 55 nur mitgesagt (5 Ob 56/22d).

## Annahmen

* Der Tag, an dem die Frist endet, ist der im Beschluss genannte; fehlt er in der Eingabe, ein Jahr nach der Bewilligung (§ 902 Abs 2 ABGB: gleicher Tag, fehlt er,
  Monatsletzter).
* ‚Beeinträchtigt‘ und ‚ohne Zustimmung erwirkbar‘ sind `Wertung`en.

## Mutationstest

Nach den Review-Befunden mit `tools/mutiere.py -j 1`, nur die geänderten Definitionen (`gesuchInFrist55`, `insolvenz56`, `anmerkungUnwirksam57`, `loeschungVorFristablauf57`): 33 Mutanten, 33 gültig,
33 getötet, 0 überlebt, 0 ungültig.

## Nicht modelliert

Der Inhalt der Rangordnungsanmerkung, das Nachreichen der Ausfertigung im elektronischen Rechtsverkehr (§ 11 ERV 2021, RS0134240), die Zuständigkeit des
Insolvenzgerichts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55, 56, 57 GBG, OGH RS0060997, RS0061019, RS0060935, RS0060952 | `jahresfrist_55`, `ohne_vorlage_kein_rang`, `insolvenz_gleicher_tag`, `loeschungsgesuch_14_tage`

namespace AustrianLawLean.GBG.RangordnungWirkung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GBG.Grundbuchsfristen

/-- § 55 Satz 1: Das rechnerische Ende: ein Jahr nach der Bewilligung. Der im Beschluss genannte Tag (Satz 2) geht vor.
    @key 10001941/p55/t1/satz1
    @key 10001941/p55/t1/satz2 -/
def fristEnde55 (bewilligung : Datum) (imBeschlussGenannt : Option Datum) : Datum :=
  match imBeschlussGenannt with
  | some t => t
  | none => Datum.plusJahre bewilligung 1

/-- §§ 55 Satz 1 und 56 Abs 1 Satz 1: Ist ein Gesuch an diesem Tag (Einlangen beim Gericht) noch innerhalb der Frist? Bis zum genannten Tag ja; ein freier
    letzter Tag rückt auf den nächsten Werktag (bei § 55 mitgesagt von OGH 5 Ob 56/22d; `fristGB` mit dem Rechtssatz RS0060996); danach nein.
    Im Frühjahr 2020 gelten die §§ 2 und 8 1. COVID-19-JuBG auch für diese Frist (§ 12 2. COVID-19-JuBG, `NOR40222516`): die Zeit vom 22. März bis 30. April wird nicht eingerechnet. Ob das
    auch für eine Frist gilt, die vor dem Inkrafttreten des § 12 am 5. April schon abgelaufen war (das nach `fristGB` verschobene Ende liegt vor dem 5. April), ist offen.
    * Stelle § 55 Satz 1, § 56 Abs 1 Satz 1. -/
def gesuchInFrist55 (bewilligung : Datum) (imBeschlussGenannt : Option Datum) (gesuch : Datum) : Wertung :=
  let e := fristEnde55 bewilligung imBeschlussGenannt
  let gehemmt := fun guenstig => fristGB (tageSpaeter e (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit .zivilrecht (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) false guenstig bewilligung.toTag e.toTag)) gesuch
  let abgelaufenVorKundmachung := Datum.le ⟨2020, 3, 22⟩ e && fristGB e ⟨2020, 4, 5⟩ == .nein
  if abgelaufenVorKundmachung then (if fristGB e gesuch = gehemmt true then fristGB e gesuch else .offen)
  else if gehemmt false = gehemmt true then gehemmt false else .offen

/-- § 56 Abs 1 (mit § 57a Abs 1 Satz 2): Kommt der Eintragung die angemerkte Rangordnung zu? Sie muss bewilligt sein, das Gesuch in der Frist
    (`gesuchInFrist55`), und die Ausfertigung des Beschlusses vorgelegt, ausgenommen die Namensrangordnung (`GBG.RangordnungGesuch.vorlageErforderlich57a`).
    @key 10001941/p56/abs1/satz1
    @key 10001941/p56/abs1/satz2 -/
def rangZukommend56 (bewilligt ausfertigungVorgelegt : Bool) (vorlageNoetig inFrist : Wertung) : Wertung :=
  if !bewilligt then .nein
  else Wertung.und inFrist (if ausfertigungVorgelegt then .ja else Wertung.nicht vorlageNoetig)

/-- § 56 Abs 2: Steht eine Übertragung oder Belastung nach dem Ansuchen um die Anmerkung der Eintragung im angemerkten Rang entgegen? Nein; zu früheren
    Verfügungen sagt Abs 2 nichts (RS0005134, RS0108657).
    @key 10001941/p56/abs2 -/
def hindertSpaetereVerfuegung56 (nachDemAnsuchenUmAnmerkung : Bool) : Wertung :=
  if nachDemAnsuchenUmAnmerkung then .nein else .offen

/-- Wie über das Gesuch bei eröffnetem Insolvenzverfahren zu entscheiden ist (§ 56 Abs 3). -/
inductive Insolvenzfolge where
  /-- Kein Insolvenzverfahren (vor dem 1. August 2010: kein Konkurs) vor der Überreichung: § 56 Abs 3 beschränkt nichts. -/
  | keineBeschraenkung
  /-- Die Eintragung kann bewilligt werden. -/
  | bewilligbar
  /-- Nach der Insolvenzordnung (vor dem 1. Juli 2010: Konkursordnung) zu beurteilen (Satz 2). -/
  | nachInsolvenzordnung
  deriving DecidableEq, Repr

/-- § 56 Abs 3: Wird vor der Überreichung des Eintragungsgesuches ein Insolvenzverfahren eröffnet, ist nur zu bewilligen, wenn die Urkunde schon vor dem Tag
    der Eröffnung ausgefertigt war und der Tag durch gerichtliche oder notarielle Beglaubigung dargetan ist (nach RS0060935 genügt ein Beglaubigungsvermerk vor
    dem Eröffnungstag); sonst gilt die Insolvenzordnung. Eröffnung nach oder am Tag der Überreichung: nicht Abs 3. `konkurs`: das eröffnete Verfahren ist ein
    Konkurs; für Überreichungen vor dem 1. August 2010 (§ 56 alt, `NOR12025571`, `NOR40118685`: ‚verfällt … in Konkurs‘) beschränkt nur er.
    @key 10001941/p56/abs3/satz1
    @key 10001941/p56/abs3/satz2 -/
def insolvenz56 (eroeffnung : Option Datum) (konkurs : Bool) (ueberreichung urkundeAusgefertigt : Datum) (tagBeglaubigtDargetan : Bool) :
    Insolvenzfolge :=
  match eroeffnung with
  | none => .keineBeschraenkung
  | some e =>
    if !neuesRecht .august2010 ueberreichung && !konkurs then .keineBeschraenkung
    else if !Datum.lt e ueberreichung then .keineBeschraenkung
    else if Datum.lt urkundeAusgefertigt e && tagBeglaubigtDargetan then .bewilligbar
    else .nachInsolvenzordnung

/-- § 57 Abs 1 Satz 1: Ist eine nach dem Anmerkungsgesuch erwirkte Eintragung auf Ansuchen des Erwerbers zu löschen? Nur bei Einverleibung der Veräußerung,
    Zession oder Löschung (`vorgangNachSatz1`; für die Verpfändung offen), für Eintragungen nach dem Gesuch, die beeinträchtigen und nicht auch ohne seine
    Zustimmung erwirkbar gewesen wären (RS0060997, RS0061019).
    @key 10001941/p57/abs1/satz1 -/
def zuLoeschen57 (vorgangNachSatz1 partei nachAnmerkungsgesuch : Bool) (ohneZustimmungErwirkbar beeintraechtigt : Wertung) : Wertung :=
  if !vorgangNachSatz1 || !partei then .offen
  else if !nachAnmerkungsgesuch then .nein
  else Wertung.und (Wertung.nicht ohneZustimmungErwirkbar) beeintraechtigt

/-- § 57 Abs 1 Satz 2: Ist das Löschungsgesuch rechtzeitig? Binnen 14 Tagen nach Rechtskraft der Einverleibung (bei der Vormerkung in der Rangordnung nach
    RS0060952 der Vormerkungsbewilligung); ein freier Endtag rückt (`fristGB`).
    @key 10001941/p57/abs1/satz2 -/
def loeschungsgesuch57InFrist (rechtskraft gesuch : Datum) : Wertung :=
  fristGB (tageSpaeter rechtskraft 14) gesuch

/-- § 57 Abs 2: Was vom angemerkten Betrag bleibt am Ende der Frist unerschöpft (‚soweit‘)?
    * Stelle § 57 Abs 2. -/
def unerschoepft57 (angemerkterBetrag genutzt : Nat) : Nat := angemerkterBetrag - genutzt

/-- § 57 Abs 2: Wird die Anmerkung unwirksam und ist sie von Amts wegen zu löschen? Vor Ablauf der Frist nicht. Nach dem Ablauf ja, wenn das Gesuch nicht vor
    ihrem Ende angebracht wurde oder der angemerkte Betrag (`betrag`; ohne Betrag `none`) nicht erschöpft ist; sonst offen (Abs 2 nennt nur diese beiden Fälle,
    nach Fristablauf ist die Anmerkung nach § 55 ohnehin unwirksam). Die Rechtzeitigkeit kommt aus `gesuchInFrist55`.
    @key 10001941/p57/abs2 -/
def anmerkungUnwirksam57 (fristAbgelaufen : Bool) (gesuchRechtzeitig : Wertung) (betrag : Option Nat) (genutzt : Nat) : Wertung :=
  if !fristAbgelaufen then .nein
  else if Wertung.oder (Wertung.nicht gesuchRechtzeitig)
      (Wertung.ofBool (match betrag with
        | none => false
        | some b => 0 < unerschoepft57 b genutzt)) = .ja then .ja
  else .offen

/-- § 57 Abs 3: Kann die Löschung vor Ablauf der Frist bewilligt werden? Nur mit Vorlage der Ausfertigung; liegt sie vor, ist der über den Rang Verfügende
    (RS0060880) berechtigt, andere offen. Bei der Rangordnung zugunsten einer bestimmten Person (`namensrangordnung`) entscheidet § 57 Abs 3 nicht allein: offen;
    ab 1. Oktober 2020 verlangt § 57a Abs 2a die beglaubigten Zustimmungen beider (`GBG.RangordnungGesuch.loeschungsantrag57a`).
    @key 10001941/p57/abs3 -/
def loeschungVorFristablauf57 (namensrangordnung ausfertigungVorgelegt vonVerfuegungsberechtigtem : Bool) : Wertung :=
  if namensrangordnung then .offen
  else if !ausfertigungVorgelegt then .nein else if vonVerfuegungsberechtigtem then .ja else .offen

/-- § 55: Bewilligt am 10. 3. 2025, Ende am 10. 3. 2026 (ein Dienstag): an diesem Tag ja, am Tag danach nein; bewilligt am 29. 2. 2028, Ende am
    28. 2. 2029; der im Beschluss genannte Tag geht vor. -/
theorem jahresfrist_55 :
    fristEnde55 ⟨2025, 3, 10⟩ none = ⟨2026, 3, 10⟩ ∧ gesuchInFrist55 ⟨2025, 3, 10⟩ none ⟨2026, 3, 10⟩ = .ja ∧
      gesuchInFrist55 ⟨2025, 3, 10⟩ none ⟨2026, 3, 11⟩ = .nein ∧ fristEnde55 ⟨2028, 2, 29⟩ none = ⟨2029, 2, 28⟩ ∧
      gesuchInFrist55 ⟨2028, 2, 29⟩ none ⟨2029, 2, 28⟩ = .ja ∧ gesuchInFrist55 ⟨2028, 2, 29⟩ none ⟨2029, 3, 1⟩ = .nein ∧
      fristEnde55 ⟨2025, 3, 10⟩ (some ⟨2026, 3, 9⟩) = ⟨2026, 3, 9⟩ ∧
      gesuchInFrist55 ⟨2025, 3, 10⟩ (some ⟨2026, 3, 9⟩) ⟨2026, 3, 10⟩ = .nein := by decide

/-- § 55: Endet die Frist an einem Samstag (7. 3. 2026), ist der Montag rechtzeitig und der Dienstag zu spät. -/
theorem jahresfrist_freier_tag :
    gesuchInFrist55 ⟨2025, 3, 7⟩ none ⟨2026, 3, 9⟩ = .ja ∧ gesuchInFrist55 ⟨2025, 3, 7⟩ none ⟨2026, 3, 10⟩ = .nein := by decide

/-- § 56 Abs 1: Ohne Vorlage kein Rang, außer bei der Namensrangordnung; ohne Bewilligung nie. -/
theorem ohne_vorlage_kein_rang :
    rangZukommend56 true false .ja .ja = .nein ∧ rangZukommend56 true false .nein .ja = .ja ∧ rangZukommend56 true true .ja .ja = .ja ∧
      rangZukommend56 false true .ja .ja = .nein ∧ rangZukommend56 true true .ja .nein = .nein ∧
      rangZukommend56 true false .offen .ja = .offen := by decide

/-- § 56 Abs 2. -/
theorem spaetere_verfuegung_hindert_nicht :
    hindertSpaetereVerfuegung56 true = .nein ∧ hindertSpaetereVerfuegung56 false = .offen := by decide

/-- § 56 Abs 3: Eröffnung am 10. 5., Überreichung am 20. 5.: Urkunde vom 9. 5. beglaubigt bewilligbar, vom 10. 5. nicht; ohne Beglaubigung nicht. Vor dem
    1. 8. 2010 beschränkt nur der Konkurs: am 31. 7. 2010 nicht ein anderes Verfahren, am 1. 8. 2010 schon. -/
theorem insolvenz_gleicher_tag :
    insolvenz56 (some ⟨2026, 5, 10⟩) true ⟨2026, 5, 20⟩ ⟨2026, 5, 9⟩ true = .bewilligbar ∧
      insolvenz56 (some ⟨2026, 5, 10⟩) true ⟨2026, 5, 20⟩ ⟨2026, 5, 10⟩ true = .nachInsolvenzordnung ∧
      insolvenz56 (some ⟨2026, 5, 10⟩) false ⟨2026, 5, 20⟩ ⟨2026, 5, 9⟩ false = .nachInsolvenzordnung ∧
      insolvenz56 (some ⟨2026, 5, 20⟩) true ⟨2026, 5, 20⟩ ⟨2026, 5, 25⟩ false = .keineBeschraenkung ∧
      insolvenz56 none true ⟨2026, 5, 20⟩ ⟨2026, 5, 25⟩ false = .keineBeschraenkung ∧
      insolvenz56 (some ⟨2010, 7, 1⟩) false ⟨2010, 7, 31⟩ ⟨2010, 6, 1⟩ false = .keineBeschraenkung ∧
      insolvenz56 (some ⟨2010, 7, 1⟩) true ⟨2010, 7, 31⟩ ⟨2010, 6, 1⟩ false = .nachInsolvenzordnung ∧
      insolvenz56 (some ⟨2010, 7, 1⟩) false ⟨2010, 8, 1⟩ ⟨2010, 6, 1⟩ false = .nachInsolvenzordnung := by decide

/-- § 57 Abs 1 Satz 1. -/
theorem zwischeneintragungen_57 :
    zuLoeschen57 true true true .nein .ja = .ja ∧ zuLoeschen57 true true true .ja .ja = .nein ∧ zuLoeschen57 true true true .nein .nein = .nein ∧
      zuLoeschen57 true true false .nein .ja = .nein ∧ zuLoeschen57 false true true .nein .ja = .offen ∧
      zuLoeschen57 true false true .nein .ja = .offen ∧ zuLoeschen57 true true true .offen .ja = .offen := by decide

/-- § 57 Abs 1 Satz 2: Rechtskraft am 1. 12. 2026: Gesuch bis 15. 12. rechtzeitig, am 16. 12. nicht. -/
theorem loeschungsgesuch_14_tage :
    loeschungsgesuch57InFrist ⟨2026, 12, 1⟩ ⟨2026, 12, 15⟩ = .ja ∧ loeschungsgesuch57InFrist ⟨2026, 12, 1⟩ ⟨2026, 12, 16⟩ = .nein ∧
      loeschungsgesuch57InFrist ⟨2026, 12, 6⟩ ⟨2026, 12, 21⟩ = .ja := by decide

/-- § 57 Abs 2: Teilweise ausgenützter Betrag ist unerschöpft; vor Fristende nie unwirksam; nach Ablauf bei rechtzeitigem Gesuch und erschöpftem Betrag offen. -/
theorem anmerkung_unwirksam_57 :
    anmerkungUnwirksam57 false .nein (some 100) 0 = .nein ∧ anmerkungUnwirksam57 true .nein none 0 = .ja ∧
      anmerkungUnwirksam57 true .ja (some 100) 100 = .offen ∧ anmerkungUnwirksam57 true .ja (some 100) 99 = .ja ∧
      anmerkungUnwirksam57 true .ja none 0 = .offen ∧ anmerkungUnwirksam57 true .offen (some 100) 100 = .offen := by decide

/-- § 57 Abs 3. -/
theorem loeschung_nur_mit_ausfertigung :
    loeschungVorFristablauf57 false false true = .nein ∧ loeschungVorFristablauf57 false true true = .ja ∧
      loeschungVorFristablauf57 false true false = .offen ∧ loeschungVorFristablauf57 true true true = .offen ∧
      loeschungVorFristablauf57 true false true = .offen := by decide

/-- Frühjahr 2020, Grenztage: Bewilligung am 1. April 2019 (Ende 1. April 2020, vor der Kundmachung abgelaufen oder nicht: `offen` nach dem Ende), am 1. Juni 2019 (40 Tage länger, 13. Juli), an den Rändern 21. März, 22. März, 4. und 5. April 2020. -/
example :
    gesuchInFrist55 ⟨2019, 4, 1⟩ none ⟨2020, 4, 1⟩ = .ja ∧
    gesuchInFrist55 ⟨2019, 4, 1⟩ none ⟨2020, 5, 11⟩ = .offen ∧
    gesuchInFrist55 ⟨2019, 4, 1⟩ none ⟨2020, 5, 12⟩ = .nein ∧
    gesuchInFrist55 ⟨2019, 6, 1⟩ none ⟨2020, 7, 13⟩ = .ja ∧
    gesuchInFrist55 ⟨2019, 6, 1⟩ none ⟨2020, 7, 14⟩ = .nein ∧
    gesuchInFrist55 ⟨2019, 3, 21⟩ none ⟨2020, 3, 23⟩ = .ja ∧
    gesuchInFrist55 ⟨2019, 3, 21⟩ none ⟨2020, 4, 1⟩ = .offen ∧
    gesuchInFrist55 ⟨2019, 3, 22⟩ none ⟨2020, 4, 1⟩ = .offen ∧
    gesuchInFrist55 ⟨2019, 4, 4⟩ none ⟨2020, 5, 14⟩ = .ja ∧
    gesuchInFrist55 ⟨2019, 4, 4⟩ none ⟨2020, 5, 18⟩ = .nein ∧
    gesuchInFrist55 ⟨2019, 4, 2⟩ none ⟨2020, 5, 12⟩ = .offen ∧
    gesuchInFrist55 ⟨2019, 4, 5⟩ none ⟨2020, 5, 15⟩ = .ja := by decide +kernel

end AustrianLawLean.GBG.RangordnungWirkung

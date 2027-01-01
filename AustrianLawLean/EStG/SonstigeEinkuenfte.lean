import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sonstige Einkünfte und gemeinsame Vorschriften zu den Einkünften (§§ 29, 32 EStG 1988)

Fassung: RIS, geltende Fassung seit 1. Jänner 2027, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 29 (`NOR40274851`), § 32 (`NOR40282711`; Vorfassung `NOR40282697`).
Zitate ohne Änderungsvermerk wurden am 15. Dezember 2026 gelesen, damals: § 32 `NOR40263363`.

§ 29 sagt, welche „sonstigen Einkünfte“ es gibt (nur die dort genannten), § 32 erweitert den Einkünftebegriff um Entschädigungen, nachträgliche Einkünfte und Kapitalherabsetzungen, regelt Übertragungen bei Personengesellschaften und – in Abs 4 – die Anrechnung der Kapitalertragsteuer bei Dividenden rund um den Record-Tag. Das Modul rechnet die Freigrenze von 220 Euro (§ 29 Z 3), die Renten gegen Gegenleistung (§ 29 Z 1) und die Mindestvoraussetzungen der Anrechnung (§ 32 Abs 4 Z 2) nach. Die Einkünfte aus Grundstücksveräußerungen und Spekulationsgeschäften (§ 29 Z 2) stehen in den Modulen `EStG.Immobilienertragsteuer` und `EStG.Altbestand`; Kapitalerträge und die Kapitalertragsteuer in `EStG.Kapitalertraege`.

Zitate:
* **§ 29 EStG 1988:**
  * § 29 Satz 1: „Sonstige Einkünfte sind nur:“
  * § 29 Z 1 Satz 1: „Wiederkehrende Bezüge, soweit sie nicht zu den Einkünften im Sinne des § 2 Abs. 3 Z 1 bis 6 gehören.“
  * § 29 Z 1 Satz 2: „Bezüge, die“
  * § 29 Z 1 Strich 1: „freiwillig oder“
  * § 29 Z 1 Strich 2: „an eine gesetzlich unterhaltsberechtigte Person oder“
  * § 29 Z 1 Strich 3: „als Leistung aus einer Pensionszusatzversicherung (§ 108b) gewährt werden, soweit für die Beiträge eine Prämie nach § 108a oder – gegebenenfalls vor einer Verfügung im Sinne des § 108i Z 3 – eine Prämie nach § 108g in Anspruch genommen worden ist, oder es sich um Bezüge handelt, die auf Grund einer Überweisung einer BV-Kasse (§ 17 BMSVG oder gleichartige österreichische Rechtsvorschriften) geleistet werden,“
  * § 29 Z 1 Schlussteil Satz 1: „sind nicht steuerpflichtig.“
  * § 29 Z 1 Schlussteil Satz 2: „Werden die wiederkehrenden Bezüge als angemessene Gegenleistung für die Übertragung von Wirtschaftsgütern geleistet, gilt folgendes: Die wiederkehrenden Bezüge sowie gänzliche oder teilweise Abfindungen derselben sind nur insoweit steuerpflichtig, als die Summe der vereinnahmten Beträge (Renten, dauernde Lasten, gänzliche oder teilweise Abfindungen derselben sowie allfällige Einmalzahlungen) den Wert der Gegenleistung übersteigt.“
  * § 29 Z 1 Schlussteil Satz 3: „Besteht die Gegenleistung nicht in Geld, ist als Gegenwert der kapitalisierte Wert der wiederkehrenden Bezüge (§§ 15 und 16 des Bewertungsgesetzes) zuzüglich allfälliger Einmalzahlungen anzusetzen.“
  * § 29 Z 1 Schlussteil Satz 4: „Bei Renten aus Personen-Risikoversicherungen (insbesondere Unfall-, Invaliditäts-, Ablebens- oder Berufsunfähigkeitsversicherungen) ist als Gegenwert der kapitalisierte Wert der wiederkehrenden Bezüge (§§ 15 und 16 des Bewertungsgesetzes 1955) anzusetzen.“
  * § 29 Z 1 Schlussteil Satz 5: „Stellt ein aus Anlaß der Übertragung eines Betriebes, Teilbetriebes oder Mitunternehmeranteils vereinbarter wiederkehrender Bezug keine angemessene Gegenleistung für die Übertragung dar, sind die Renten oder dauernden Lasten nur dann steuerpflichtig, wenn“
  * § 29 Z 1 Strich 4: „sie keine Betriebseinnahmen darstellen und“
  * § 29 Z 1 Strich 5: „sie keine derart unangemessen hohen wiederkehrenden Bezüge darstellen, daß der Zusammenhang zwischen Übertragung und Vereinbarung der wiederkehrenden Bezüge wirtschaftlich bedeutungslos ist und damit eine freiwillige Zuwendung (§ 20 Abs. 1 Z 4 erster Satz) vorliegt.“
  * § 29 Z 2: „Einkünfte aus privaten Grundstücksveräußerungen (§ 30) und aus Spekulationsgeschäften (§ 31).“
  * § 29 Z 3 Satz 1: „Einkünfte aus Leistungen, wie insbesondere Einkünfte aus gelegentlichen Vermittlungen und aus der Vermietung beweglicher Gegenstände, soweit sie weder zu anderen Einkunftsarten (§ 2 Abs. 3 Z 1 bis 6) noch zu den Einkünften im Sinne der Z 1, 2 oder 4 gehören.“
  * § 29 Z 3 Satz 2: „Solche Einkünfte sind nicht steuerpflichtig, wenn sie im Kalenderjahr höchstens 220 Euro betragen.“
  * § 29 Z 3 Satz 3: „Übersteigen die Werbungskosten die Einnahmen, so darf der übersteigende Betrag bei der Ermittlung des Einkommens nicht ausgeglichen werden (§ 2 Abs. 2).“
  * § 29 Z 4: „Funktionsgebühren der Funktionäre von öffentlich-rechtlichen Körperschaften, soweit sie nicht unter § 25 fallen.“
* **§ 32 EStG 1988:**
  * § 32 Abs 1 Satz 1: „Zu den Einkünften im Sinne des § 2 Abs. 3 gehören auch:“
  * § 32 Abs 1 Z 1 Satz 1: „Entschädigungen, die gewährt werden“
  * § 32 Abs 1 Z 1 lit a: „als Ersatz für entgangene oder entgehende Einnahmen einschließlich eines Krankengeldes und vergleichbarer Leistungen oder“
  * § 32 Abs 1 Z 1 lit b: „für die Aufgabe oder Nichtausübung einer Tätigkeit, für die Aufgabe einer Gewinnbeteiligung oder einer Anwartschaft auf eine solche oder“
  * § 32 Abs 1 Z 1 lit c: „für die Aufgabe von Bestandrechten, sofern der Bestandgegenstand enteignet wird oder seine Enteignung nachweisbar unmittelbar droht, oder“
  * § 32 Abs 1 Z 1 lit d: „für die Aufgabe von Bestandrechten, deren zwangsweise Auflösung im Hinblick auf die künftige Verwendung des Bestandgegenstandes für einen Zweck, für den Enteignungsrechte in Anspruch genommen werden könnten, nachweisbar unmittelbar droht.“
  * § 32 Abs 1 Z 2 Satz 1: „Einkünfte aus“
  * § 32 Abs 1 Z 2 Strich 1: „einer ehemaligen betrieblichen Tätigkeit im Sinne des § 2 Abs. 3 Z 1 bis 3 (zB Gewinne aus dem Eingang abgeschriebener Forderungen oder Verluste aus dem Ausfall von Forderungen),“
  * § 32 Abs 1 Z 2 Strich 2: „einer ehemaligen nichtselbständigen Tätigkeit im Sinne des § 2 Abs. 3 Z 4 oder“
  * § 32 Abs 1 Z 2 Strich 3: „einem früheren Rechtsverhältnis im Sinne des § 2 Abs. 3 Z 5 bis 7,“
  * § 32 Abs 1 Z 2 Schlussteil Satz 1: „und zwar jeweils auch beim Rechtsnachfolger.“
  * § 32 Abs 1 Z 2 Schlussteil Satz 2: „Wenn nach einem verstorbenen Arbeitnehmer an dessen Rechtsnachfolger kein laufender Arbeitslohn bezahlt wird, hat die Besteuerung von Bezügen auf Grund der vom Arbeitgeber beim verstorbenen Arbeitnehmer zu beachtenden Besteuerungsmerkmale zu erfolgen.“
  * § 32 Abs 1 Z 2 Schlussteil Satz 3: „Soweit solche Bezüge in die Veranlagung einzubeziehen sind, sind sie bei der Veranlagung der Einkommensteuer des verstorbenen Arbeitnehmers zu berücksichtigen.“
  * § 32 Abs 1 Z 3 Satz 1: „Rückzahlungen auf Grund einer Kapitalherabsetzung, die innerhalb von zehn Jahren nach einer Kapitalerhöhung aus Gesellschaftsmitteln (§ 3 Abs. 1 Z 29) erfolgt.“
  * § 32 Abs 2 Satz 1: „Die Anschaffung oder Veräußerung einer unmittelbaren oder mittelbaren Beteiligung an einer Personengesellschaft stellt eine Anschaffung oder Veräußerung der anteiligen Wirtschaftsgüter dar.“
  * § 32 Abs 3 Z 1 Satz 1: „Die Übertragung von Wirtschaftsgütern aus dem Privatvermögen oder dem Sonderbetriebsvermögen des Steuerpflichtigen in das Gesellschaftsvermögen einer Personengesellschaft stellt insoweit eine Veräußerung dar, als die Wirtschaftsgüter dem Übertragenden nachfolgend anteilig (Abs. 2) nicht mehr zuzurechnen sind.“
  * § 32 Abs 3 Z 1 Satz 2: „Insoweit die Wirtschaftsgüter dem Steuerpflichtigen weiterhin zuzurechnen sind, liegt bei einer Übertragung von Wirtschaftsgütern aus dem Privatvermögen auf eine Mitunternehmerschaft eine Einlage gemäß § 6 Z 5 vor.“
  * § 32 Abs 3 Z 1 Satz 3: „Die an der Übertragung beteiligten Steuerpflichtigen haben für die weitere Einkünfteermittlung Vorsorge zu treffen, dass es zu keiner endgültigen Verschiebung der Steuerbelastung kommt.“
  * § 32 Abs 3 Z 2 Satz 1: „Die Übertragung von Wirtschaftsgütern aus dem Gesellschaftsvermögen einer Personengesellschaft in das Privatvermögen oder das Sonderbetriebsvermögen des Steuerpflichtigen stellt insoweit eine Veräußerung dar, als die Wirtschaftsgüter den übrigen Gesellschaftern nachfolgend anteilig (Abs. 2) nicht mehr zuzurechnen sind.“
  * § 32 Abs 3 Z 2 Satz 2: „Insoweit die Wirtschaftsgüter dem übernehmenden Steuerpflichtigen bereits bisher zuzurechnen waren, liegt bei der Übertragung aus einer Mitunternehmerschaft in das Privatvermögen eine Entnahme gemäß § 6 Z 4 vor, wobei ein allfälliger Entnahmegewinn nur bei diesem Steuerpflichtigen zu erfassen ist.“
  * § 32 Abs 3 Z 2 Satz 3: „Der anlässlich der Übertragung entstehende Veräußerungsgewinn ist bei jenen Gesellschaftern zu erfassen, denen die Wirtschaftsgüter nicht mehr zuzurechnen sind.“
  * § 32 Abs 3 Schlussteil: „Z 1 und Z 2 gelten sinngemäß für die Übertragung von Wirtschaftsgütern aus einem Betrieb oder in einen Betrieb, wenn die Beteiligung an einer Personengesellschaft im Betriebsvermögen dieses Betriebes gehalten wird.“
  * § 32 Abs 4 Satz 1: „Für Einkünfte im Sinne des § 27 Abs. 2 Z 1 lit. a, die über das Wertpapierliefer- und Wertpapierabrechnungssystem eines Zentralverwahrers ausbezahlt werden, gilt Folgendes:“
  * § 32 Abs 4 Z 1 Satz 1: „Die Zurechnung der Einkünfte setzt wirtschaftliches Eigentum an den zugrundeliegenden Anteilen am Ende des Record-Tages voraus.“
  * § 32 Abs 4 Z 1 Satz 2: „Record-Tag ist der erste Handelstag nach dem Tag, an dem die Anteile erstmals ohne Auszahlungsanspruch gehandelt werden.“
  * § 32 Abs 4 Z 1 Satz 3: „Wirtschaftliches Eigentum liegt ab dem Zeitpunkt vor, zu dem die Anteile tatsächlich geliefert worden sind.“
  * § 32 Abs 4 Z 2 Satz 1: „Die volle Anrechnung oder Rückerstattung der für die Einkünfte einbehaltenen Kapitalertragsteuer setzt bei zeitnahen Übertragungen zum Record-Tag voraus, dass der Steuerpflichtige ein angemessenes wirtschaftliches Risiko (lit. a) trägt und während der Mindesthaltedauer (lit. b) ununterbrochen wirtschaftlicher Eigentümer der zugrundeliegenden Anteile ist.“
  * § 32 Abs 4 Z 2 Satz 2: „Ansonsten kann die Kapitalertragsteuer nur insoweit angerechnet oder rückerstattet werden, als die Übertragung zu keinem Steuervorteil führt.“
  * § 32 Abs 4 Z 2 Satz 3: „Dabei gilt:“
  * § 32 Abs 4 Z 2 lit a Satz 1: „Ein angemessenes wirtschaftliches Risiko setzt voraus, dass der Steuerpflichtige das Risiko aus einem sinkenden Wert der Anteile im Umfang von mindestens 70 Prozent wirtschaftlich selbst trägt.“
  * § 32 Abs 4 Z 2 lit a Satz 2: „Dabei sind Ansprüche des Steuerpflichtigen und ihm nahestehender Personen aus Kurssicherungsgeschäften zu berücksichtigen.“
  * § 32 Abs 4 Z 2 lit b: „Die Mindesthaltedauer umfasst 45 Tage und muss innerhalb eines Zeitraumes von 45 Tagen vor und 45 Tagen nach dem Record-Tag erreicht werden.“
  * § 32 Abs 4 Z 2 lit c: „Die vorstehenden Bestimmungen sind nicht anzuwenden, wenn die Einkünfte im Sinne des § 27 Abs. 2 Z 1 lit. a, für die die Anrechnung oder Rückerstattung der Kapitalertragsteuer erfolgen soll, im Veranlagungszeitraum nicht mehr als 20 000 Euro betragen.“
  * § 32 Abs 4 Schlussteil: „Zentralverwahrer sind juristische Personen gemäß Art. 2 Abs. 1 Z 1 und 2 der Verordnung (EU) Nr. 909/2014 zur Verbesserung der Wertpapierlieferungen und -abrechnungen in der Europäischen Union und über Zentralverwahrer sowie zur Änderung der Richtlinien 98/26/EG und 2014/65/EU und der Verordnung (EU) Nr. 236/2012, ABl. Nr. L 257 vom 28.08.2017 S. 1.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 29 (0 Treffer), § 32 (0 Treffer). 0 Treffer heißt nur, dass das RIS unter diesen Normen nichts verzeichnet. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine belegten Spannungen zwischen Wortlaut und Rechtsprechung (keine Rechtssätze abgefragt gefunden).

## Befunde

* Die 220 Euro in § 29 Z 3 sind eine Freigrenze, kein Freibetrag: Bei 220 Euro entsteht keine Steuer, bei 220,01 Euro wird der ganze Betrag von 220,01 Euro steuerpflichtig (`z3_freigrenze`). Ein Verlust aus solchen Leistungen darf nie mindernd wirken (`z3_verlust_nie_ausgleichsfaehig`).
* Die Anrechnung der Kapitalertragsteuer (§ 32 Abs 4 Z 2) hängt an drei Grenzen, die beidseitig geprüft sind: 70 Prozent Risiko, 45 Tage Mindesthaltedauer, 20 000 Euro Einkünfte (`anrechnung_grenzfaelle`). Ist die Zeitnähe der Übertragung offen, ist das Ergebnis nur dann offen, wenn weder die Bagatellgrenze noch beide Voraussetzungen erfüllt sind.

**Annahmen:** Beträge sind ganze Cent. Der Veranlagungszeitraum für die 20 000 Euro (lit c) ist ein Eingabewert des Aufrufers; lit c ist auf Z 2 bezogen gelesen (Lesart: „die vorstehenden Bestimmungen“ sind die der Z 2 samt lit a und b; die Z 1 über die Zurechnung bleibt davon unberührt). Die Eingabe `haltetage` ist die längste ununterbrochene Haltedauer innerhalb des Zeitraums von 45 Tagen vor und 45 Tagen nach dem Record-Tag; wie der Zeitraum rechnerisch genau zu zählen ist (ob der Record-Tag selbst mitzählt), sagt der Text nicht. Der kapitalisierte Wert nach dem Bewertungsgesetz ist ein Parameter.

## Nicht modelliert

* @nicht-modelliert p29/t1: Eingangssatz: Sonstige Einkünfte sind „nur“ die in Z 1 bis 4 aufgezählten; geschlossene Aufzählung, die die Einzelziffern abbilden (Z 1 und Z 3 in diesem Modul, Z 2 und Z 4 verweisend).
* @nicht-modelliert p29/z1/satz1: Steuerpflicht wiederkehrender Bezüge dem Grunde nach (soweit nicht Einkünfte der Z 1 bis 6 des § 2 Abs 3): Zuordnung zu einer Einkunftsart, keine Rechenregel; die Ausnahmen und die Gegenleistungsrechnung stehen in `bezugNichtSteuerpflichtig` und `rentenSteuerpflichtigCent`.
* @nicht-modelliert p29/z2: Verweis auf Einkünfte aus privaten Grundstücksveräußerungen (§ 30) und Spekulationsgeschäften (§ 31); modelliert in den Modulen zu Immobilienertragsteuer und Altbestand (siehe Einleitung).
* @nicht-modelliert p29/z4: Funktionsgebühren der Funktionäre von öffentlich-rechtlichen Körperschaften, soweit sie nicht unter § 25 fallen: reine Zuordnungsvorschrift (Abgrenzung zu § 25), keine Rechenregel.
* @nicht-modelliert p32/abs1/satz1: Einleitungssatz: Erweiterung des Einkünftebegriffs um die in Z 1 bis 3 genannten Fälle; die Einzelregeln sind unten zugeordnet oder genannt.
* @nicht-modelliert p32/abs1/z1: Entschädigungen als Einkünfte (Ersatz für entgangene Einnahmen, Aufgabe einer Tätigkeit, Aufgabe von Bestandrechten): Zuordnung zu den Einkunftsarten ohne Betragsregel; die Arten der Entschädigung (und die Verteilung nach § 37 Abs 2) stehen in `EStG.Progressionsermaessigung`.
* @nicht-modelliert p32/abs1/z2: Nachträgliche Einkünfte aus ehemaliger betrieblicher oder nichtselbständiger Tätigkeit und früheren Rechtsverhältnissen, auch beim Rechtsnachfolger; Besteuerung beim verstorbenen Arbeitnehmer nach den Merkmalen des Arbeitgebers: Zuordnungs- und Zurechnungsregel ohne Betragsregel (Zurechnung an Personen, keine Rechenschritte).
* @nicht-modelliert p32/abs1/z3/satz2: Anmerkung: Z 4 aufgehoben, kein Normtext.
* @nicht-modelliert p32/abs2: Anschaffung oder Veräußerung einer Beteiligung an einer Personengesellschaft gilt als Anschaffung oder Veräußerung der anteiligen Wirtschaftsgüter: Zurechnungsvorschrift ohne Rechenregel.
* @nicht-modelliert p32/abs3: Behandlung von Übertragungen bei Personengesellschaften als Veräußerung, Entnahme oder Einlage: Zurechnungs- und Gewinnermittlungsvorschrift ohne Rechenregel; hängt an § 6 Z 4 und Z 5 und am Betriebsvermögen.
* @nicht-modelliert p32/abs5/satz3: Aufteilung auf mehrere Einkunftsquellen: der Text nennt keinen Maßstab.
* @nicht-modelliert p32/abs5/satz4: die Zuordnung gilt nicht für die Umsatzsteuer: Abgrenzung ohne eigene Rechenregel.
* @nicht-modelliert p32/abs4/z2/satz3: Die Regeln zur Anrechnung gelten sinngemäß für die Entlastung an der Quelle: Die Entlastung an der Quelle ist im Modell nicht abgebildet.
* @nicht-modelliert p32/abs4/s1: Begriffsbestimmung: Zentralverwahrer sind juristische Personen nach der Verordnung (EU) Nr. 909/2014; Verweis auf Unionsrecht.

**Änderungen BGBl. I Nr. 129/2026:** § 32 Abs 4 Z 2 gilt „sinngemäß für die Entlastung von Kapitalertragsteuern an der Quelle“ (seit 29. Dezember 2026). § 32 Abs 5 (Photovoltaik, ab der Veranlagung 2027, `NOR40282711`, § 124b Z 508): „Einkünfte aus dem Betrieb einer Photovoltaikanlage, die in einem engen Zusammenhang mit einer anderen Einkunftsquelle betrieben wird, gelten in vollem Umfang als Einkünfte aus dieser Einkunftsquelle.“ Satz 2: „Dies gilt nur, wenn der Betrieb der Photovoltaikanlage gegenüber der anderen Einkunftsquelle nachhaltig von untergeordneter Bedeutung ist.“ (beides `photovoltaikZurAnderenQuelle`). Satz 3 (Aufteilung bei engem Zusammenhang mit mehreren Einkunftsquellen) ist nicht modelliert: Er sagt weder, nach welchem Maßstab aufzuteilen ist, noch wie „diese“ und „untergeordnet“ sich auf die einzelnen Quellen beziehen. Ab 11. Oktober 2027 (`NOR40282712`, § 124b Z 507) ist der Record-Tag „der Tag, an dem die Anteile erstmals ohne Auszahlungsanspruch gehandelt werden“ (`recordTagNachFassung`). Nicht modelliert: Keine Betriebsaufgabe bei bestehenden Anlagen, keine Wirkung für die Umsatzsteuer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29, 32 EStG 1988 | `renten_grenzfall`, `z3_freigrenze`, `z3_ausgleich_nie_negativ`, `anrechnung_grenzfaelle`

namespace AustrianLawLean.EStG.SonstigeEinkuenfte

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## § 29: Sonstige Einkünfte -/

/-- Z 1 Satz 2 mit Strichen 1 bis 3 und Schlussteil Satz 1: Wiederkehrende Bezüge, die freiwillig, an
    eine gesetzlich unterhaltsberechtigte Person oder als Leistung aus einer Pensionszusatzversicherung
    (§ 108b, soweit eine Prämie nach § 108a bzw. § 108g in Anspruch genommen wurde, oder aus einer
    Überweisung einer BV-Kasse) gewährt werden, „sind nicht steuerpflichtig“. Ergebnis `true`: der Bezug
    ist aus diesem Grund nicht steuerpflichtig; `false` heißt nur, dass keiner der drei Gründe vorliegt.
    @key p29/z1/satz2, p29/z1/strich1, p29/z1/strich2, p29/z1/strich3, p29/z1/s1/satz1 -/
def bezugNichtSteuerpflichtig (freiwillig anUnterhaltsberechtigten pensionszusatzMitPraemieOderBvKasse : Bool) :
    Bool :=
  freiwillig || anUnterhaltsberechtigten || pensionszusatzMitPraemieOderBvKasse

/-- Z 1 Schlussteil Satz 2: Werden wiederkehrende Bezüge als angemessene Gegenleistung für die
    Übertragung von Wirtschaftsgütern geleistet, sind sie nur insoweit steuerpflichtig, als die
    Summe der vereinnahmten Beträge (Renten, dauernde Lasten, Abfindungen, Einmalzahlungen) den Wert
    der Gegenleistung übersteigt (Cent). Der Wert der Gegenleistung ist bei einer Gegenleistung, die nicht
    in Geld besteht, der kapitalisierte Wert der Bezüge zuzüglich der Einmalzahlungen (Satz 3 und,
    für Renten aus Personen-Risikoversicherungen, Satz 4); den kapitalisierten Wert nach dem
    Bewertungsgesetz setzt der Aufrufer ein.
    @key p29/z1/s1/satz2, p29/z1/s1/satz3, p29/z1/s1/satz4 -/
def rentenSteuerpflichtigCent (summeVereinnahmtCent wertGegenleistungCent : Nat) : Nat :=
  summeVereinnahmtCent - wertGegenleistungCent

theorem renten_grenzfall :
    rentenSteuerpflichtigCent 10000 10000 = 0 ∧ rentenSteuerpflichtigCent 10001 10000 = 1 := by
  decide

/-- Z 1 Schlussteil Satz 5 mit Strichen 4 und 5: Ist ein aus Anlass der Übertragung eines Betriebes
    vereinbarter wiederkehrender Bezug keine angemessene Gegenleistung, sind die Renten oder
    dauernden Lasten nur dann steuerpflichtig, wenn sie keine Betriebseinnahmen darstellen und nicht
    so unangemessen hoch sind, dass der Zusammenhang mit der Übertragung wirtschaftlich bedeutungslos
    ist. Das zweite Merkmal ist unbestimmt (`Wertung`); fehlt das erste feststehend, ist das Ergebnis
    `nein`.
    @key p29/z1/s1/satz5, p29/z1/strich4, p29/z1/strich5 -/
def unangemessenerBezugSteuerpflichtig (keineBetriebseinnahmen : Bool)
    (zusammenhangNichtBedeutungslos : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool keineBetriebseinnahmen) zusammenhangNichtBedeutungslos

theorem betriebseinnahme_schlaegt_offen (w : Wertung) :
    unangemessenerBezugSteuerpflichtig false w = Wertung.nein := by
  simp [unangemessenerBezugSteuerpflichtig, Wertung.ofBool, Wertung.und]

/-- Z 3 Satz 2: Einkünfte aus Leistungen sind nicht steuerpflichtig, wenn sie im Kalenderjahr
    „höchstens 220 Euro“ betragen. Das ist eine Freigrenze, kein Freibetrag: Bei 220,01 Euro ist der
    ganze Betrag steuerpflichtig. Cent. Die Einkünfte sind Einnahmen abzüglich Werbungskosten
    (Satz 3: ein Überschuss der Werbungskosten kann nicht ausgeglichen werden, siehe
    `z3AusgleichsfaehigCent`).
    @key p29/z3/satz1, p29/z3/satz2 -/
def z3SteuerpflichtigCent (einkuenfteCent : Int) : Nat :=
  if einkuenfteCent ≤ 22000 then 0 else einkuenfteCent.toNat

/-- Z 3 Satz 3: Übersteigen die Werbungskosten die Einnahmen, darf der übersteigende Betrag bei der
    Ermittlung des Einkommens nicht ausgeglichen werden (§ 2 Abs 2): Ein Verlust aus solchen
    Leistungen wirkt nie mindernd (Cent).
    @key p29/z3/satz3 -/
def z3AusgleichsfaehigCent (einkuenfteCent : Int) : Int :=
  if einkuenfteCent < 0 then 0 else (z3SteuerpflichtigCent einkuenfteCent : Int)

theorem z3_freigrenze :
    z3SteuerpflichtigCent 22000 = 0 ∧ z3SteuerpflichtigCent 22001 = 22001 ∧
    z3SteuerpflichtigCent (-5000) = 0 := by
  decide

theorem z3_verlust_nie_ausgleichsfaehig (e : Int) (h : e < 0) : z3AusgleichsfaehigCent e = 0 := by
  simp [z3AusgleichsfaehigCent, h]

theorem z3_ausgleich_nie_negativ (e : Int) : 0 ≤ z3AusgleichsfaehigCent e := by
  unfold z3AusgleichsfaehigCent
  split <;> omega

/-! ## § 32 Abs 4: Dividenden über Zentralverwahrer, Record-Tag -/

/-- Abs 4 Z 1 Satz 2 (Record-Tag): „der erste Handelstag nach dem Tag, an dem die Anteile erstmals
    ohne Auszahlungsanspruch gehandelt werden“. Der Aufrufer nennt diesen ersten Handelstag (der
    Handelskalender steht nicht im Gesetz).
    @key p32/abs4/satz1, p32/abs4/z1/satz2 -/
def recordTag (ersterHandelstagNachExTag : Datum) : Datum := ersterHandelstagNachExTag

/-- Abs 4 Z 1 Satz 1 und 3: Die Zurechnung setzt wirtschaftliches Eigentum am Ende des Record-Tages
    voraus; es liegt ab dem Zeitpunkt vor, zu dem die Anteile tatsächlich geliefert worden sind. Also
    genügt eine Lieferung bis einschließlich zum Record-Tag.
    @key p32/abs4/z1/satz1, p32/abs4/z1/satz3 -/
def wirtschaftlicherEigentuemerAmRecordTag (lieferung record : Datum) : Bool := Datum.le lieferung record

theorem eigentum_grenzfall :
    wirtschaftlicherEigentuemerAmRecordTag ⟨2026, 5, 20⟩ ⟨2026, 5, 20⟩ = true ∧
    wirtschaftlicherEigentuemerAmRecordTag ⟨2026, 5, 21⟩ ⟨2026, 5, 20⟩ = false := by
  decide

/-- Der Ausgang der Prüfung der Anrechnung der Kapitalertragsteuer. -/
inductive Anrechnung where
  /-- volle Anrechnung oder Rückerstattung -/
  | voll
  /-- nur insoweit, als die Übertragung zu keinem Steuervorteil führt (Satz 2) -/
  | nurOhneSteuervorteil
  /-- steht nicht fest, weil die Zeitnähe der Übertragung offen ist -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 4 Z 2: Bei zeitnahen Übertragungen zum Record-Tag setzt die volle Anrechnung oder
    Rückerstattung voraus, dass der Steuerpflichtige ein angemessenes wirtschaftliches Risiko trägt
    (lit a: mindestens 70 Prozent des Risikos aus einem sinkenden Wert, unter Berücksichtigung von
    Kurssicherungsgeschäften; die Eingabe ist der Anteil in Prozent nach Abzug der Absicherung) und
    während der Mindesthaltedauer (lit b: 45 Tage) ununterbrochen wirtschaftlicher Eigentümer ist
    (Eingabe: die längste ununterbrochene Haltedauer in Tagen innerhalb des Zeitraums von 45 Tagen vor
    bis 45 Tagen nach dem Record-Tag). Ansonsten nur insoweit, als die Übertragung zu keinem
    Steuervorteil führt. Lit c: Bis zu 20 000 Euro Einkünfte im Veranlagungszeitraum ist die
    Regelung nicht anzuwenden. Ob die Übertragung zeitnah ist, ist unbestimmt (`Wertung`); steht
    fest, dass sie es nicht ist, oder gilt lit c oder sind beide Voraussetzungen erfüllt, ist das
    Ergebnis `voll` auch bei offener Zeitnähe.
    @key p32/abs4/z2/satz1, p32/abs4/z2/satz4, p32/abs4/z2/lita, p32/abs4/z2/litb, p32/abs4/z2/litc -/
def anrechnung (zeitnah : Wertung) (einkuenfteCent risikoProzent haltetage : Nat) : Anrechnung :=
  if zeitnah = Wertung.nein then Anrechnung.voll
  else if einkuenfteCent ≤ 2000000 then Anrechnung.voll
  else if 70 ≤ risikoProzent ∧ 45 ≤ haltetage then Anrechnung.voll
  else if zeitnah = Wertung.ja then Anrechnung.nurOhneSteuervorteil
  else Anrechnung.offen

/-- Satz 2: Die Kapitalertragsteuer, die angerechnet oder rückerstattet werden kann, wenn die Übertragung
    einen Steuervorteil gebracht hat (Cent): der Steuerbetrag abzüglich des Steuervorteils.
    @key p32/abs4/z2/satz2 -/
def anrechenbarCent (kapitalertragsteuerCent steuervorteilCent : Nat) : Nat :=
  kapitalertragsteuerCent - steuervorteilCent

theorem anrechnung_grenzfaelle :
    anrechnung Wertung.ja 2000001 70 45 = Anrechnung.voll ∧
    anrechnung Wertung.ja 2000001 69 45 = Anrechnung.nurOhneSteuervorteil ∧
    anrechnung Wertung.ja 2000001 70 44 = Anrechnung.nurOhneSteuervorteil ∧
    anrechnung Wertung.ja 2000000 0 0 = Anrechnung.voll ∧
    anrechnung Wertung.offen 2000001 69 45 = Anrechnung.offen ∧
    anrechnung Wertung.offen 2000001 70 45 = Anrechnung.voll ∧
    anrechnung Wertung.nein 2000001 0 0 = Anrechnung.voll := by
  decide

/-! ## § 32 Abs 1 Z 3: Kapitalherabsetzung nach Kapitalerhöhung aus Gesellschaftsmitteln -/

/-- § 32 Abs 1 Z 3 Satz 1: Zu den Einkünften gehören „Rückzahlungen auf Grund einer Kapitalherabsetzung, die
    innerhalb von zehn Jahren nach einer Kapitalerhöhung aus Gesellschaftsmitteln (§ 3 Abs. 1 Z 29)
    erfolgt“. Lesart: Die Herabsetzung erfolgt nach der Erhöhung und spätestens an dem Tag, der zehn
    Jahre nach der Erhöhung liegt (mit der Klemmregel des 29. Februars aus `Grundlagen.Datum`).
    @key p32/abs1/z3/satz1 -/
def kapitalherabsetzungSteuerpflichtig (erhoehung herabsetzung : Datum) : Bool :=
  Datum.lt erhoehung herabsetzung && Datum.le herabsetzung (Datum.plusJahre erhoehung 10)

theorem kapitalherabsetzung_zehn_jahre :
    kapitalherabsetzungSteuerpflichtig ⟨2016, 5, 10⟩ ⟨2026, 5, 10⟩ = true ∧
    kapitalherabsetzungSteuerpflichtig ⟨2016, 5, 10⟩ ⟨2026, 5, 11⟩ = false ∧
    kapitalherabsetzungSteuerpflichtig ⟨2016, 5, 10⟩ ⟨2016, 5, 10⟩ = false ∧
    kapitalherabsetzungSteuerpflichtig ⟨2016, 5, 10⟩ ⟨2016, 5, 11⟩ = true ∧
    kapitalherabsetzungSteuerpflichtig ⟨2020, 2, 29⟩ ⟨2030, 2, 28⟩ = true ∧
    kapitalherabsetzungSteuerpflichtig ⟨2020, 2, 29⟩ ⟨2030, 3, 1⟩ = false ∧
    kapitalherabsetzungSteuerpflichtig ⟨2026, 5, 10⟩ ⟨2020, 5, 10⟩ = false := by
  decide

/-! ## Weitere Grenzfälle -/

/-- Z 1: Jeder der drei Gründe genügt allein; ohne Grund bleibt der Bezug steuerpflichtig. -/
theorem nicht_steuerpflichtig_je_grund :
    bezugNichtSteuerpflichtig true false false = true ∧ bezugNichtSteuerpflichtig false true false = true ∧
    bezugNichtSteuerpflichtig false false true = true ∧ bezugNichtSteuerpflichtig false false false = false := by
  decide

/-- Satz 2: Anrechenbar ist die Kapitalertragsteuer abzüglich des Steuervorteils. -/
theorem anrechenbar_beispiel :
    anrechenbarCent 1000 300 = 700 ∧ anrechenbarCent 300 1000 = 0 := by
  decide

/-! ## § 32 Abs 4 Z 1 ab 11. Oktober 2027 und § 32 Abs 5 ab 2027 (BGBl. I Nr. 129/2026) -/

/-- § 32 Abs 4 Z 1 Satz 2 in der Fassung ab 11. Oktober 2027 (§ 124b Z 507): Record-Tag ist „der Tag, an dem die
    Anteile erstmals ohne Auszahlungsanspruch gehandelt werden“ (`erstOhneAnspruch`), nicht mehr der erste
    Handelstag danach (`ersterHandelstagNachExTag`). Welche Fassung gilt, richtet sich nach `erstOhneAnspruch`
    (Lesart: ab dem Inkrafttreten für Handel ohne Anspruch ab diesem Tag).
    @key p32/abs4/z1/satz2 -/
def recordTagNachFassung (erstOhneAnspruch ersterHandelstagNachExTag : Datum) : Datum :=
  if Datum.lt erstOhneAnspruch ⟨2027, 10, 11⟩ then recordTag ersterHandelstagNachExTag else erstOhneAnspruch

theorem record_tag_grenze :
    recordTagNachFassung ⟨2027, 10, 8⟩ ⟨2027, 10, 11⟩ = ⟨2027, 10, 11⟩ ∧
    recordTagNachFassung ⟨2027, 10, 10⟩ ⟨2027, 10, 11⟩ = ⟨2027, 10, 11⟩ ∧
    recordTagNachFassung ⟨2027, 10, 11⟩ ⟨2027, 10, 12⟩ = ⟨2027, 10, 11⟩ := by decide

/-- § 32 Abs 5 Satz 1 und 2 (erstmals Veranlagung 2027, § 124b Z 508): Die Einkünfte aus einer Photovoltaikanlage
    gehören in vollem Umfang zu der anderen Einkunftsquelle, wenn sie in engem Zusammenhang mit ihr betrieben wird
    und ihr gegenüber nachhaltig von untergeordneter Bedeutung ist. Beides sind unbestimmte Begriffe (`Wertung`).
    `none` vor der Veranlagung 2027 (die Regel gibt es dort nicht). Mehrere Quellen: die Aufteilung regelt der
    Text nicht näher.
    @key p32/abs5/satz1, p32/abs5/satz2 -/
def photovoltaikZurAnderenQuelle (jahr : Nat) (engerZusammenhang untergeordnet : Wertung) : Option Wertung :=
  if jahr < 2027 then none else some (Wertung.und engerZusammenhang untergeordnet)

theorem photovoltaik_beispiele :
    photovoltaikZurAnderenQuelle 2026 .ja .ja = none ∧
    photovoltaikZurAnderenQuelle 2027 .ja .ja = some .ja ∧
    photovoltaikZurAnderenQuelle 2027 .ja .nein = some .nein ∧
    photovoltaikZurAnderenQuelle 2027 .nein .offen = some .nein ∧
    photovoltaikZurAnderenQuelle 2027 .ja .offen = some .offen := by decide

end AustrianLawLean.EStG.SonstigeEinkuenfte

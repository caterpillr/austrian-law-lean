import AustrianLawLean.GlBG.Guetter
import AustrianLawLean.GlBG.GueterRechtsfolgen
import AustrianLawLean.GlBG.Verfassung

/-!
# Fall 2.21: Wohnungsinserat, Lokal, Belästigung (fiktiver Fall)

Alle Personen und die Firma sind erfunden; es gibt keine Aktenzahlen. Der Fall folgt dem III. Teil des GlBG (Zugang zu Gütern und Dienstleistungen, einschließlich Wohnraum): Inserat (Fall A), Lokal (Fall B), Belästigung (Fall C), Klagsverband (Fall D).

## Sachverhalt

Die Talgrund Hausverwaltung GmbH (Talgrund) inseriert am Montag, dem 7. Dezember 2026, in einem Immobilienportal eine Mietwohnung mit dem Zusatz „nur Inländer“. Selma, eine Interessentin ohne österreichische Staatsangehörigkeit, meldet das Inserat der Gleichbehandlungsanwaltschaft, die bei der Bezirksverwaltungsbehörde die Bestrafung beantragt. Talgrund hat bisher noch nie ein Wohnungsinserat dieser Art geschaltet und beruft sich auf keinen besonderen Grund.

Jovan will am Freitag, dem 4. Dezember 2026, in ein Lokal, das jedem offensteht; die Wirtin lässt ihn wegen seiner ethnischen Zugehörigkeit nicht ein, andere Gäste ohne Frage. Jovan macht das glaubhaft; die Wirtin nennt keinen anderen Grund.

Am Donnerstag, dem 10. Dezember 2026, beschimpft ein Kellner dieses Lokals Mara vor anderen Gästen wegen ihrer ethnischen Zugehörigkeit: ein unerwünschtes Verhalten, das ihre Würde verletzt und ein feindseliges, demütigendes Umfeld schafft. Mara erleidet keinen Vermögensschaden.

Jovan will gegen die Wirtin klagen und sucht Unterstützung.

Ist das Inserat verboten, und was droht Talgrund? Was kann Jovan verlangen und was muss er beweisen? Was bekommt Mara mindestens und von wem, und bis wann muss sie klagen? Kann der Klagsverband mitmachen?

## Was der Fall zeigt

Der III. Teil verbietet die Diskriminierung beim Zugang zu Gütern und Dienstleistungen; die Rechtsfolgen sind teils beziffert, teils nicht, und eine Klagefrist nennt der Teil nicht.

* **Das Inserat hängt an der Staatsangehörigkeit (`selma_inserat`):** Ob „nur Inländer“ eine Anknüpfung an die ethnische Zugehörigkeit ist, nennt der Wortlaut nicht; solange die Wertung offen ist, bleibt auch die Sanktion offen, nicht „keine“. Gilt sie als ethnische Zugehörigkeit (so zwei Landesverwaltungsgerichte, nicht bindend; ein Landesgericht sagt 2025 zu einem anderen Sachverhalt, Wohnort, Geburtsort oder Staatsangehörigkeit begründeten allein noch keine ethnische Herkunft, siehe `GlBG.Guetter`), ist das Inserat ohne Ausnahme ein Verstoß (§ 36 GlBG); Talgrund wird beim ersten Verstoß auf Antrag ermahnt, bei weiteren mit Geldstrafe bis 360 Euro bestraft (§ 37 Abs 1). Ohne Antrag eines Berechtigten gibt es keine Strafe.
* **Das Lokal: verboten, aber kein Betrag (`jovan_lokal`):** Wer der Öffentlichkeit offensteht und wegen der ethnischen Zugehörigkeit weniger günstig behandelt, diskriminiert unmittelbar (§ 31 Abs 1, § 32 Abs 1). Die Ausnahme des § 33 gilt nur für das Geschlecht und rettet das Lokal nicht. Jovan hat Anspruch auf Ersatz des Vermögensschadens und Entschädigung (§ 38 Abs 1), aber das Gesetz nennt keinen Betrag; jeder verlangte Betrag bleibt „offen“, bis das Gericht ihn bemisst.
* **Glaubhaft machen genügt (`jovan_beweislast`):** Jovan muss die Diskriminierung nur glaubhaft machen (§ 38 Abs 3); gelingt der Wirtin kein Gegenbeweis, ist sie festgestellt, andernfalls nicht. Das „unverzichtbare Geschlecht“ des Arbeitslebens gibt es hier nicht.
* **Belästigung: mindestens 1 000 Euro vom Belästiger (`mara_belaestigung`):** Alle Stufen des § 35 Abs 1 sind bejaht; Mara hat gegen den Kellner Anspruch auf angemessenen, mindestens 1 000 Euro Schadenersatz, weil ihr Nachteil nicht nur in einer Vermögenseinbuße besteht (§ 38 Abs 2); 999,99 Euro genügen nicht. Ob daneben das Lokal haftet, regelt § 38 nicht.
* **Die Klagefrist steht nicht im Gesetz (`mara_frist`):** Für den III. Teil nennt das GlBG keine Frist; „rechtzeitig“ ist daher offen, nicht „ja“. Nach der **Lesart** der allgemeinen Verjährung (§ 1489 ABGB, drei Jahre) wäre die Klage bis zum 10. Dezember 2029 (Montag) rechtzeitig, der 11. Dezember ist zu spät; eine Entscheidung dazu wurde nicht gefunden. Antrag und Zustellung bei der Kommission hemmen die Frist; danach bleiben mindestens drei Monate (§ 38 Abs 4 und 5).
* **Klagsverband nur auf Verlangen (`jovan_klagsverband`):** Der Klagsverband kann dem Rechtsstreit nur auf Verlangen der betroffenen Person als Nebenintervenient beitreten (§ 62); das Gericht muss sich mit einem Gutachten der Gleichbehandlungskommission befassen (§ 61).
* **Die Verfassung liest mit, entscheidet aber nichts (`brueckenfall`):** Die ethnische Zugehörigkeit entspricht (Lesart) der „ethnischen Herkunft“ des BVG gegen rassische Diskriminierung; ein Sachverhalt, der nur das Merkmal und die Unterscheidung überträgt, bleibt offen und ist nie „erlaubt“. Die Verfassung bindet den Staat, das GlBG das Lokal und Talgrund.

## Verwendete Normen

RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: GlBG § 30 (`NOR40168772`), § 31 (`NOR40151383`), § 32 (`NOR40126093`), § 33 (`NOR40126094`), § 35 (`NOR40126096`), § 36 (`NOR40126097`), § 37 (`NOR40151396`), § 38 (`NOR40151385`), § 61 (`NOR40052941`), § 62 (`NOR40151389`); ABGB § 1489 (`NOR12019236`) für die Lesart der Frist; für die Brücke Art 7 B-VG, das BVG gegen rassische Diskriminierung und Art 14 EMRK (siehe `GlBG.Verfassung`).

## Nicht modelliert

* Ob eine Vermietung durch eine Hausverwaltung ins Privat- und Familienleben fällt (Annahme: nein), ob „nur Inländer“ als ethnische Zugehörigkeit gilt (Wertung, im Fall offen oder angenommen), die Höhe der Entschädigung nach § 38 Abs 1 und 7.
* Das Verwaltungsstrafverfahren und seine Verjährung, das Verfahren vor der Gleichbehandlungskommission und die Hemmung im Einzelnen (siehe `GlBG.GueterRechtsfolgen`), die Haftung des Lokals für den Kellner.
* Die Frage, ob die Verschiebung des Fristendes nach § 903 ABGB oder § 126 ZPO gilt: Die Beispieltage sind Werktage (10. Dezember 2029 Montag, 11. Dezember Dienstag), die Frage stellt sich nicht.
* Die Drittwirkung der Grundrechte zwischen Privaten.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.WohnungLokalBelaestigung

open Grundlagen.Wertung
open GlBG.Guetter (grundfall pruefe Anknuepfung Bereich)
open GlBG.GueterRechtsfolgen
open AVG.Fristen (kalender2026 tagNr)

/-- Talgrunds Inserat „nur Inländer“: alle Voraussetzungen des Geltungsbereichs und des Tatbestands sind angenommen, keine Ausnahme; ob die Staatsangehörigkeit als ethnische Zugehörigkeit gilt, ist die Wertung `w`. -/
def inserat (w : Wertung) : GlBG.Guetter.Sachverhalt :=
  { grundfall (.staatsangehoerigkeit w) .gueterDienstleistungenWohnraum with ausnahme := .keine }

/-- Teil A: Solange offen ist, ob die Staatsangehörigkeit als ethnische Zugehörigkeit gilt, ist auch die Sanktion offen; gilt sie so, wird Talgrund beim ersten Verstoß auf Antrag der Gleichbehandlungsanwaltschaft ermahnt,
    bei einem früheren Verstoß mit Geldstrafe bis 360 Euro bestraft; ohne Antrag eines Berechtigten nicht; gilt sie nicht so, gibt es keinen Verstoß. -/
theorem selma_inserat :
    inseratSanktion (pruefe (inserat .offen)) .nein .anwaltschaft .nein = .offen ∧
    inseratSanktion (pruefe (inserat .ja)) .nein .anwaltschaft .nein = .ermahnung ∧
    inseratSanktion (pruefe (inserat .ja)) .nein .anwaltschaft .ja = .geldstrafeBis 36000 ∧
    inseratSanktion (pruefe (inserat .ja)) .nein .andere .nein = .keine .keinAntrag ∧
    inseratSanktion (pruefe (inserat .nein)) .nein .anwaltschaft .nein = .keine .keinVerstoss := by
  decide

/-- Jovans Sachverhalt: unmittelbare Diskriminierung wegen der ethnischen Zugehörigkeit durch ein öffentlich zugängliches Lokal; keine Ausnahme. -/
def lokal : GlBG.Guetter.Sachverhalt :=
  { grundfall (.direkt .ethnischeZugehoerigkeit) .gueterDienstleistungenWohnraum with ausnahme := .keine }

/-- Teil B: Die Abweisung ist verboten; die Ausnahme des § 33 hilft bei der ethnischen Zugehörigkeit nicht; der Anspruch nach § 38 Abs 1 hat keinen Betrag, jeder verlangte Betrag bleibt offen. -/
theorem jovan_lokal :
    pruefe lokal = .verboten .unmittelbar ∧
    pruefe { lokal with ausnahme := .geschlechtergebunden .ja .ja } = .verboten .unmittelbar ∧
    Anspruchsgrundlage.verletzungGleichbehandlungsgebot.rahmen .ja = .nichtBeziffert ∧
    GlBG.Rechtsfolgen.imRahmen (Anspruchsgrundlage.verletzungGleichbehandlungsgebot.rahmen .ja) 30000 = .offen := by
  decide

/-- Teil B: Jovan macht die Diskriminierung glaubhaft: Gelingt der Wirtin der Gegenbeweis nicht, ist sie festgestellt; gelingt er, nicht; wird sie nicht glaubhaft gemacht, ist sie nicht festgestellt. Als Gegenbeweis
    kommen ein anderes Motiv oder ein Rechtfertigungsgrund in Betracht, nicht das „unverzichtbare Geschlecht“. -/
theorem jovan_beweislast :
    GlBG.Rechtsfolgen.beweislast .ja .nein = .festgestellt ∧ GlBG.Rechtsfolgen.beweislast .ja .ja = .nichtFestgestellt ∧
    GlBG.Rechtsfolgen.beweislast .nein .nein = .nichtFestgestellt ∧
    gegenbeweisZulaessig .unterschiedlicheBehandlung .anderesMotiv = true ∧ gegenbeweisZulaessig .unterschiedlicheBehandlung .rechtfertigungsgrund = true ∧
    gegenbeweisZulaessig .unterschiedlicheBehandlung .unverzichtbaresGeschlecht = false := by
  decide

/-- Maras Sachverhalt: Belästigung durch den Kellner, alle Stufen des § 35 Abs 1 bejaht. -/
def mara : Belaestigungsfall :=
  { form := .selbst, verhalten := .ja, wuerde := .ja, unerwuenscht := .ja, umfeld := .ja }

/-- Teil C: Die Belästigung liegt vor; der Nachteil besteht nicht nur in einer Vermögenseinbuße: mindestens 1 000 Euro (100 000 Cent) vom Belästiger, 999,99 Euro nicht; bei angemessenen 800 Euro gilt die
    Mindestsumme, bei 1 000,01 Euro der angemessene Betrag. Die Haftung des Lokals ist im Wortlaut nicht geregelt. -/
theorem mara_belaestigung :
    pruefeBelaestigung mara = .liegtVor .selbst ∧
    Anspruchsgrundlage.belaestigung.rahmen .ja = .mindestens 100000 ∧
    GlBG.Rechtsfolgen.imRahmen (Anspruchsgrundlage.belaestigung.rahmen .ja) 100000 = .ja ∧
    GlBG.Rechtsfolgen.imRahmen (Anspruchsgrundlage.belaestigung.rahmen .ja) 99999 = .nein ∧
    GlBG.Rechtsfolgen.entschaedigungBelaestigung 80000 = 100000 ∧ GlBG.Rechtsfolgen.entschaedigungBelaestigung 100001 = 100001 ∧
    Anspruchsgrundlage.belaestigung.schuldner = .belaestiger ∧ haftungAnbieter = .nichtGeregelt := by
  decide

/-- Teil C: Der III. Teil nennt keine Klagefrist: „rechtzeitig“ ist offen. Nach der Lesart des § 1489 ABGB (drei Jahre) ist die Klage bis zum 10. Dezember 2029 rechtzeitig, am 11. Dezember 2029 nicht mehr; nach
    der Zustellung eines Prüfungsergebnisses bleiben mindestens drei Monate. Ist der Anspruch auch auf Behinderung gestützt, ist die Klage nur nach der Schlichtung zulässig. -/
theorem mara_frist :
    rechtzeitig .abgb903 kalender2026 .imGesetzNichtGenannt ⟨2026, 12, 10⟩ (tagNr 2029 12 10) = .offen ∧
    rechtzeitig .abgb903 kalender2026 .allgemeineVerjaehrung ⟨2026, 12, 10⟩ (tagNr 2029 12 10) = .ja ∧
    rechtzeitig .abgb903 kalender2026 .allgemeineVerjaehrung ⟨2026, 12, 10⟩ (tagNr 2029 12 11) = .nein ∧
    restfristNachZustellung .allgemeineVerjaehrung = some (.monate 3) ∧
    klagbar .ja .nein = .nein ∧ klagbar .nein .nein = .ja := by
  decide

/-- Teil D: Der Klagsverband kann beitreten, wenn Jovan es verlangt, sonst nicht; das Gericht muss sich mit einem Gutachten der Kommission befassen und ein abweichendes Urteil begründen. -/
theorem jovan_klagsverband :
    klagsverbandKannBeitreten true .ja = .ja ∧ klagsverbandKannBeitreten false .ja = .nein ∧
    begruendungspflicht true .ja = { befassen := true, abweichungBegruenden := .ja } ∧
    begruendungspflicht false .ja = { befassen := false, abweichungBegruenden := .nein } := by
  decide

/-- Brücke: Die ethnische Zugehörigkeit des GlBG entspricht (Lesart) der ethnischen Herkunft des BVG; der übertragene Sachverhalt trägt nur das Merkmal und die Unterscheidung und bleibt beim „alleinigen Grund“ offen,
    nach Art 14 EMRK bei der Rechtfertigung (der Status steht seit AP 208 fest: ethnische Herkunft als Form der Rassendiskriminierung, `EMRK.Diskriminierung.Anknuepfung.ethnischeHerkunft`); nie „erlaubt“ oder „verboten“. -/
theorem brueckenfall :
    GlBG.Verfassung.bvgMerkmal .ethnischeZugehoerigkeit = some .ethnischeHerkunft ∧
    BVG.Gleichheit.pruefe (GlBG.Verfassung.bvgSachverhalt .ethnischeZugehoerigkeit true true .ja) = .offen .alleinigerGrund ∧
    EMRK.Diskriminierung.pruefe (GlBG.Verfassung.emrkSachverhalt .ethnischeZugehoerigkeit .ja true .ja) = .offen .rechtfertigung := by
  decide

end AustrianLawLean.Faelle.WohnungLokalBelaestigung

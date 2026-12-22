import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.HOG.Rente

/-!
# Antrag, Beginn, Mitwirkung, Anzeige und Ersatz (§§ 5, 7, 8, 9, 19a bis 19f HOG)

Fassung: RIS, Heimopferrentengesetz (Gesetzesnummer `20009898`), Abfrage vom 22. Dezember 2026.
§ 5 (`NOR40206248`), § 7 (`NOR40193696`), § 8 (`NOR40206249`), § 9 (`NOR40193698`), § 19a (`NOR40198276`), § 19c (`NOR40209788`), § 19d (`NOR40218034`), § 19e (`NOR40227592`), § 19f (`NOR40239089`), § 15 (`NOR40278014`),
§ 19b (`NOR40250787`), § 20 (`NOR40278015`), § 1 (`NOR40250784`); frühere Fassungen § 5 (`NOR40193694`, `NOR40206247`),
§ 8 (`NOR40193697`); BGBl. I Nr. 12/2023 kundgemacht am 24. Februar 2023. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich):
* **§ 5 Abs 1 HOG:** „Die Rentenleistung ist beim Entscheidungsträger zu beantragen. Wird sie innerhalb eines Jahres ab
  dem Inkrafttreten dieses Bundesgesetzes beantragt, gebührt sie bei Zutreffen der Voraussetzungen ab dem Inkrafttreten
  dieses Bundesgesetzes. Bei späterer Antragstellung ist die Rentenleistung mit dem auf die Antragstellung folgenden Monat
  zu erbringen. Diese Regelung gilt sinngemäß auch, wenn die in § 1 normierten Anfallszeitpunkte erst nach dem
  Inkrafttreten eintreten.“ Letzter Satz: „Die Leistung erlischt mit dem Ende des Monates, in dem das Opfer verstirbt.“
* **§ 5 Abs 1 HOG, Satz 5:** „Die Anspruchsvoraussetzungen sind vom Antragsteller durch Vorlage entsprechender Unterlagen zu
  belegen.“
* **§ 1 Abs 1 HOG** (Auszug): „[…] haben ab dem Zeitpunkt und für die Dauer der Zuerkennung einer Eigenpension, spätestens aber
  mit Beginn des Monats, der auf die Erreichung des Regelpensionsalters (§§ 253 und 617 Abs. 11 ASVG) folgt, Anspruch auf eine
  monatliche Rentenleistung nach diesem Bundesgesetz.“
* **§ 5 Abs 2 HOG:** „Wird der Antrag bei einer anderen Behörde, einem anderen Sozialversicherungsträger, einem Gericht
  oder einem Gemeindeamt eingebracht, so ist der Antrag unverzüglich an den zuständigen Entscheidungsträger
  weiterzuleiten und gilt als ursprünglich bei diesem eingebracht.“
* **§ 5 Abs 3 HOG:** „Antragsberechtigt gemäß Abs. 1 sind der Anspruchswerber selbst oder sein gesetzlicher Vertreter
  (§ 1034 ABGB), wenn er mit der Besorgung dieser Angelegenheit betraut worden ist. Überdies kann ein Antrag auf
  Zuerkennung der Leistung nach diesem Bundesgesetz auch durch Familienmitglieder oder Haushaltsangehörige ohne Nachweis
  der Bevollmächtigung gestellt werden, wenn kein Zweifel über Bestand und Umfang der Vertretungsbefugnis besteht.“
* **§ 5 Abs 4 und 5 HOG:** „Die Leistung kann abgelehnt werden, wenn und solange sich der Anspruchsberechtigte oder
  Anspruchswerber ohne triftigen Grund weigert, die zur Durchführung des Verfahrens unerlässlichen Angaben zu machen.“
  „Voraussetzung für eine bescheidmäßige Verfügung nach Abs. 4 ist jedoch, dass der Anspruchsberechtigte oder
  Anspruchswerber auf die Folgen seines Verhaltens nachweislich aufmerksam gemacht worden ist. Eine Nachzahlung für die
  Zeit der Ablehnung der Leistung hat zu unterbleiben.“
* **§ 5 Abs 7 HOG** (Auszug): „[…] hat auf Antrag von Personen, die kein Ansuchen auf eine Entschädigung […] mehr stellen
  können und deren Antrag nach diesem Bundesgesetz mangels Eigenpension, erreichtem Regelpensionsalters, eines
  Leistungsbezuges oder einer Angehörigeneigenschaft gemäß § 1 Abs. 3 abzulehnen wäre, durch Bescheid festzustellen, ob
  die übrigen Voraussetzungen nach diesem Bundesgesetz erfüllt sind. Im Falle eines negativen Ergebnisses hat zugleich
  eine Ablehnung des Rentenanspruches zu erfolgen.“
* **§ 7 Abs 3 HOG:** „Ergibt sich nachträglich, dass eine Leistung bescheidmäßig infolge eines wesentlichen Irrtums über
  den Sachverhalt oder eines offenkundigen Versehens zu Unrecht abgelehnt wurde, so ist mit Wirkung vom Tage der
  Auswirkung des Irrtums oder Versehens der gesetzliche Zustand herzustellen.“
* **§ 8 HOG** (Auszug): „[…] jede für die Rentenleistung maßgebende Änderung, insbesondere eine Zuerkennung eines Ersatzes
  des Verdienstentganges und einer einkommensabhängigen Zusatzleistung nach dem VOG oder einen Ruhensgrund, binnen vier
  Wochen dem zuständigen Entscheidungsträger anzuzeigen.“
* **§ 9 HOG:** „Wurden Leistungen zu Unrecht empfangen, so sind sie dem Entscheidungsträger zu ersetzen, wenn der
  Antragsteller oder sein Vertreter den Bezug durch bewusst unwahre Angaben oder bewusste Verschweigung wesentlicher
  Tatsachen herbeigeführt hat oder wenn das Opfer oder sein Vertreter erkennen musste, dass die Leistung nicht gebührte.“
* **§ 19a HOG:** „Abweichend von den Bestimmungen dieses Bundesgesetzes ist die Anpassung der Rentenleistung für das Jahr
  2018 mit dem Faktor 1,022 vorzunehmen.“
* **§§ 19c bis 19f HOG:** „Abweichend von den Bestimmungen dieses Bundesgesetzes ist die Anpassung der Rentenleistung für
  das Jahr 2019 mit dem Faktor 1,026 vorzunehmen.“ (§ 19c; §§ 19d, 19e, 19f gleichlautend für 2020: 1,036, 2021: 1,035,
  2022: 1,030.)
* **§ 15 Abs 4 HOG:** „Anträge nach diesem Bundesgesetz können auch direkt bei der Kommission eingebracht werden.“
* **§ 19b Abs 1 HOG:** „Bei Anträgen nach der neuen Rechtslage des § 1 Abs. 1, 2, 3 und 4 in der Fassung des
  Bundesgesetzes BGBl. I Nr. 49/2018 beginnt der einjährige Fristenlauf des § 5 Abs. 1 mit 1. Juli 2018. Verfahren, die
  aufgrund der bisherigen Rechtslage abweisend entschieden wurden, sind, sofern sich aus der nunmehrigen Rechtslage ein
  Anspruch erkennen lässt, von amtswegen vom ursprünglichen Entscheidungsträger neu zu entscheiden.“
* **§ 19b Abs 2 HOG:** „Werden Anträge auf Zuerkennung einer monatlichen Rentenleistung auf Grund des § 1 Abs. 3a
  innerhalb eines Jahres ab Kundmachung des BGBl. I Nr. 12/2023 eingebracht, ist die Leistung vom Zeitpunkt des
  Zutreffens der Voraussetzungen an, frühestens jedoch ab dem Zeitpunkt des Inkrafttretens zuzuerkennen.“
* **§ 20 Abs 2 HOG:** „Die übrigen Bestimmungen dieses Bundesgesetzes treten mit 1. Juli 2017 in Kraft.“ **§ 20 Abs 8**
  (Auszug): § 19b Abs. 1 bis 3 in der Fassung BGBl. I Nr. 12/2023 „treten mit 1. Jänner 2023 in Kraft“.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS). Justiz: die Entscheidungstexte zum Suchwort ‚Heimopferrente‘ (14 Treffer, alle 14
gelesen bzw. auf die §§ 5, 7, 8, 9, 19a, 19b durchsucht), die Rechtssätze zu ‚Heimopferrente‘ (9 Treffer) und zu den Normen
HOG §§ 5, 7, 8, 9 und 19b (je 0). VwGH: ‚Heimopferrentengesetz‘ (0 Treffer). VfGH: Entscheidungstexte zu ‚Heimopferrente‘
(4 Treffer). Die Rechtssätze mit Norm HOG (RS0143764, RS0133504, RS0133915, RS0133503) betreffen § 1.
* **OGH 19. 1. 2021, 10 ObS 148/20t**, beiläufig (die Stelle begründet, dass Träger und Gericht die Voraussetzungen selbst
  prüfen), ECLI:AT:OGH0002:2021:E130631: »Verletzt er seine Mitwirkungspflicht ohne triftigen Grund und trotz Mahnung, kann die Leistung gemäß § 5 Abs 4 und 5 HOG abgelehnt werden.«
  Eine Mahnung verlangt der Wortlaut nicht, Abs 5 verlangt den nachweislichen Hinweis (`ablehnung`). Die Entscheidung erwähnt
  auch § 19b (rückwirkende Ausweitung des Personenkreises), ebenfalls beiläufig.
* **OLG Wien 25. 2. 2026, 7 Rs 123/25x** (ECLI:AT:OLG0009:2026:0070RS00123.25X.0225.000) führt, der Literatur folgend und nicht
  entscheidungstragend zu Abs 7, an, wer in keine der gleichgestellten Gruppen falle, könne vor dem Pensionsalter einen Antrag
  auf Feststellung stellen, wenn er keinen Anspruch auf eine pauschalierte Entschädigung habe. Das Modell folgt dem Wortlaut
  (‚kein Ansuchen mehr stellen können‘, `keinAnsuchenMehr`); ob beides dasselbe meint, ist nicht entschieden.
* **VfGH 22. 9. 2021, G 209/2021** (Ablehnung der Behandlung eines Antrags gegen § 5 Abs 1 Satz 2 und 3), ECLI:AT:VFGH:2021:G209.2021:
  »Der Gesetzgeber überschreitet seinen Gestaltungsspielraum weder dadurch, dass er die Heimopferrente grundsätzlich erst ab Antragstellung gewährt«.
  Zum letzten Tag der Jahresfrist sagt der Beschluss nichts. Die übrigen VfGH-Texte betreffen § 1 bzw. § 5 Abs 6.
* **Fristrahmen der Jahresfrist** (nicht zum HOG): **VwGH 14. 12. 1995, 95/18/0786**: bei einer materiellrechtlichen Frist gilt
  nicht § 33 Abs 2 AVG, wohl aber Art 5 EuFrÜb (siehe `Grundlagen/Fristende.lean`, `endeAvgOderArt5`). Ob die Jahresfrist des
  § 5 Abs 1 materiellrechtlich oder verfahrensrechtlich ist, ist nicht entschieden; § 360b Abs 1 ASVG schließt für die
  Versicherungsträger in Leistungssachen die §§ 32 und 33 AVG nicht aus, das Bundesamt führt nach Art I EGVG das AVG. Beide Rahmen
  ergeben bei Jahresfristen dasselbe, außer am 24. Dezember und am Karfreitag (dort `offen`).

Zum letzten Tag der Jahresfrist, zu § 5 Abs 2 und 3, § 7 Abs 3 und §§ 8, 9, 19a wurde in den genannten Texten keine Aussage
gefunden.

**Analogie zu § 7 Abs 3:** § 101 ASVG nennt dieselben zwei Ursachen mit denselben Worten (für Geldleistungen der
Sozialversicherung). Dazu, nicht zum HOG, abgefragt am 22. Dezember 2026 nach der Norm § 101 ASVG (VwGH 122 Treffer, die
zehn jüngsten durchgesehen; Justiz 12 Treffer, zehn durchgesehen):
* **VwGH 30. 1. 2024, Ra 2023/08/0088** (Hinweis auf den Stammrechtssatz 96/08/0306): Ein Versehen kann auch ein Rechtsirrtum sein, aber
  ECLI:AT:VWGH:2024:RA2023080088.L01: »Ein offenkundiges Versehen liegt aber nur dann vor, wenn eine klare und eindeutige gesetzliche Bestimmung unrichtig ausgelegt wurde und dies redlicherweise nicht bestritten werden kann«.
  Das Ergebnis einer komplizierten rechtlichen Beurteilung genügt danach nicht. Das Modell lässt das offenkundige Versehen
  als Wertung offen (`herstellen`).
* **VwGH 13. 10. 2026, Ra 2026/08/0029** (ECLI:AT:VWGH:2026:RA2026080029.L01): § 101 ASVG gilt nur für Bescheide, nicht für
  Leistungsfeststellungen, die zuletzt von einem Gericht ergangen sind. Auch `herstellen` setzt eine Ablehnung durch
  Bescheid voraus.

## Befunde

* **Das erste Antragsjahr ab dem Inkrafttreten endet im Modell am Montag, 2. Juli 2018 (`erstes_jahr_2018`):** Der Jahrestag 1. Juli
  2018 war ein Sonntag; § 33 Abs 2 AVG wie Art 5 EuFrÜb verschieben das Ende auf den 2. Juli. Für Anträge nach der neuen
  Rechtslage (§ 19b Abs 1) läuft das Jahr erst ab dem 1. Juli 2018 und endet am 1. Juli 2019.
* **Die Stelle, bei der eingebracht wird, zählt (`gemeindeamt_wahrt_frist`):** Ein beim Gemeindeamt eingebrachter Antrag
  gilt mit diesem Tag; für eine nicht genannte Stelle sagt § 5 Abs 2 nichts.
* **Ohne nachweislichen Hinweis kein Ablehnungsbescheid (`ohne_hinweis_keine_ablehnung`)**, auch wenn offen ist, ob der
  Grund triftig ist.
* **2018 bis 2022 nennt das Gesetz eigene Faktoren (`betraege_2018_bis_2022`):** von 306,60 € bis 347,40 €.

## Lesarten

* **Jahresfrist (§ 5 Abs 1 Satz 2, § 19b):** Gezählt wird bis zum Jahrestag (§ 32 Abs 2 AVG, Art 4 Abs 2 EuFrÜb), dann wird nach
  § 33 Abs 2 AVG bzw. Art 5 EuFrÜb verschoben (`endeAvgOderArt5`). Gegenlesart ohne Verschiebung: Der 1. und 2. Juli 2018 wären
  verspätet. Endete das Jahr ‚ab‘ am Vortag des Jahrestages, gälte beim Inkrafttreten dasselbe (Samstag, 30. Juni 2018), beim
  Kundmachungsjahr wäre der 26. Februar 2024 verspätet.
* **Spätere Anfallszeitpunkte (§ 5 Abs 1 Satz 4):** Ob das Jahr dann ab dem Anfall oder ab einem anderen Tag läuft, sagt
  „sinngemäß“ nicht; der Fristbeginn ist eine Eingabe (`fristbeginn_entscheidet`).
* **Nicht vor dem Anfall:** Auch bei spätem Antrag beginnt die Rente nicht vor dem Anfallstag („bei Zutreffen der
  Voraussetzungen“, `nicht_vor_dem_anfall`).
* **Rentenkommission (§ 15 Abs 4):** Der Antrag „kann“ auch dort eingebracht werden; eine Regel wie § 5 Abs 2, dass er als beim
  Träger eingebracht gilt, steht nicht da. Das Modell lässt den Tag bei der Kommission zählen. Gegenlesart: Es zählt der Eingang
  beim Entscheidungsträger (`kommission_lesart`).
* **§ 5 Abs 7:** Maßgeblich ist der Tag des Antrags. Vor dem 15. August 2018 gibt es die Regel nicht (`nochKeineRegel`); ob ein
  früher gestellter, noch offener Antrag danach unter Abs 7 fällt, ist nicht geregelt.
* **Vier Wochen (§ 8):** 28 Tage ab dem Tag der Änderung, nicht erst ab der Kenntnis (`anzeige_ab_kenntnis`); ob ein
  freies Ende verschoben wird, ist offen.
* **Antrag beim Träger:** Welcher Tag bei Aufgabe zur Post zählt (§ 33 Abs 3 AVG, bei materiellrechtlicher Frist nicht
  anwendbar), prüft das Modell nicht.

## Nicht modelliert

* § 4 (Zuständigkeit bei mehreren Ansprüchen), § 6 und § 7 Abs 1 und 2 (Klage, Form und Inhalt der Bescheide),
  § 10 (Auszahlung), §§ 11 bis 14, § 15 Abs 1 bis 3, §§ 16 bis 18.
* § 5 Abs 1 Satz 5 (Belege); welcher Träger den Feststellungsbescheid nach Abs 7 erlässt.
* § 19b Abs 1 Satz 2 (amtswegige Neuentscheidung abgewiesener Verfahren) und Abs 3 (frühere Urteile; amtswegige
  Zuerkennung ab 1. Jänner 2023): Eingangsbedingungen mit festem Datum, keine eigene Funktion.
* § 20 Abs 5: § 5 Abs 3 erster Satz und § 8 lauteten bis 30. Juni 2018 anders (`NOR40193694`, `NOR40193697`: statt
  „gesetzlicher Vertreter (§ 1034 ABGB)“ stand dort der gesetzliche Vertreter oder der Sachwalter). Antragsrecht und Frist sind
  sonst gleich; `gesetzlicherVertreter` erfasst für diese Zeit auch den Sachwalter.
* Ob die Grundlage nach § 1 Abs 3 und 3a im Monat besteht: Eingabe (`Grundlage`).
* § 2 Abs 1 dritter Satz (Abzug von Übergenüssen von der Rentenleistung), der neben § 9 steht.
* Die Anpassung ab 2023 (Faktor des ASVG).
* § 9 Satz 2 („Bezüglich des Ersatzes und der Hereinbringung gelten die beim jeweiligen Entscheidungsträger anzuwendenden
  Bestimmungen“), also auch Verjährung, Raten und Nachsicht.
* Wer eine Änderung anzeigen muss und ob sie „maßgebend“ ist (§ 8).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 7 Abs 3, 8, 9, 19a bis 19f HOG | `antrag_im_ersten_jahr`, `gemeindeamt_wahrt_frist`, `ohne_hinweis_keine_ablehnung`

namespace AustrianLawLean.HOG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-! ## Antragsberechtigung (§ 5 Abs 3) -/

/-- Wer den Antrag stellt. -/
inductive Antragsteller where
  /-- Der Anspruchswerber selbst. -/
  | selbst
  /-- Der gesetzliche Vertreter; `betraut`: mit der Besorgung dieser Angelegenheit. Ist er zugleich Familienmitglied oder
  Haushaltsangehöriger, ohne betraut zu sein, bringt er nach Satz 2 als `angehoeriger` ein. -/
  | gesetzlicherVertreter (betraut : Bool)
  /-- Familienmitglied oder Haushaltsangehöriger ohne Nachweis der Vollmacht. -/
  | angehoeriger (zweifelAnVertretung : Wertung)
  /-- Eine dort nicht genannte Person (etwa ein bevollmächtigter Dritter). -/
  | andere
  deriving DecidableEq, Repr

/-- § 5 Abs 3 HOG. Für nicht genannte Personen regelt Abs 3 nichts (`offen`). -/
def antragsberechtigt : Antragsteller → Wertung
  | .selbst => .ja
  | .gesetzlicherVertreter b => Wertung.ofBool b
  | .angehoeriger z => Wertung.nicht z
  | .andere => .offen

/-- Ein Angehöriger ohne Vollmacht ist genau dann sicher antragsberechtigt, wenn kein Zweifel besteht (ausgewiesen: entfaltet
die Definition). -/
theorem angehoeriger_ja_gdw (z : Wertung) : antragsberechtigt (.angehoeriger z) = .ja ↔ z = .nein := by
  cases z <;> decide

example : antragsberechtigt .selbst = .ja ∧ antragsberechtigt (.gesetzlicherVertreter true) = .ja ∧
    antragsberechtigt (.gesetzlicherVertreter false) = .nein ∧ antragsberechtigt (.angehoeriger .nein) = .ja ∧
    antragsberechtigt .andere = .offen := by decide

/-! ## Die Stelle, bei der eingebracht wird (§ 5 Abs 2) -/

/-- Die Stelle, bei der der Antrag zuerst eingebracht wird. -/
inductive Stelle where
  | zustaendigerTraeger
  | andereBehoerde
  | andererSozialversicherungstraeger
  | gericht
  | gemeindeamt
  /-- Die Rentenkommission: Anträge „können auch direkt bei der Kommission eingebracht werden“ (§ 15 Abs 4). -/
  | rentenkommission
  /-- Eine weder in § 5 Abs 2 noch in § 15 Abs 4 genannte Stelle. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 5 Abs 2 und § 15 Abs 4 HOG: der Tag, mit dem der Antrag als eingebracht gilt. `eingebracht`: Tag bei der ersten
Stelle; `beimTraeger`: Tag, an dem er beim zuständigen Entscheidungsträger als beantragt gilt. Lesarten: Für den Träger
selbst ist das der Eingabetag (ob der Postlauf nach § 33 Abs 3 AVG einzurechnen ist, prüft das Modell nicht); bei der
Rentenkommission zählt der Tag des Einbringens dort. `none`: Die Stelle ist nicht genannt. -/
def antragstag : Stelle → (eingebracht beimTraeger : Datum) → Option Datum
  | .zustaendigerTraeger, _, t => some t
  | .sonstige, _, _ => none
  | _, e, _ => some e

/-- **Lesart zur Rentenkommission:** Am 29. Juni 2018 bei der Kommission eingebracht, am 9. Juli beim Träger: Im Modell zählt der
29. Juni, nach der Gegenlesart (Eingang beim Träger) wäre der 9. Juli zu spät. -/
theorem kommission_lesart :
    antragstag .rentenkommission ⟨2018, 6, 29⟩ ⟨2018, 7, 9⟩ = some ⟨2018, 6, 29⟩ ∧
    antragstag .zustaendigerTraeger ⟨2018, 6, 29⟩ ⟨2018, 7, 9⟩ = some ⟨2018, 7, 9⟩ := by decide

/-! ## Die Jahresfrist (§ 5 Abs 1 Satz 2, § 19b) -/

/-- Das Ende eines Jahres „ab“ `fristbeginn`: der Jahrestag, verschoben nach § 33 Abs 2 AVG oder Art 5 EuFrÜb (offen, wo die
beiden auseinandergehen; Lesarten, siehe Dateikopf). -/
def jahresfristEnde (fristbeginn : Datum) : Ende := endeAvgOderArt5 (Datum.plusJahre fristbeginn 1)

/-- Ist der Antrag am Tag `antrag` innerhalb des Jahres gestellt? -/
def imErstenJahr (fristbeginn antrag : Datum) : Wertung := (jahresfristEnde fristbeginn).rechtzeitig antrag.toTag

/-- Der erste Tag des Monats nach dem Monat von `d` (§ 5 Abs 1 Satz 3). -/
def folgemonat (d : Datum) : Datum :=
  if d.monat < 12 then ⟨d.jahr, d.monat + 1, 1⟩ else ⟨d.jahr + 1, 1, 1⟩

/-- Der spätere zweier Tage. -/
def spaeterer (a b : Datum) : Datum := if Datum.le a b then b else a

/-- Der Beginn der Leistung: ein Tag, oder offen zwischen dem Tag bei rechtzeitigem und dem bei spätem Antrag. -/
inductive Beginn where
  | am (tag : Datum)
  | offen (rechtzeitig spaet : Datum)
  deriving DecidableEq, Repr

/-- Beginn aus der Frage, ob der Antrag im Jahr liegt. -/
def beginnAus (anfall antrag : Datum) : Wertung → Beginn
  | .ja => .am anfall
  | .nein => .am (spaeterer anfall (folgemonat antrag))
  | .offen =>
    let spaet := spaeterer anfall (folgemonat antrag)
    if spaet = anfall then .am anfall else .offen anfall spaet

/-- Inkrafttreten (§ 20 Abs 2). -/
def inkrafttreten : Datum := ⟨2017, 7, 1⟩

/-- § 5 Abs 1 Satz 2 bis 4 HOG. `anfall`: Tag, ab dem die Voraussetzungen zutreffen (ein früherer Tag als der
1. Juli 2017 wirkt wie dieser);
`fristbeginn`: Tag, ab dem das Jahr läuft (1. Juli 2017; nach § 19b Abs 1 der 1. Juli 2018; bei Satz 4 siehe Lesarten). -/
def beginn (anfall fristbeginn antrag : Datum) : Beginn :=
  beginnAus (spaeterer inkrafttreten anfall) antrag (imErstenJahr fristbeginn antrag)
/-- Fristbeginn für die neue Rechtslage (§ 19b Abs 1). -/
def fristbeginnNeueRechtslage : Datum := ⟨2018, 7, 1⟩
/-- Inkrafttreten der Fassung BGBl. I Nr. 12/2023 (§ 20 Abs 8). -/
def inkrafttreten2023 : Datum := ⟨2023, 1, 1⟩
/-- Tag der Kundmachung des BGBl. I Nr. 12/2023. -/
def kundmachung2023 : Datum := ⟨2023, 2, 24⟩

/-- **Das erste Jahr, beide Seiten:** Der 2. Juli 2018 ist rechtzeitig, der 3. Juli verspätet. Beim Fristlauf nach § 19b Abs 1
liegt die Grenze beim 1. Juli 2019. Endet ein Jahr am 24. Dezember 2024, gehen AVG und EuFrÜb auseinander (bis 27. Dezember offen). -/
theorem antrag_im_ersten_jahr :
    imErstenJahr inkrafttreten ⟨2018, 7, 2⟩ = .ja ∧ imErstenJahr inkrafttreten ⟨2018, 7, 3⟩ = .nein ∧
    imErstenJahr fristbeginnNeueRechtslage ⟨2019, 7, 1⟩ = .ja ∧ imErstenJahr fristbeginnNeueRechtslage ⟨2019, 7, 2⟩ = .nein ∧
    imErstenJahr ⟨2023, 12, 24⟩ ⟨2024, 12, 24⟩ = .ja ∧ imErstenJahr ⟨2023, 12, 24⟩ ⟨2024, 12, 27⟩ = .offen ∧
    imErstenJahr ⟨2023, 12, 24⟩ ⟨2024, 12, 28⟩ = .nein := by decide +kernel

/-- **Jeder Tag:** Ab dem 1. Juli 2017 ist ein Antrag genau dann im ersten Jahr, wenn er nicht nach dem 2. Juli 2018 liegt, und
genau dann verspätet, wenn er nach dem 2. Juli 2018 liegt (nie offen). -/
theorem erstes_jahr_2018 (d : Datum) :
    (imErstenJahr inkrafttreten d = .ja ↔ d.toTag ≤ Datum.toTag ⟨2018, 7, 2⟩) ∧
    (imErstenJahr inkrafttreten d = .nein ↔ Datum.toTag ⟨2018, 7, 2⟩ < d.toTag) := by
  have h : jahresfristEnde inkrafttreten = .am (Datum.toTag ⟨2018, 7, 2⟩) := by decide +kernel
  unfold imErstenJahr
  rw [h]
  generalize Datum.toTag ⟨2018, 7, 2⟩ = b
  generalize d.toTag = n
  simp only [Ende.rechtzeitig]
  by_cases h1 : n ≤ b
  · have h2 : ¬ b < n := by omega
    simp [Wertung.ofBool, h1, h2]
  · have h2 : b < n := by omega
    simp [Wertung.ofBool, h1, h2]

/-- Die drei Ausgänge des Beginns für den Anfall beim Inkrafttreten. -/
example : beginn inkrafttreten inkrafttreten ⟨2018, 7, 2⟩ = .am ⟨2017, 7, 1⟩ ∧
    beginn inkrafttreten inkrafttreten ⟨2018, 7, 3⟩ = .am ⟨2018, 8, 1⟩ ∧
    beginn inkrafttreten ⟨2023, 12, 24⟩ ⟨2024, 12, 27⟩ = .offen ⟨2017, 7, 1⟩ ⟨2025, 1, 1⟩ := by decide +kernel

example : beginn ⟨2010, 1, 1⟩ inkrafttreten ⟨2018, 1, 15⟩ = .am ⟨2017, 7, 1⟩ := by decide +kernel

/-- **Nach der Frist** (ausgewiesen: entfaltet die Definition): Für jeden Anfall, Fristbeginn und Antrag, der sicher zu spät ist, beginnt die Leistung am späteren
von Anfall (nicht vor dem 1. Juli 2017) und Folgemonat des Antrags. -/
theorem beginn_nach_frist (anfall fristbeginn antrag : Datum) (h : imErstenJahr fristbeginn antrag = .nein) :
    beginn anfall fristbeginn antrag = .am (spaeterer (spaeterer inkrafttreten anfall) (folgemonat antrag)) := by
  simp [beginn, h, beginnAus]

example : beginn inkrafttreten inkrafttreten ⟨2020, 12, 15⟩ = .am ⟨2021, 1, 1⟩ :=
  beginn_nach_frist _ _ _ (by decide +kernel)

/-- **Lesart zum Fristbeginn (Satz 4):** Anfall am 1. März 2024, Antrag am 15. November 2024. Läuft das Jahr ab dem
Anfall, gebührt die Rente ab 1. März 2024; liefe es ab dem Inkrafttreten, erst ab 1. Dezember 2024. -/
theorem fristbeginn_entscheidet :
    beginn ⟨2024, 3, 1⟩ ⟨2024, 3, 1⟩ ⟨2024, 11, 15⟩ = .am ⟨2024, 3, 1⟩ ∧
    beginn ⟨2024, 3, 1⟩ inkrafttreten ⟨2024, 11, 15⟩ = .am ⟨2024, 12, 1⟩ := by decide +kernel

/-- **Gemeindeamt:** Am 29. Juni 2018 beim Gemeindeamt eingebracht, erst am 9. Juli beim Träger: Es zählt der 29. Juni
(Rente ab 1. Juli 2017). Wird als Stelle der Träger selbst angegeben, zählt der Tag `beimTraeger`; für eine nicht genannte
Stelle gibt das Modell keinen Tag. -/
theorem gemeindeamt_wahrt_frist :
    (antragstag .gemeindeamt ⟨2018, 6, 29⟩ ⟨2018, 7, 9⟩).map (beginn inkrafttreten inkrafttreten)
      = some (.am ⟨2017, 7, 1⟩) ∧
    (antragstag .zustaendigerTraeger ⟨2018, 6, 29⟩ ⟨2018, 7, 9⟩).map (beginn inkrafttreten inkrafttreten)
      = some (.am ⟨2018, 8, 1⟩) ∧
    antragstag .rentenkommission ⟨2018, 6, 29⟩ ⟨2018, 7, 9⟩ = some ⟨2018, 6, 29⟩ ∧
    antragstag .sonstige ⟨2018, 6, 29⟩ ⟨2018, 7, 9⟩ = none := by decide +kernel

/-- **Nicht vor dem Anfall:** Anfall am 1. Mai 2025, Jahr ab dem 1. Jänner 2023: Ein Antrag am 15. Juni 2024 ist verspätet, die
Rente beginnt trotzdem erst mit dem Anfall, nicht schon im Juli 2024. Auch bei offener Frist (Jahr ab 24. Dezember 2023, Antrag am
27. Dezember 2024) steht der Anfallstag fest. -/
theorem nicht_vor_dem_anfall :
    beginn ⟨2025, 5, 1⟩ ⟨2023, 1, 1⟩ ⟨2024, 6, 15⟩ = .am ⟨2025, 5, 1⟩ ∧
    beginn ⟨2025, 5, 1⟩ ⟨2023, 12, 24⟩ ⟨2024, 12, 27⟩ = .am ⟨2025, 5, 1⟩ := by decide +kernel

/-! ## Anträge nach § 1 Abs 3a (§ 19b Abs 2) -/

/-- § 19b Abs 2 HOG: Antrag auf Grund des § 1 Abs 3a. Im Jahr ab der Kundmachung (24. Februar 2023) gebührt die
Leistung ab dem Zutreffen, frühestens ab 1. Jänner 2023. Danach gilt § 5 Abs 1 mit dem `fristbeginn` des Falls
(Satz 4: für spätere Anfallszeitpunkte), ebenfalls nicht vor dem 1. Jänner 2023 (Lesart). -/
def beginnAbs3a (anfall fristbeginn antrag : Datum) : Beginn :=
  let ab := spaeterer inkrafttreten2023 anfall
  if imErstenJahr kundmachung2023 antrag = .ja then .am ab else beginn ab fristbeginn antrag

/-- **Anträge nach § 1 Abs 3a:** Anfall im Mai 2020, Fristbeginn nach § 5 der 1. Jänner 2023. Bis Montag, 26. Februar 2024 (der
24. war ein Samstag) ab 1. Jänner 2023, am 27. Februar 2024 erst ab dem Folgemonat. Ein späterer Anfall im Kundmachungsjahr
(1. Juni 2023) oder danach (1. Mai 2025) gibt den Anfallstag. -/
theorem abs3a_grenzen :
    beginnAbs3a ⟨2020, 5, 1⟩ inkrafttreten2023 ⟨2024, 2, 26⟩ = .am ⟨2023, 1, 1⟩ ∧
    beginnAbs3a ⟨2020, 5, 1⟩ inkrafttreten2023 ⟨2024, 2, 27⟩ = .am ⟨2024, 3, 1⟩ ∧
    beginnAbs3a ⟨2023, 6, 1⟩ inkrafttreten2023 ⟨2024, 1, 15⟩ = .am ⟨2023, 6, 1⟩ ∧
    beginnAbs3a ⟨2025, 5, 1⟩ ⟨2025, 5, 1⟩ ⟨2025, 6, 15⟩ = .am ⟨2025, 5, 1⟩ ∧
    beginnAbs3a ⟨2025, 5, 1⟩ inkrafttreten2023 ⟨2024, 6, 15⟩ = .am ⟨2025, 5, 1⟩ := by decide +kernel

/-! ## Mitwirkung (§ 5 Abs 4 und 5) -/

/-- Ergebnis zur Ablehnung mit Bescheid. -/
inductive Ablehnung where
  /-- Der Tatbestand des Abs 4 liegt nicht vor. -/
  | nichtNachAbs4
  /-- Die Leistung kann (Befugnis, keine Pflicht) mit Bescheid abgelehnt werden. -/
  | kannAbgelehntWerden
  /-- Es fehlt der nachweisliche Hinweis (Abs 5): kein Bescheid. -/
  | hinweisFehlt
  | offen
  deriving DecidableEq, Repr

/-- Der Tatbestand des Abs 4 nach der Weigerung. -/
def weigerungsAblehnung (hingewiesen : Bool) : Wertung → Ablehnung
  | .nein => .nichtNachAbs4
  | .ja => if hingewiesen then .kannAbgelehntWerden else .hinweisFehlt
  | .offen => if hingewiesen then .offen else .hinweisFehlt

/-- § 5 Abs 4 und 5 HOG. `weigert`: weigert sich (noch), Angaben zu machen; `unerlaesslich`: die Angaben sind zur
Durchführung unerlässlich; `triftigerGrund`; `hingewiesen`: nachweislich auf die Folgen aufmerksam gemacht. -/
def ablehnung (weigert : Bool) (unerlaesslich triftigerGrund : Wertung) (hingewiesen : Bool) : Ablehnung :=
  weigerungsAblehnung hingewiesen
    (Wertung.und (Wertung.ofBool weigert) (Wertung.und unerlaesslich (Wertung.nicht triftigerGrund)))

/-- **Ohne nachweislichen Hinweis kein Ablehnungsbescheid**, wie immer die Wertungen ausfallen. -/
theorem ohne_hinweis_keine_ablehnung (w : Bool) (u g : Wertung) : ablehnung w u g false ≠ .kannAbgelehntWerden := by
  cases w <;> cases u <;> cases g <;> decide

/-- Wer sich nicht (mehr) weigert, fällt nicht unter Abs 4 („wenn und solange“; ausgewiesen). -/
theorem ohne_weigerung (u g : Wertung) (h : Bool) : ablehnung false u g h = .nichtNachAbs4 := by
  cases u <;> cases g <;> cases h <;> decide

example : ablehnung true .ja .nein true = .kannAbgelehntWerden ∧ ablehnung true .ja .nein false = .hinweisFehlt ∧
    ablehnung true .ja .offen true = .offen ∧ ablehnung true .ja .offen false = .hinweisFehlt ∧ ablehnung true .ja .ja true = .nichtNachAbs4 := by decide

/-! ## Bezugsmonate (§ 1, § 5 Abs 1 letzter Satz, Abs 5 letzter Satz) -/

/-- Monate werden durchgezählt: `jahr * 12 + monat`. -/
def monat (d : Datum) : Nat := d.jahr * 12 + d.monat

/-- Wie lange die Grundlage nach § 1 reicht: Eigenpension, Leistungsbezug oder Angehörigeneigenschaft („für die Dauer“), oder das
erreichte Regelpensionsalter. -/
inductive Grundlage where
  /-- Sie besteht ohne Ende: Die Grundleistung läuft weiter oder das Regelpensionsalter ist erreicht. -/
  | besteht
  /-- `letzterMonat` (durchgezählt wie `monat`) ist der letzte Monat, für den sie besteht. Ob der Monat des Wegfalls noch zählt,
  entscheidet, wer die Eingabe macht (ist es unklar: `unbekannt`). -/
  | endetMit (letzterMonat : Nat)
  /-- Nicht bekannt, ob sie noch besteht. -/
  | unbekannt
  deriving DecidableEq, Repr

/-- Gebührt für den Monat `m` Rente nach dem Zeitrahmen? Ab dem Beginnmonat, bis einschließlich des Sterbemonats, ohne die
Monate `abgelehnt`, für die nach Abs 4 abgelehnt war (keine Nachzahlung), und nur für die Dauer der `grundlage`. Das Ruhen
(`HOG.Rente.ruht`) kommt hinzu. -/
def imBezug (beginnMonat : Nat) (tod : Option Datum) (abgelehnt : List Nat) (grundlage : Grundlage) (m : Nat) : Wertung :=
  if decide (beginnMonat ≤ m) && tod.all (fun t => decide (m ≤ monat t)) && !abgelehnt.contains m then
    match grundlage with
    | .besteht => .ja
    | .endetMit l => Wertung.ofBool (decide (m ≤ l))
    | .unbekannt => .offen
  else .nein

/-- Aufeinanderfolgende Monate haben aufeinanderfolgende Zahlen, auch über den Jahreswechsel; der Beginnmonat selbst ist
schon ein Bezugsmonat, der Monat davor nicht. -/
example : monat ⟨2026, 1, 1⟩ + 1 = monat ⟨2026, 2, 1⟩ ∧ monat ⟨2025, 12, 31⟩ + 1 = monat ⟨2026, 1, 1⟩ ∧
    imBezug (monat ⟨2024, 3, 1⟩) none [] .besteht (monat ⟨2024, 3, 1⟩) = .ja ∧
    imBezug (monat ⟨2024, 3, 1⟩) none [] .besteht (monat ⟨2024, 2, 1⟩) = .nein := by decide

/-- **Sterbemonat:** Stirbt das Opfer im Jänner 2026, gebührt die Rente noch für Jänner, nicht für Februar. -/
theorem sterbemonat_noch : imBezug (monat ⟨2024, 1, 1⟩) (some ⟨2026, 1, 1⟩) [] .besteht (monat ⟨2026, 1, 1⟩) = .ja ∧
    imBezug (monat ⟨2024, 1, 1⟩) (some ⟨2026, 1, 31⟩) [] .besteht (monat ⟨2026, 2, 1⟩) = .nein := by decide

/-- **Dauer der Grundlage** (§ 1): Endet sie mit März 2025, gebührt für März noch, für April nicht mehr. -/
theorem grundlage_endet :
    imBezug (monat ⟨2024, 1, 1⟩) none [] (.endetMit (monat ⟨2025, 3, 1⟩)) (monat ⟨2025, 3, 1⟩) = .ja ∧
    imBezug (monat ⟨2024, 1, 1⟩) none [] (.endetMit (monat ⟨2025, 3, 1⟩)) (monat ⟨2025, 4, 1⟩) = .nein := by decide

/-- **Unbekannt heißt nicht ‚läuft weiter‘:** Ist die Dauer der Grundlage unbekannt, ist kein Monat sicher ein Bezugsmonat. -/
theorem unbekannt_nie_ja (b m : Nat) (tod : Option Datum) (l : List Nat) : imBezug b tod l .unbekannt m ≠ .ja := by
  unfold imBezug; split <;> simp

/-- Vor dem Beginn und bei unbekannter Grundlage: `nein` bleibt `nein`, sonst `offen`. -/
example : imBezug 10 none [] .unbekannt 9 = .nein ∧ imBezug 10 none [] .unbekannt 10 = .offen := by decide

/-- **Keine Nachzahlung:** Ein abgelehnter Monat ist nie ein Bezugsmonat (ausgewiesen: entfaltet die Definition). -/
theorem abgelehnt_bleibt (b m : Nat) (tod : Option Datum) (l : List Nat) (g : Grundlage) (h : l.contains m = true) :
    imBezug b tod l g m = .nein := by
  unfold imBezug; rw [h]; simp

example : imBezug 0 none [24300] .besteht 24300 = .nein := abgelehnt_bleibt 0 24300 none _ _ (by decide)

/-! ## Feststellungsbescheid (§ 5 Abs 7) -/

/-- Ergebnis eines Feststellungsverfahrens. -/
inductive Feststellung where
  /-- Die übrigen Voraussetzungen sind erfüllt; der später zuständige Träger ist daran gebunden. -/
  | positivBindend
  /-- Negatives Ergebnis, zugleich Ablehnung des Rentenanspruches. -/
  | negativMitAblehnung
  | offen
  /-- Antrag vor dem 15. August 2018: § 5 Abs 7 gab es noch nicht. -/
  | nochKeineRegel
  deriving DecidableEq, Repr

/-- § 5 Abs 7 wurde mit BGBl. I Nr. 49/2018 angefügt (Fassung `NOR40206248` ab 15. August 2018). -/
def abs7Ab : Datum := ⟨2018, 8, 15⟩

/-- § 5 Abs 7 HOG. `antragstag`: Tag des Antrags; `keinAnsuchenMehr`: kann kein Ansuchen auf Entschädigung mehr stellen;
`mangelsPensionAbzulehnen`: der Antrag wäre mangels Eigenpension, Regelpensionsalter, Leistungsbezug oder Angehörigeneigenschaft
abzulehnen. `none`: Abs 7 ist nicht einschlägig. -/
def feststellung (antragstag : Datum) (beantragt keinAnsuchenMehr mangelsPensionAbzulehnen : Bool) (uebrige : Wertung) :
    Option Feststellung :=
  if beantragt && keinAnsuchenMehr && mangelsPensionAbzulehnen then
    some (if Datum.le abs7Ab antragstag then
      match uebrige with | .ja => .positivBindend | .nein => .negativMitAblehnung | .offen => .offen
    else .nochKeineRegel)
  else none

/-- **Die Grenztage:** Am 14. August 2018 noch keine Regel, am 15. August 2018 gilt Abs 7. -/
theorem abs7_grenze : feststellung ⟨2018, 8, 14⟩ true true true .ja = some .nochKeineRegel ∧
    feststellung ⟨2018, 8, 15⟩ true true true .ja = some .positivBindend := by decide

example : feststellung abs7Ab true true true .nein = some .negativMitAblehnung ∧
    feststellung abs7Ab true true true .offen = some .offen ∧ feststellung abs7Ab false true true .ja = none ∧
    feststellung abs7Ab true false true .ja = none ∧ feststellung abs7Ab true true false .ja = none := by decide

/-! ## Herstellung des gesetzlichen Zustands (§ 7 Abs 3) -/

/-- Ergebnis nach § 7 Abs 3. -/
inductive Herstellung where
  /-- Der gesetzliche Zustand ist mit Wirkung von diesem Tag herzustellen. -/
  | abTag (tag : Datum)
  | offen
  deriving DecidableEq, Repr

/-- § 7 Abs 3 HOG für eine bescheidmäßig zu Unrecht abgelehnte Leistung. `auswirkung`: Tag der Auswirkung des Irrtums
oder Versehens; `wesentlicherIrrtum`: ein wesentlicher Irrtum über den Sachverhalt. Ein Rechtsirrtum
kann ein offenkundiges Versehen sein (VwGH zu § 101 ASVG, siehe Dateikopf). Der Text nennt zwei Ursachen; steht keine fest, ist das Ergebnis `offen`, nie „nein“. -/
def herstellen (wesentlicherIrrtum offenkundigesVersehen : Wertung) (auswirkung : Datum) : Herstellung :=
  match Wertung.oder wesentlicherIrrtum offenkundigesVersehen with
  | .ja => .abTag auswirkung
  | _ => .offen

/-- Liegt keine der beiden Ursachen vor, sagt das Modell nichts (ausgewiesen: entfaltet die Definition). -/
theorem herstellung_ohne_ursache (t : Datum) : herstellen .nein .nein t = .offen := rfl

example : herstellen .nein .ja ⟨2020, 3, 1⟩ = .abTag ⟨2020, 3, 1⟩ ∧
    herstellen .offen .nein ⟨2020, 3, 1⟩ = .offen := by decide

/-! ## Anzeigepflicht (§ 8) -/

/-- § 8 HOG: Ist die Anzeige am Tag `anzeige` binnen vier Wochen nach der Änderung? 28 Tage; ob ein auf einen freien Tag
fallendes Ende verschoben wird, ist offen (Lesarten). -/
def anzeigeRechtzeitig (aenderung anzeige : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (Datum.plusTage aenderung 28) anzeige

/-- **Grenzen:** Änderung am 1. Dezember 2026: der 29. Dezember ist rechtzeitig, der 30. nicht. Änderung am 27. November
2026: Das rechnerische Ende ist der 25. Dezember (Feiertag); bis dahin `ja`, am 28. Dezember `offen`, am 29. `nein`. -/
theorem anzeige_grenze_hog :
    anzeigeRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 29⟩ = .ja ∧ anzeigeRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 30⟩ = .nein ∧
    anzeigeRechtzeitig ⟨2026, 11, 27⟩ ⟨2026, 12, 25⟩ = .ja ∧ anzeigeRechtzeitig ⟨2026, 11, 27⟩ ⟨2026, 12, 28⟩ = .offen ∧
    anzeigeRechtzeitig ⟨2026, 11, 27⟩ ⟨2026, 12, 29⟩ = .nein := by decide +kernel

/-- **Lesart zum Fristbeginn:** Die Frist läuft im Modell ab dem Tag der Änderung. Ließe man sie erst ab der Kenntnis
laufen (hier 10. statt 1. Dezember 2026), wäre die Anzeige am 5. Jänner 2027 rechtzeitig. -/
theorem anzeige_ab_kenntnis :
    anzeigeRechtzeitig ⟨2026, 12, 1⟩ ⟨2027, 1, 5⟩ = .nein ∧ anzeigeRechtzeitig ⟨2026, 12, 10⟩ ⟨2027, 1, 5⟩ = .ja := by
  decide +kernel

/-! ## Ersatz zu Unrecht empfangener Leistungen (§ 9) -/

/-- § 9 Satz 1 HOG. `bewusst`: Antragsteller oder Vertreter hat den Bezug durch bewusst unwahre Angaben oder bewusste
Verschweigung wesentlicher Tatsachen herbeigeführt; `erkennenMusste`: Opfer oder Vertreter musste erkennen, dass die Leistung nicht gebührte.
`none`: Die Leistung wurde nicht zu Unrecht empfangen. -/
def ersatz (zuUnrecht bewusst : Bool) (erkennenMusste : Wertung) : Option Wertung :=
  if zuUnrecht then some (Wertung.oder (Wertung.ofBool bewusst) erkennenMusste) else none

/-- Mit bewusst unwahren Angaben ist der Ersatz `ja`, was immer das Erkennenmüssen ergibt (ausgewiesen). -/
theorem ersatz_bewusst (e : Wertung) : ersatz true true e = some .ja := by
  cases e <;> decide

/-- Ohne sie entscheidet allein das Erkennenmüssen (ausgewiesen). -/
theorem ersatz_nur_erkennen (e : Wertung) : ersatz true false e = some e := by
  cases e <;> decide

example : ersatz true true .nein = some .ja ∧ ersatz true false .nein = some .nein ∧ ersatz false true .ja = none :=
  ⟨ersatz_bewusst _, ersatz_nur_erkennen _, rfl⟩

/-! ## Abweichende Anpassungsfaktoren 2018 bis 2022 (§§ 19a, 19c bis 19f) -/

/-- Der Faktor in Tausendsteln, den das Gesetz selbst für ein Jahr nennt. `none`: kein abweichender Faktor in
§§ 19a bis 19f; dann gilt § 2 Abs 2 mit dem Faktor des ASVG (nicht in diesem Modell). -/
def abweichenderFaktor : Nat → Option Nat
  | 2018 => some 1022
  | 2019 => some 1026
  | 2020 => some 1036
  | 2021 => some 1035
  | 2022 => some 1030
  | _ => none

/-- Eine Anpassung: der gerundete Vorjahresbetrag (§ 2 Abs 2 Satz 3) mal Faktor, wieder auf 10 Cent gerundet. -/
def angepasst (vorjahr tausendstel : Nat) : Nat := Rente.rundeZehnCent (vorjahr * tausendstel / 1000)

/-- Die monatliche Rente in Cent für 2017 bis 2022; `none` für andere Jahre. -/
def betragCent : Nat → Option Nat
  | 2017 => some Rente.grundbetragCent
  | 2018 => (abweichenderFaktor 2018).map (angepasst Rente.grundbetragCent)
  | 2019 => (abweichenderFaktor 2019).bind fun f => (betragCent 2018).map (angepasst · f)
  | 2020 => (abweichenderFaktor 2020).bind fun f => (betragCent 2019).map (angepasst · f)
  | 2021 => (abweichenderFaktor 2021).bind fun f => (betragCent 2020).map (angepasst · f)
  | 2022 => (abweichenderFaktor 2022).bind fun f => (betragCent 2021).map (angepasst · f)
  | _ => none

/-- **Die Beträge 2018 bis 2022:** 306,60 €, 314,60 €, 325,90 €, 337,30 € und 347,40 €. -/
theorem betraege_2018_bis_2022 :
    betragCent 2017 = some 30000 ∧ betragCent 2018 = some 30660 ∧ betragCent 2019 = some 31460 ∧ betragCent 2020 = some 32590 ∧
    betragCent 2021 = some 33730 ∧ betragCent 2022 = some 34740 ∧ betragCent 2023 = none := by decide +kernel

/-- **Die Anpassungen bauen aufeinander auf** (§ 2 Abs 2 Satz 3): Der Faktor 2019 auf den Grundbetrag allein gäbe
307,80 € statt 314,60 €. -/
theorem kette_nicht_vom_grundbetrag : Rente.rentenCent 1026 1000 = 30780 ∧ betragCent 2019 ≠ some 30780 := by decide +kernel

end AustrianLawLean.HOG.Verfahren

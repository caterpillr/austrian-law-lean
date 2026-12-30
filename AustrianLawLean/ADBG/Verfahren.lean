import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ADBG.Uebergang

/-!
# Anti-Doping: Verfahren vor Rechtskommission und Schiedskommission (ADBG 2021 §§ 5 Abs 7, 7, 8, 10, 20, 21, 23; ADBG 2027 §§ 7, 8, 10, 18, 19, 21, 22)

Fassung: RIS, Anti-Doping-Bundesgesetz 2021 (Gesetzesnummer `20011421`), geltende Fassung am 30. Dezember 2026:
§ 5 (`NOR40271033`), § 7 (`NOR40229456`), § 8 (`NOR40271028`), § 10 (`NOR40229459`), § 20 (`NOR40229469`),
§ 21 (`NOR40229470`), § 23 (`NOR40229472`). Übergangsbestimmungen: § 36 Abs 2 (`NOR40229485`). RIS, CC BY 4.0.

§ 23 Abs 1 (Satz 1): „Gegen Entscheidungen gemäß § 20 können die Parteien gemäß Abs. 2 innerhalb von vier Wochen ab Zustellung deren Überprüfung durch die USK begehren.“

§ 23 Abs 7: „Bei einem bestätigten Verstoß gegen Anti-Doping-Regelungen sind die Kosten gemäß Abs. 6 um den in Abs. 5 bezeichneten, vorab geleisteten Betrag vermindert der betroffenen Person bis zu einem Höchstbetrag von 6.500 Euro zum Ersatz an die Unabhängige Dopingkontrolleinrichtung aufzuerlegen.“

## Geltungsbeginn

Das ADBG 2021 gilt seit 1. Jänner 2021 (§ 35 Abs 1) und tritt mit Ablauf des 31. Dezember 2026 außer Kraft; ab 1. Jänner 2027 gilt das ADBG 2027 (BGBl. I Nr. 132/2026, `ADBG/Uebergang`). Verfahren wegen Verstößen gegen das ADBG 2021 richten sich nach den Verfahrensbestimmungen zur Zeit des Verstoßes, außer das neue Recht ist günstiger (§ 36 Abs 2). Die Funktionen nehmen deshalb den Tag des Verstoßes (bei der Ausnahmegenehmigung den Tag des Antrags); vor 2021 ist das Ergebnis offen (dort gilt das ADBG 2007). Im Vergleich mit der Fassung vom 1. Juni 2021 unterscheiden sich in §§ 7, 8 und 10 nur die Bezeichnungen des Ministeriums; spätere Zwischenfassungen wurden nicht verglichen.

## Wortlaut des ADBG 2027 (Kundmachung, kursiv)

§ 21 Abs 1: *Gegen Entscheidungen gemäß Anti-Doping-Standard, jedenfalls gegen Entscheidungen gemäß § 18 Abs. 7 und § 19 Abs. 1 können die Parteien gemäß Abs. 2 innerhalb von 21 Tagen ab Zustellung deren Überprüfung durch die USK begehren.* Ebenso § 12 Abs 7 und § 19 Abs 1.

§ 18 Abs 4: Äußerung und Verzicht *innerhalb von zwei Wochen ab Einleitung des Anti-Doping-Verfahrens*.

§ 18 Abs 7: *Binnen acht Wochen ab Einbringung des Prüfantrages gemäß § 16 hat entweder eine schriftliche Entscheidung über die Einstellung bzw. den Ausgang des Anti-Doping-Verfahrens oder die Ausschreibung einer mündlichen Verhandlung zu erfolgen.*

§ 21 Abs 10 Z 2: über die Kosten *spätestens innerhalb einer Frist von acht Wochen ab Erhalt des Überprüfungsbegehrens*; Z 1: über die Ausnahmegenehmigung binnen zwei Wochen, *sofern keine der Parteien gemäß Abs. 2 eine längere Frist beantragt*.

§ 19 Abs 3 und § 21 Abs 14: Die Information über Entscheidungen erfolgt *nach individueller Abwägung der beteiligten Interessen*; bei besonders schutzbedürftigen Personen sowie Freizeitsportlerinnen und Freizeitsportlern *kann* sie *gemäß Anti-Doping-Standard unterbleiben*; ein *Offenlegungsinteresse kann bei Freizeitsportlerinnen und Freizeitsportlern bestehen* bei Verstößen nach *§ 1 Abs. 2 Z 7 bis 9 und 11*.

## ADBG 2021 gegen ADBG 2027

| Regel | ADBG 2021 | ADBG 2027 |
|---|---|---|
| Überprüfung (Entscheidung, Kosten, Ausnahmegenehmigung) | 4 Wochen | 21 Tage |
| Überprüfung eines Versäumnisses | 4 Wochen (§ 5 Abs 7) | nicht geregelt |
| Äußerung und Verzicht | 4 Wochen ab Einleitung | 2 Wochen ab Einleitung |
| erster Schritt der Rechtskommission | 6 Wochen ab Einleitung | 8 Wochen ab Einbringung des Prüfantrages |
| Höchstdauer Kostenentscheidung | 12 Wochen, länger vereinbar | 8 Wochen, Verlängerung durch die Schiedskommission |
| Kosten auf Antrag des Verbandes der betroffenen Person | § 23 Abs 8 Satz 2 | nicht mehr vorgesehen |
| Vorläufige Anhörung, Verbandsvertretung | § 20 Abs 6, § 7 Abs 4 | nicht mehr vorgesehen |
| Beschlussfähigkeit | Vorsitz und 1 oder 2 Mitglieder | halbe Mitgliederzahl bzw. ganzer Senat, nicht gerechnet |
| Offenlegung bei Freizeitsport | Pflicht (Z 3, 9 bis 11) | Interesse in der Abwägung (Z 7 bis 9, 11) |

## Annahmen (Lesarten)

* **Wochenfristen** werden in Tagen gerechnet (vier Wochen = 28 Tage ab dem Tag der Zustellung). Die Zustellung ist ein Datum.
* **Fristende an einem freien Tag:** Weder das Gesetz noch die in § 23 Abs 3 genannten Bestimmungen der ZPO regeln es für diese Fristen. Zwischen dem rechnerischen Tag und dem nach § 33 Abs 2 AVG verschobenen ist das Ergebnis offen (`Fristende.rechtzeitigMitOderOhneVerschiebung`).
* **Verzögerungen:** § 20 Abs 8 und § 23 Abs 4 sagen, dass von der Partei verursachte Verzögerungen in die Frist „einzurechnen“ sind. Nach dem Wortlaut verlängern sie die sechs Monate nicht.
* **Kostenbestimmung nach § 21 Abs 1:** Der Halbsatz „sofern die Kosten nicht gemäß § 10 Abs. 4 der betroffenen Person zum Ersatz auferlegt wurden“ wird nur auf den Bundes-Sportfachverband bezogen (vgl. § 23 Abs 11 Z 1 und 3).
* **Höchstbetrag:** Der Deckel des Abs 7 liegt auf dem Betrag, der nach Abzug des Vorschusses auferlegt wird.
* **Längere vereinbarte Frist (§ 23 Abs 10):** Nur eine längere Vereinbarung ändert die Höchstdauer.
* **Ausnahmegenehmigung über den Jahreswechsel:** Wurde der Antrag vor 2027 gestellt und die Entscheidung erst 2027 zugestellt, liegt zwischen dem 21. und dem 28. Tag offen; wer sicher sein will, hält die 21 Tage ein.
* **Günstigeres Recht (§ 36 Abs 2):** Ob der Günstigkeitsvergleich die einzelne Regel oder das ganze Gesetz meint, sagt der Text nicht. Zahlt nach dem alten Recht die betroffene Person und nach dem neuen der Verband, werden beide Beträge ausgewiesen.
* **Kostenbestimmung ab 2027:** § 19 Abs 1 und § 21 Abs 1 geben den Parteien das Begehren, § 21 Abs 11 Z 2 nennt als Parteien dieses Verfahrens nur Verband und Dopingkontrolleinrichtung; gerechnet ist das Begehrensrecht nach § 19 Abs 1 und § 21 Abs 1.

## Rechtsprechung

Gesucht am 30. Dezember 2026 im RIS: Justiz nach den Normen ADBG §§ 12, 20, 23, 24, 25 und nach Wörtern, VfGH, VwGH, BVwG und DSK nach ‚Anti-Doping‘; LVwG nicht. Zu den hier gerechneten Fristen und Beträgen wurde kein Rechtssatz gefunden.

* BVwG 30. 10. 2026, W108 2250401-1 (ECLI:AT:BVWG:2026:W108.2250401.1.00), nach EuGH 14. 7. 2026, C-474/24: Veröffentlichung mit Namen (siehe Spannungen).
* OGH 28. 9. 2011, 7 Ob 119/11t (RS0127360), und 18. 2. 2015, 3 Ob 157/14f (RS0130050), beide zum ADBG 2007: Dopingverfahren sind vereinsrechtliche Streitigkeiten; zum Rechtsweg nach der Schiedskommission. Nicht übertragen, das Modell rechnet den Rechtsweg nicht.
* VfGH 16. 12. 2025, G 164/2025: Antrag auf Aufhebung des ganzen Gesetzes zurückgewiesen; über den Inhalt sagt das nichts.

## Spannungen

### Veröffentlichung mit Namen: Abwägung auch außerhalb der gesetzlichen Ausnahmen

**Art:** Unionsrecht

**Wortlaut:** § 21 Abs 3 und § 23 Abs 14: „Bei besonders schutzbedürftigen Personen, Freizeitsportlerinnen und Freizeitsportlern sowie Personen, die durch die Bekanntgabe von Informationen oder sonstigen Hinweisen wesentlich an der Aufdeckung von potentiellen Anti-Doping-Verstößen beigetragen haben, kann diese Information unterbleiben.“ (`NOR40229470`, `NOR40229472`)

**Rechtsprechung:** EuGH 14. 7. 2026, C-474/24, wiedergegeben in BVwG 30. 10. 2026, W108 2250401-1 (ECLI:AT:BVWG:2026:W108.2250401.1.00): Eine solche Veröffentlichungspflicht steht Art. 5 Abs. 1 lit. a und c und Art. 6 Abs. 3 DSGVO nicht entgegen, »sofern diese Regelung es den Verantwortlichen ermöglicht, außerhalb dieser Ausnahmen vor einer solchen Veröffentlichung eine individuelle Abwägung der beteiligten Interessen vorzunehmen«.

**Modell:** Für Verstöße vor 2027 ist `informationDarfUnterbleiben` außerhalb der Ausnahmen offen, `informationDarfUnterbleibenWortlaut` nein (`information_abwaegung_c47424`). Das ADBG 2027 schreibt die Abwägung selbst vor. Das BVwG hat so zu § 5 Abs 6 Z 4 entschieden; die Anwendung auf § 21 Abs 3 und § 23 Abs 14 ist eine Lesart des Modells, die auf andere Personen als Sportler eine Analogie.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* „in diese Frist einzurechnen“ (§ 20 Abs 8, § 23 Abs 4) kann auch als Versehen für ‚nicht einzurechnen‘ verstanden werden; das Modell folgt dem Wortlaut.
* § 23 Abs 8 Satz 1 nennt nur ein Verfahren auf Antrag der Dopingkontrolleinrichtung, Abs 7 nennt keinen Antragsteller, spricht aber vom vorab geleisteten Betrag. Wer die Kosten trägt, wenn eine andere berechtigte Person den Antrag gestellt hat, ist nicht geregelt.

* § 23 Abs 10 Z 2 nennt für die Nichtgewährung der Ausnahmegenehmigung „§ 12 Abs. 7“, geregelt ist sie in § 12 Abs 6 (mutmaßlicher Verweisfehler); das Modell liest Abs 6.

## Befunde

* Ein Nein zum Unterbleiben der Namensnennung trägt der Wortlaut allein nicht: Außerhalb der Ausnahmen ist nach dem EuGH abzuwägen.
* Alle Überprüfungsbegehren, für die das Gesetz eine Frist nennt, haben ab Zustellung dieselbe Frist: vier Wochen für Verstöße bis 31. Dezember 2026, 21 Tage ab 2027 (`doping_ueberpruefung_frist_laenge`).
* Für das Verfahren vor der Schiedskommission werden der betroffenen Person bei bestätigtem Verstoß höchstens 6 500 Euro zusätzlich zum Vorschuss auferlegt (bei den Verfahren des § 23 Abs 10: 3 250 Euro). Die Kosten der Kontrolle, des Labors und der Rechtskommission (§ 10) fallen nicht darunter.
* Die Fristen für die Entscheidung der beiden Kommissionen haben im Gesetz keine genannte Rechtsfolge, wenn sie überschritten werden.

## Nicht modelliert

* § 4 Abs 3 (Ausschluss von der Bundes-Sportförderung).
* ADBG 2027: § 17 (einvernehmliche Beilegung), § 18 Abs 2 bis 3 und 5 (Parteien, Sicherungsmaßnahmen, Verhandlung), § 21 Abs 5 Satz 1 bis 4 und Abs 6 (Kosten), § 5 Abs 10 Z 3 (Veröffentlichung durch die Dopingkontrolleinrichtung). Die Verlängerung der Frist zur Kostenentscheidung ist Eingabe.
* § 23 Abs 1 Satz 2 (Prüfungsmaßstab), Abs 3 (sinngemäße Anwendung der ZPO, Verfahrensordnung, Öffentlichkeit), Abs 4 Satz 8 (Zivilrechtsweg), Abs 12 und 13 (Verfahrensordnung, Zustellung).
* Die Höhe der Einbringungsgebühr nach Tarifpost 2 GGG: Eingabe.
* Bestellung, Qualifikation und Funktionsgebühren der Mitglieder (§§ 7, 8).
* § 19 (einvernehmliche Beilegung): Nach Abs 4 gibt es dann keine Überprüfung nach § 23. `antragsberechtigt` setzt voraus, dass nicht so beigelegt wurde.
* § 23 Abs 5 Satz 1 und 4 (Vertretungskosten, Ersatz bei Zurückziehung).
* § 21 Abs 2 und 5 (Offenlegung der Kosten, Übermittlung von Mitteilungen).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 5 Abs 7, 7, 8, 10, 20, 21, 23 ADBG 2021 und §§ 18, 19, 21, 22 ADBG 2027: Fristen, Kosten, Beschlussfähigkeit, Veröffentlichung | `usk_ersatz_hoechstens`, `information_abwaegung_c47424`

namespace AustrianLawLean.ADBG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ADBG.Uebergang (neuesRecht)

/-- Beginn des Gesetzes (§ 35 Abs 1).
    @nicht-modelliert 20011421/p5/abs1: Aufgaben der Dopingkontrolleinrichtung, Unabhängigkeit: keine Rechenregel
    @nicht-modelliert 20011421/p5/abs2: Kommissionen und ihre Zusammensetzung: Organisation
    @nicht-modelliert 20011421/p5/abs3: Verschwiegenheit und Befangenheit
    @nicht-modelliert 20011421/p5/abs4: Lichtbildausweise
    @nicht-modelliert 20011421/p5/abs5: Trägergesellschaft
    @nicht-modelliert 20011421/p5/abs6: Information und Veröffentlichung durch die Dopingkontrolleinrichtung; auch Z 4 kennt ein Unterbleiben, nimmt aber anders als § 21 Abs 3 Hinweisgeber nicht aus
    @nicht-modelliert 20011421/p7/abs1: Unabhängigkeit und Aufgabe der Rechtskommission
    @nicht-modelliert 20011421/p7/abs2: Zusammensetzung und Qualifikation
    @nicht-modelliert 20011421/p7/abs5: Verfahrensordnung
    @nicht-modelliert 20011421/p7/abs6: Sachaufwand und Funktionsgebühr ohne Betrag
    @nicht-modelliert 20011421/p7/abs7: Einrichtung
    @nicht-modelliert 20011421/p7/abs8: Verweis auf den Datenschutz (§ 6)
    @nicht-modelliert 20011421/p8/abs1: Unabhängigkeit und Aufgabe der Schiedskommission
    @nicht-modelliert 20011421/p8/abs2: Zusammensetzung und Qualifikation
    @nicht-modelliert 20011421/p8/abs5: Sachaufwand und Entgelt ohne Betrag
    @nicht-modelliert 20011421/p8/abs6: Verweis auf den Datenschutz (§ 6)
    @nicht-modelliert 20011421/p10/abs1: Aufzählung der ersatzfähigen Kosten, Beträge nicht im Gesetz
    @nicht-modelliert 20011421/p10/abs4: Abtretung an die Dopingkontrolleinrichtung; als Eingabe `kostenAufBetroffene` in `antragsberechtigt`
    @nicht-modelliert 20011421/p20/abs1: Einleitung des Verfahrens und Information der Beteiligten
    @nicht-modelliert 20011421/p20/abs2: Parteien vor der Rechtskommission: in `antragsberechtigt` vorausgesetzt
    @nicht-modelliert 20011421/p20/abs3: Sicherungsmaßnahmen nach den Regeln des internationalen Verbandes, die nicht modelliert sind
    @nicht-modelliert 20011421/p21/abs2: Offenlegung der Kosten am Verfahrensende
    @nicht-modelliert 20011421/p21/abs4: Maßstab nach den Regeln des internationalen Verbandes
    @nicht-modelliert 20011421/p21/abs5: Übermittlung von Mitteilungen
    @nicht-modelliert 20011421/p23/abs3: sinngemäße Anwendung der ZPO, Öffentlichkeit, Verfahrensordnung
    @nicht-modelliert 20011421/p23/abs6: Kostenbestimmung und Offenlegung
    @nicht-modelliert 20011421/p23/abs12: Verfahrensordnung
    @nicht-modelliert 20011421/p23/abs13: Zustellung der Entscheidungen
    @nicht-modelliert 20011421/p7/abs3/satz1-5: Bestellung auf vier Jahre, Widerruf, Befangenheit: Organbestellung, die Amtsdauer wird nicht gerechnet
    @nicht-modelliert 20011421/p7/abs3/satz9: Bestellung auf vier Jahre, Widerruf, Befangenheit: Organbestellung, die Amtsdauer wird nicht gerechnet
    @nicht-modelliert 20011421/p8/abs3/satz1-5: Bestellung auf vier Jahre, Widerruf, Befangenheit: Organbestellung, die Amtsdauer wird nicht gerechnet
    @nicht-modelliert 20011421/p8/abs3/satz9: Bestellung auf vier Jahre, Widerruf, Befangenheit: Organbestellung, die Amtsdauer wird nicht gerechnet
    @nicht-modelliert 20011421/p7/abs4/satz2: Befangenheit der Verbandsvertretung
    @nicht-modelliert 20011421/p8/abs4/satz2: Befangenheit der Verbandsvertretung
    @nicht-modelliert 20011421/p10/abs2/satz1: Vorauszahlung der B-Probe und Labordokumentation, kein Betrag im Gesetz
    @nicht-modelliert 20011421/p20/abs5/satz2: Anberaumung und Leitung der Verhandlung: Organisation
    @nicht-modelliert 20011421/p20/abs5/satz3: Verhandlung ohne unentschuldigt ferne Partei: Befugnis ohne weitere Voraussetzung
    @nicht-modelliert 20011421/p20/abs5/satz4: Verfahrensrechte der Parteien (Beweise, Zeugen, Rechtsbeistand)
    @nicht-modelliert 20011421/p20/abs5/satz7: eigene Kosten der Parteien, ohne Betrag
    @nicht-modelliert 20011421/p20/abs5/satz8: Beiziehung durch die Rechtskommission; Kosten Teil der Verfahrenskosten (Eingabe `kosten`)
    @nicht-modelliert 20011421/p21/abs1/satz1: Pflicht der Rechtskommission, die Kosten zu bestimmen, ohne Folge
    @nicht-modelliert 20011421/p23/abs1/satz2: Prüfungsmaßstab der Schiedskommission
    @nicht-modelliert 20011421/p23/abs4/satz5: Schriftform und Begründung
    @nicht-modelliert 20011421/p23/abs4/satz8: Zivilrechtsweg, außerhalb dieses Gesetzes geregelt
    @nicht-modelliert 20011421/p23/abs5/satz1: eigene Kosten der Parteien, ohne Betrag
    @nicht-modelliert 20011421/p23/abs5/satz4: anteilige Kosten bei Zurückziehung, die Höhe legt die Schiedskommission fest, kein Betrag -/
def adbgInkraft : Datum := ⟨2021, 1, 1⟩

/-- Verstoß vor 2021: Die Verfahrensbestimmungen des ADBG 2007 können weiter gelten (§ 36 Abs 2). -/
def altesVerfahrensrecht (verstoss : Datum) : Bool := Datum.lt verstoss adbgInkraft

/-! ## Überprüfung durch die Unabhängige Schiedskommission -/

/-- Was die Schiedskommission überprüfen soll. -/
inductive Gegenstand where
  /-- Entscheidung der Rechtskommission (§ 23 Abs 1). -/
  | entscheidungOeadr
  /-- Kostenbestimmung der Rechtskommission (§ 21 Abs 1). -/
  | kostenbestimmung
  /-- Feststellung eines Kontroll- oder Meldepflichtversäumnisses (§ 5 Abs 7). -/
  | versaeumnis
  /-- Nur die Kosten eines Versäumnisses (§ 23 Abs 10 Z 1 letzter Halbsatz). -/
  | versaeumnisKosten
  /-- Keine medizinische Ausnahmegenehmigung (§ 12 Abs 6). -/
  | ausnahmegenehmigung
  deriving DecidableEq, Repr

/-- Wer die Überprüfung begehrt. -/
inductive Antragsteller where
  | betroffene
  | dopingkontrolleinrichtung
  /-- Nach den Regeln des internationalen Sportfachverbandes berechtigte Person (§ 23 Abs 2 Z 3). -/
  | fachverbandBerechtigte
  | bundesSportfachverband
  /-- Welt-Anti-Doping-Agentur (Partei nach § 21 Abs 2 Z 3 ADBG 2027). -/
  | wada
  deriving DecidableEq, Repr

/-- @key 20011421/p23/abs1/satz1
    @key p23/abs2
    @key p23/abs11
    @key p5/abs7
    Wer darf die Überprüfung begehren? `massgeblich`: Tag des Verstoßes, bei der Ausnahmegenehmigung Tag des Antrags (bis 2026 §§ 5, 23 ADBG 2021, ab 2027 §§ 12 Abs 7, 19 Abs 1, 21 Abs 1 und 2 ADBG 2027). `kostenAufBetroffene`: Die Kosten wurden der betroffenen Person zum Ersatz auferlegt.
    Bei der Ausnahmegenehmigung ist vorausgesetzt, dass nicht der internationale Sportfachverband zuständig ist. Ab 2027 ist die Überprüfung eines Versäumnisses nicht geregelt (offen). -/
def antragsberechtigt (g : Gegenstand) (wer : Antragsteller) (massgeblich : Datum) (kostenAufBetroffene : Bool) : Wertung :=
  if Datum.lt massgeblich adbgInkraft then offen
  else if neuesRecht massgeblich then
    match g, wer with
    | .entscheidungOeadr, .bundesSportfachverband => nein
    | .entscheidungOeadr, _ => ja
    | .kostenbestimmung, .bundesSportfachverband => if kostenAufBetroffene then nein else ja
    | .kostenbestimmung, _ => ja
    | .versaeumnis, _ => offen
    | .versaeumnisKosten, _ => offen
    | .ausnahmegenehmigung, .betroffene => ja
    | .ausnahmegenehmigung, _ => nein
  else
    match g, wer with
    | .entscheidungOeadr, .betroffene => ja
    | .entscheidungOeadr, .dopingkontrolleinrichtung => ja
    | .entscheidungOeadr, .fachverbandBerechtigte => ja
    | .entscheidungOeadr, .bundesSportfachverband => nein
    | .entscheidungOeadr, .wada => offen
    | .kostenbestimmung, .betroffene => ja
    | .kostenbestimmung, .dopingkontrolleinrichtung => ja
    | .kostenbestimmung, .fachverbandBerechtigte => nein
    | .kostenbestimmung, .wada => offen
    | .kostenbestimmung, .bundesSportfachverband => if kostenAufBetroffene then nein else ja
    | .versaeumnis, .betroffene => ja
    | .versaeumnis, _ => nein
    | .versaeumnisKosten, .bundesSportfachverband => if kostenAufBetroffene then nein else ja
    | .versaeumnisKosten, _ => offen
    | .ausnahmegenehmigung, .betroffene => ja
    | .ausnahmegenehmigung, _ => nein

/-- Länge der Frist des Begehrens in Tagen. Bis 2026 vier Wochen, ab 2027 21 Tage (§ 12 Abs 7, § 19 Abs 1, § 21 Abs 1 ADBG 2027). Für das bloße Kostenbegehren des Verbandes nennt § 5 Abs 7 keine Frist (`none`), ab 2027 für kein Versäumnis eine.
    @key p21/abs1/satz2
    @key p23/abs10 -/
def begehrensfristTage (g : Gegenstand) (massgeblich : Datum) : Option Nat :=
  match g with
  | .versaeumnisKosten => none
  | .versaeumnis => if neuesRecht massgeblich then none else some 28
  | _ => some (if neuesRecht massgeblich then 21 else 28)

/-- Ob das Begehren am Tag `tag` in der Frist liegt. `massgeblich`: Tag des Verstoßes, bei der Ausnahmegenehmigung Tag des Antrags. Ein Tag vor der Zustellung ist eine unstimmige Eingabe und gibt `offen`, ebenso ein Verstoß vor 2021.
    Antrag auf Ausnahmegenehmigung vor 2027, Zustellung ab 2027: bis Tag 21 und nach Tag 28 eindeutig, dazwischen offen. -/
def begehrenRechtzeitig (g : Gegenstand) (massgeblich zustellung tag : Datum) : Wertung :=
  if altesVerfahrensrecht massgeblich then offen
  else if Datum.lt tag zustellung then offen
  else match begehrensfristTage g massgeblich with
    | none => offen
    | some n =>
      let r := Fristende.rechtzeitigMitOderOhneVerschiebung (zustellung.plusTage n) tag
      if g = .ausnahmegenehmigung ∧ !neuesRecht massgeblich ∧ neuesRecht zustellung then
        if Fristende.rechtzeitigMitOderOhneVerschiebung (zustellung.plusTage 21) tag = r then r else offen
      else r

/-! ## Rechtsmittel: aufschiebende Wirkung, Öffentlichkeit, CAS -/

/-- @key p23/abs1/satz3
    Aufschiebende Wirkung hat ein Begehren nur, wenn die Schiedskommission sie festlegt (ebenso § 21 Abs 1 ADBG 2027). -/
def aufschiebendeWirkungVorhanden (begehrt uskFestgelegt : Bool) : Bool := begehrt && uskFestgelegt

/-- @key p20/abs5/satz5
    @key p20/abs5/satz6
    Öffentliche Verhandlung vor der Rechtskommission: nur auf Antrag und mit Zustimmung der betroffenen Person; die Rechtskommission kann die Öffentlichkeit trotzdem ausschließen, daher nie allein `ja`. Gleich in § 18 Abs 5 ADBG 2027. -/
def oeffentlichkeitNichtAusgeschlossen (antrag zustimmungBetroffene : Bool) : Wertung :=
  if antrag && zustimmungBetroffene then offen else nein

/-- @key p23/abs4/satz6
    Wer kann beim CAS gegen die Entscheidung der Schiedskommission berufen? Bis 2026 nennt § 23 Abs 4 die WADA und Verbände (im Übrigen offen), ab 2027 § 22 die Parteien des Verfahrens nach § 21 Abs 2. -/
def casBerufungBerechtigt (wer : Antragsteller) (verstoss : Datum) : Wertung :=
  if altesVerfahrensrecht verstoss then offen
  else match wer with
    | .wada => ja
    | .betroffene | .dopingkontrolleinrichtung | .fachverbandBerechtigte => if neuesRecht verstoss then ja else offen
    | .bundesSportfachverband => offen

/-- @key p23/abs4/satz7
    Unmittelbar vor dem CAS anfechtbar in Fällen mit Bezug zu einem internationalen Wettkampf oder bei internationalen Sportlerinnen und Sportlern (ebenso § 22 ADBG 2027); sonst sagt der Text nichts. -/
def casUnmittelbarZulaessig (internationalerWettkampf internationalerSportler : Bool) : Wertung :=
  if internationalerWettkampf || internationalerSportler then ja else offen

/-! ## Höchstdauer der Entscheidung (§ 20 Abs 8, § 23 Abs 4 und 10) -/

/-- @key p20/abs8/satz4
    Ab welchem Tag die Fristen der Rechtskommission laufen: ab der Einleitung, bei einer Erweiterung des Prüfantrages neu. -/
def fristbeginnOeadr (einleitung : Datum) (erweiterung : Option Datum) : Datum :=
  match erweiterung with
  | some d => d
  | none => einleitung

/-- Die beiden Kommissionen. -/
inductive Kommission where
  | rechtskommission
  | schiedskommission
  deriving DecidableEq, Repr

/-- @key p20/abs8/satz1
    @key p23/abs4/satz1
    Entscheidung oder Ausschreibung einer Verhandlung: bis 2026 binnen sechs Wochen ab Einleitung (Rechtskommission) oder Erhalt des Antrags (Schiedskommission); ab 2027 braucht die Rechtskommission binnen acht Wochen ab Einbringung des Prüfantrages (§ 18 Abs 7 ADBG 2027), die Schiedskommission weiter binnen sechs Wochen (§ 21 Abs 4). `beginn` ist der jeweilige Auslöser. -/
def ersterSchrittRechtzeitig (k : Kommission) (verstoss beginn tag : Datum) : Wertung :=
  if Datum.lt beginn adbgInkraft || altesVerfahrensrecht verstoss then offen
  else
    Fristende.rechtzeitigMitOderOhneVerschiebung
      (beginn.plusTage (if neuesRecht verstoss && k = .rechtskommission then 56 else 42)) tag

/-- @key p20/abs8/satz2
    @key p23/abs4/satz2
    Nach der mündlichen Verhandlung ist die Entscheidung binnen vier Wochen schriftlich und begründet zu erlassen. -/
def entscheidungNachVerhandlungRechtzeitig (verhandlungsende tag : Datum) : Wertung :=
  if Datum.lt verhandlungsende adbgInkraft then offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (verhandlungsende.plusTage 28) tag

/-- @key p20/abs8/satz3
    @key p23/abs4/satz3
    Abschluss binnen sechs Monaten (ADBG 2027: § 18 Abs 7, § 21 Abs 4). Die von der Partei verursachten Verzögerungen sind „in diese Frist einzurechnen“ und verlängern sie nach dem Wortlaut nicht; sie ändern das Ergebnis nicht. -/
def abschlussRechtzeitig (beginn tag : Datum) : Wertung :=
  if Datum.lt beginn adbgInkraft then offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (beginn.plusMonate 6) tag

/-- Höchstdauer der Entscheidung in den Angelegenheiten des § 23 Abs 10 bzw. (ab 2027) § 21 Abs 10 ADBG 2027, in Tagen. `massgeblich`: Tag des Verstoßes, bei der Ausnahmegenehmigung Tag des Antrags. `laengereTage`: bis 2026 eine vereinbarte Frist (nur eine längere zählt), ab 2027 bei den Kosten die von der Schiedskommission bewilligte Frist, bei der Ausnahmegenehmigung die von einer Partei beantragte längere Frist (dann ist keine Zahl bestimmt). `none`: keine Zahl.
    @key p23/abs10 -/
def uskHoechstdauerTage (g : Gegenstand) (massgeblich : Datum) (laengereTage : Option Nat) : Option Nat :=
  if neuesRecht massgeblich then
    match g with
    | .kostenbestimmung => some (max 56 (laengereTage.getD 0))
    | .ausnahmegenehmigung => if 14 < laengereTage.getD 0 then none else some 14
    | _ => none
  else
    let gesetzlich : Option Nat :=
      match g with
      | .versaeumnis | .versaeumnisKosten | .kostenbestimmung => some 84
      | .ausnahmegenehmigung => some 14
      | .entscheidungOeadr => none
    gesetzlich.map fun t => max t (laengereTage.getD 0)

/-! ## Kosten vor der Schiedskommission (§ 23 Abs 5 bis 9) -/

/-- @key p23/abs7
    @key p23/abs8/satz1
    @key p23/abs8/satz2
    @key p23/abs10
    Höchstbetrag des auferlegten Kostenersatzes in Cent: 6 500 Euro, in den Angelegenheiten des Abs 10 3 250 Euro. -/
def kostenhoechstbetrag : Gegenstand → Nat
  | .entscheidungOeadr => 650000
  | _ => 325000

/-- Streitwertstufe der Einbringungsgebühr, die vorab zu entrichten ist (Tarifpost 2 GGG), als Untergrenze und Obergrenze in Cent. Ab 2027 kein Verfahren über Versäumnisse (`none`).
    @key p23/abs5/satz2
    @key p23/abs10 -/
def streitwertstufe (g : Gegenstand) (massgeblich : Datum) : Option (Nat × Nat) :=
  match g with
  | .entscheidungOeadr => some (700000, 3500000)
  | .versaeumnis | .versaeumnisKosten => if neuesRecht massgeblich then none else some (350000, 700000)
  | _ => some (350000, 700000)

/-- Wie das Verfahren ausging und wer es eingeleitet hat. -/
structure Kostenfall where
  /-- Tag des Verstoßes (§ 36 Abs 2). -/
  verstoss : Datum
  /-- Tag der Kostenentscheidung (für den Günstigkeitsvergleich nach § 36 Abs 2 ADBG 2027). -/
  entscheidung : Datum
  gegenstand : Gegenstand
  antragVon : Antragsteller
  /-- Ob der Verstoß (oder die angefochtene Feststellung) bestätigt wurde. -/
  bestaetigt : Wertung
  /-- Kosten des Verfahrens nach § 23 Abs 6, in Cent. -/
  kosten : Nat
  /-- Vorab entrichtete Einbringungsgebühr, in Cent (beim reinen Kostenbegehren zahlt sie der Verband). -/
  vorschuss : Nat
  /-- Der Bundes-Sportfachverband beantragt unter Abtretung seines Ersatzanspruches, die Kosten der betroffenen Person aufzuerlegen (§ 23 Abs 8 Satz 2). -/
  verbandsantrag : Bool

/-- Wer die Kosten trägt. -/
inductive Kostentragung where
  /-- Zusätzlich zum Vorschuss der betroffenen Person auferlegt (Cent). -/
  | betroffene (cent : Nat)
  /-- Dem Bundes-Sportfachverband auferlegt (Cent). -/
  | fachverband (cent : Nat)
  /-- Nach dem alten Recht trägt die betroffene Person, nach dem günstigeren neuen der Verband; welches gilt, ist offen. -/
  | altOderNeu (betroffeneAlt fachverbandNeu : Nat)
  /-- Die Dopingkontrolleinrichtung erstattet die Verfahrenskosten zurück. -/
  | rueckerstattung
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- @key p23/abs5/satz3
    @key p23/abs7
    @key p23/abs8/satz1
    @key p23/abs9
    Die Kostenentscheidung nach dem Ausgang (§ 23 Abs 5 bis 9, ab 2027 § 21 Abs 5 bis 9 ADBG 2027). Ohne Verstoß werden die Kosten rückerstattet. Bei bestätigtem Verstoß zahlt die betroffene Person, die selbst den Antrag stellte, die um den Vorschuss verminderten Kosten bis zum Höchstbetrag; beim Antrag der Dopingkontrolleinrichtung zahlt sie der Bundes-Sportfachverband bis zum Höchstbetrag. Bis 2026 kann der Verband sie der betroffenen Person auferlegen lassen (§ 23 Abs 8 Satz 2), das ADBG 2027 kennt das nicht; bei Entscheidung ab 2027 über einen Verstoß davor werden beide ausgewiesen. Beim reinen Kostenbegehren des Verbandes ist die sinngemäße Anwendung offen; ab 2027 sind Versäumnisse nicht geregelt. -/
def kostentragung (f : Kostenfall) : Kostentragung :=
  if altesVerfahrensrecht f.verstoss then .offen
  else if neuesRecht f.verstoss && (f.gegenstand = .versaeumnis || f.gegenstand = .versaeumnisKosten) then .offen
  else match f.bestaetigt with
  | .nein => .rueckerstattung
  | .offen => .offen
  | .ja =>
    let c := min f.kosten (kostenhoechstbetrag f.gegenstand)
    match f.antragVon with
    | .betroffene => .betroffene (min (f.kosten - f.vorschuss) (kostenhoechstbetrag f.gegenstand))
    | .dopingkontrolleinrichtung =>
      if neuesRecht f.verstoss || !f.verbandsantrag then .fachverband c
      else if neuesRecht f.entscheidung then .altOderNeu c c
      else .betroffene c
    | .bundesSportfachverband => if f.gegenstand = .versaeumnisKosten then .offen else .nichtGeregelt
    | .fachverbandBerechtigte | .wada => .nichtGeregelt

/-! ## Kostenersatz an die Dopingkontrolleinrichtung (§ 10) -/

/-- @key p10/abs3
    Zahlung binnen vier Wochen nach Zahlungsaufforderung durch Bundes-Sportfachverband oder Organisation. -/
def kostenersatzRechtzeitig (aufforderung zahlung : Datum) : Wertung :=
  if Datum.lt aufforderung adbgInkraft then offen else
  Fristende.rechtzeitigMitOderOhneVerschiebung (aufforderung.plusTage 28) zahlung

/-- @key p10/abs2/satz2
    Die vorab entrichteten Kosten der B-Probe werden rückerstattet, wenn das Ergebnis nicht normabweichend ist. -/
def bProbeKostenRueck (normabweichend : Wertung) (entrichtet : Nat) : Option Nat :=
  match normabweichend with
  | .nein => some entrichtet
  | .ja => some 0
  | .offen => none

/-! ## Verfahren vor der Rechtskommission (§ 20) -/

/-- Lage für die mündliche Verhandlung nach § 20 Abs 4. -/
structure Verhandlungslage where
  /-- Die Partei hat eine mündliche Verhandlung beantragt. -/
  beantragt : Bool
  /-- Sie verweigert beharrlich die Mitwirkung. -/
  verweigert : Wertung
  /-- Sie bekämpft den Vorwurf oder die Folgen. -/
  bekaempft : Bool
  /-- Sie hat auf die mündliche Verhandlung verzichtet (§ 20 Abs 4 Z 2). -/
  verzichtet : Bool

/-- @key p20/abs4
    @key p20/abs5/satz1
    Darf die Verhandlung unterbleiben? Wer die Verhandlung beantragt hat, bekommt sie; die beharrliche Verweigerung erlaubt zwar das Unterbleiben, ob sie dem Antrag vorgeht, sagt der Text nicht (dann `offen`).
    Ohne Antrag darf sie unterbleiben, wenn die Partei den Vorwurf und die Folgen nicht bekämpft oder die Mitwirkung beharrlich verweigert.
    Hat sie verzichtet, bekämpft aber den Vorwurf, sagt der Text nicht, ob der Verzicht allein genügt (§ 20 Abs 5 Satz 1 verlangt die Verhandlung unbeschadet des Abs 4): offen. -/
def verhandlungDarfUnterbleiben (l : Verhandlungslage) : Wertung :=
  if l.beantragt then
    match l.verweigert with
    | .nein => nein
    | _ => offen
  else if l.bekaempft then
    if l.verzichtet && l.verweigert = .nein then offen else l.verweigert
  else ja

/-- @key p20/abs4/satz1
    Die Partei ist auf ihr Recht hinzuweisen, sich binnen vier Wochen ab Einleitung zu äußern und auf die Verhandlung zu verzichten, wenn sie noch keine Stellungnahme nach § 17 Abs 2 abgegeben hat.
    Ob eine Erklärung am Tag `tag` in der Frist liegt: bis 2026 vier Wochen, ab 2027 zwei Wochen ab Einleitung (§ 18 Abs 4 ADBG 2027). -/
def aeusserungRechtzeitig (verstoss einleitung tag : Datum) : Wertung :=
  if altesVerfahrensrecht verstoss then offen
  else if Datum.lt tag einleitung then offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (einleitung.plusTage (if neuesRecht verstoss then 14 else 28)) tag

/-- @key p20/abs6
    Vorläufige Anhörung zur Suspendierung: Die Rechtskommission „kann“ sie auf Antrag durchführen, wenn die Teilnahme am laufenden oder nächsten Wettkampf von der Entscheidung abhängt und nicht rechtzeitig mit einem Abschluss zu rechnen ist.
    `ja` heißt: die Befugnis besteht, nicht, dass angehört wird. Das ADBG 2027 kennt diese Anhörung nicht (ab 2027 offen). -/
def vorlaeufigeAnhoerungZulaessig (verstoss : Datum) (antrag wettkampfAbhaengig : Bool) (nichtRechtzeitig : Wertung) : Wertung :=
  if altesVerfahrensrecht verstoss || neuesRecht verstoss then offen
  else if antrag && wettkampfAbhaengig then nichtRechtzeitig else nein

/-- @key p20/abs7
    Unter Vortäuschung falscher Tatsachen oder rechtswidrig beschaffte Beweise dürfen für die Feststellung nicht herangezogen werden. -/
def beweisVerwertbarNichtAusgeschlossen (taeuschung rechtswidrig : Wertung) : Wertung :=
  (Wertung.oder taeuschung rechtswidrig).nicht

/-! ## Beschlussfähigkeit (§§ 7, 8) -/

/-- @key p7/abs3/satz6
    @key p8/abs3/satz6
    Beschlussfähig mit Vorsitz und mindestens einem (Rechtskommission) oder zwei (Schiedskommission) Mitgliedern. Das ADBG 2027 verlangt die halbe Mitgliederzahl, im Senat alle (§ 7 Abs 3 und 4, § 8 Abs 3); das ist mit diesen Eingaben nicht zu rechnen (offen). -/
def kommissionBeschlussfaehig (k : Kommission) (verstoss : Datum) (vorsitzAnwesend : Bool) (mitglieder : Nat) : Wertung :=
  if altesVerfahrensrecht verstoss || neuesRecht verstoss then offen
  else if vorsitzAnwesend &&
    (match k with
     | .rechtskommission => decide (1 ≤ mitglieder)
     | .schiedskommission => decide (2 ≤ mitglieder)) then ja else nein

/-- @key p7/abs3/satz7
    @key p8/abs3/satz7
    @key p23/abs4/satz4
    Entscheidung mit Stimmenmehrheit; bei Stimmengleichheit die Stimme des Vorsitzes. -/
def antragAngenommen (dafuer dagegen : Nat) (vorsitzDafuer : Bool) : Bool :=
  if dafuer = dagegen then vorsitzDafuer else decide (dagegen < dafuer)

/-- @key p7/abs3/satz8
    @key p8/abs3/satz8
    Umlaufverfahren: bei klarer Sachlage und ohne Widerspruch von Vorsitz oder Mitgliedern. -/
def umlaufZulaessig (klareSachlage : Wertung) (widerspruch : Bool) : Wertung :=
  if widerspruch then nein else klareSachlage

/-- @key p7/abs4/satz1
    @key p8/abs4/satz1
    Der Bundes-Sportfachverband kann binnen zwei Wochen ab Kenntnis des Prüfantrages eine Vertretung ohne Stimmrecht entsenden. Das ADBG 2027 sieht das nicht vor (ab 2027 offen). -/
def vertreterEntsendungRechtzeitig (verstoss kenntnis entsendung : Datum) : Wertung :=
  if Datum.lt kenntnis adbgInkraft || altesVerfahrensrecht verstoss || neuesRecht verstoss then offen else
  Fristende.rechtzeitigMitOderOhneVerschiebung (kenntnis.plusTage 14) entsendung

/-! ## Sätze -/

/-- Jede genannte Begehrensfrist ist bis 2026 vier Wochen, ab 2027 21 Tage lang. -/
theorem doping_ueberpruefung_frist_laenge (g : Gegenstand) (t : Datum) (n : Nat) (h : begehrensfristTage g t = some n) :
    n = if neuesRecht t then 21 else 28 := by
  unfold begehrensfristTage at h
  repeat' split at h
  all_goals simp_all

example : begehrensfristTage .entscheidungOeadr ⟨2026, 12, 31⟩ = some 28 ∧
    begehrensfristTage .entscheidungOeadr ⟨2027, 1, 1⟩ = some 21 ∧
    begehrensfristTage .kostenbestimmung ⟨2027, 1, 1⟩ = some 21 ∧
    begehrensfristTage .ausnahmegenehmigung ⟨2027, 1, 1⟩ = some 21 ∧
    begehrensfristTage .versaeumnis ⟨2026, 12, 31⟩ = some 28 ∧
    begehrensfristTage .versaeumnis ⟨2027, 1, 1⟩ = none ∧
    begehrensfristTage .versaeumnisKosten ⟨2026, 12, 31⟩ = none := by decide

/-- Der auferlegte Ersatz der betroffenen Person ist nie höher als der Höchstbetrag und nie höher als die Kosten. -/
theorem usk_ersatz_hoechstens (f : Kostenfall) (c : Nat) (h : kostentragung f = .betroffene c) :
    c ≤ kostenhoechstbetrag f.gegenstand ∧ c ≤ f.kosten := by
  unfold kostentragung at h
  repeat' split at h
  all_goals first
    | (cases h; done)
    | (cases h; exact ⟨Nat.min_le_right _ _, Nat.le_trans (Nat.min_le_left _ _) (by omega)⟩)

/-- Kosten 10 000 Euro, Vorschuss 700 Euro: auferlegt werden 6 500 Euro. -/
example : kostentragung ⟨⟨2027, 1, 1⟩, ⟨2027, 3, 1⟩, .entscheidungOeadr, .betroffene, ja, 1000000, 70000, false⟩ = .betroffene 650000 := by decide

/-- Kosten 7 200 Euro, Vorschuss 700 Euro: auferlegt werden 6 500 Euro, genau der Höchstbetrag; ein Cent weniger Kosten, ein Cent weniger. -/
example : kostentragung ⟨⟨2027, 1, 1⟩, ⟨2027, 3, 1⟩, .entscheidungOeadr, .betroffene, ja, 720000, 70000, false⟩ = .betroffene 650000 ∧
    kostentragung ⟨⟨2027, 1, 1⟩, ⟨2027, 3, 1⟩, .entscheidungOeadr, .betroffene, ja, 719999, 70000, false⟩ = .betroffene 649999 := by decide

/-- Antrag der Dopingkontrolleinrichtung und Verbandsantrag: bis 2026 zahlt die betroffene Person; bei Entscheidung ab 2027 beide ausgewiesen; Verstoß ab 2027 zahlt der Verband. -/
example : kostentragung ⟨⟨2026, 12, 31⟩, ⟨2026, 12, 31⟩, .entscheidungOeadr, .dopingkontrolleinrichtung, ja, 400000, 0, true⟩ = .betroffene 400000 ∧
    kostentragung ⟨⟨2026, 12, 31⟩, ⟨2027, 1, 1⟩, .entscheidungOeadr, .dopingkontrolleinrichtung, ja, 400000, 0, true⟩ = .altOderNeu 400000 400000 ∧
    kostentragung ⟨⟨2027, 1, 1⟩, ⟨2027, 3, 1⟩, .entscheidungOeadr, .dopingkontrolleinrichtung, ja, 700000, 0, true⟩ = .fachverband 650000 ∧
    kostentragung ⟨⟨2026, 1, 1⟩, ⟨2027, 3, 1⟩, .entscheidungOeadr, .dopingkontrolleinrichtung, ja, 700000, 0, false⟩ = .fachverband 650000 := by decide

/-- Kostenbegehren des Verbandes, Versäumnis ab 2027 und Antrag von WADA oder Verbandsberechtigten. -/
example : kostentragung ⟨⟨2026, 12, 31⟩, ⟨2027, 3, 1⟩, .versaeumnisKosten, .bundesSportfachverband, ja, 400000, 0, false⟩ = .offen ∧
    kostentragung ⟨⟨2027, 1, 1⟩, ⟨2027, 3, 1⟩, .versaeumnis, .betroffene, nein, 400000, 0, false⟩ = .offen ∧
    kostentragung ⟨⟨2027, 1, 1⟩, ⟨2027, 3, 1⟩, .entscheidungOeadr, .wada, ja, 400000, 0, false⟩ = .nichtGeregelt ∧
    kostentragung ⟨⟨2027, 1, 1⟩, ⟨2027, 3, 1⟩, .entscheidungOeadr, .bundesSportfachverband, ja, 400000, 0, false⟩ = .nichtGeregelt := by decide

/-- Verstoß am 31. Dezember 2020: offen. -/
example : kostentragung ⟨⟨2020, 12, 31⟩, ⟨2027, 3, 1⟩, .entscheidungOeadr, .betroffene, ja, 1000000, 70000, false⟩ = .offen := by decide

/-- Deckel bei der Ausnahmegenehmigung: 3 250 Euro. -/
example : kostentragung ⟨⟨2027, 1, 1⟩, ⟨2027, 3, 1⟩, .ausnahmegenehmigung, .dopingkontrolleinrichtung, ja, 400000, 0, false⟩ = .fachverband 325000 ∧
    kostentragung ⟨⟨2027, 1, 1⟩, ⟨2027, 3, 1⟩, .ausnahmegenehmigung, .betroffene, nein, 400000, 30000, false⟩ = .rueckerstattung ∧
    kostentragung ⟨⟨2027, 1, 1⟩, ⟨2027, 3, 1⟩, .ausnahmegenehmigung, .betroffene, offen, 400000, 30000, false⟩ = .offen ∧
    kostentragung ⟨⟨2027, 1, 1⟩, ⟨2027, 3, 1⟩, .entscheidungOeadr, .fachverbandBerechtigte, ja, 400000, 0, false⟩ = .nichtGeregelt := by decide

/-- Verstoß bis 2026, Zustellung am 1. März 2027 (Montag): der 29. März ist Ostermontag, also bis zum 30. März offen, am 31. März verspätet. -/
example : begehrenRechtzeitig .entscheidungOeadr ⟨2026, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = ja ∧
    begehrenRechtzeitig .entscheidungOeadr ⟨2026, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = offen ∧
    begehrenRechtzeitig .entscheidungOeadr ⟨2026, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = nein := by decide +kernel

/-- Zustellung am 3. März 2027 (Mittwoch): Verstoß 31. Dezember 2026, 28 Tage (31. März); Verstoß 1. Jänner 2027, 21 Tage (24. März). -/
example : begehrenRechtzeitig .entscheidungOeadr ⟨2026, 12, 31⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 31⟩ = ja ∧
    begehrenRechtzeitig .entscheidungOeadr ⟨2026, 12, 31⟩ ⟨2027, 3, 3⟩ ⟨2027, 4, 1⟩ = nein ∧
    begehrenRechtzeitig .entscheidungOeadr ⟨2027, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 24⟩ = ja ∧
    begehrenRechtzeitig .entscheidungOeadr ⟨2027, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 25⟩ = nein ∧
    begehrenRechtzeitig .kostenbestimmung ⟨2027, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 25⟩ = nein := by decide +kernel

/-- Ausnahmegenehmigung: Antrag 2026, Zustellung 3. März 2027: bis 24. März ja, dann offen, ab 1. April nein; Antrag 2027: 21 Tage. -/
example : begehrenRechtzeitig .ausnahmegenehmigung ⟨2026, 12, 31⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 24⟩ = ja ∧
    begehrenRechtzeitig .ausnahmegenehmigung ⟨2026, 12, 31⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 25⟩ = offen ∧
    begehrenRechtzeitig .ausnahmegenehmigung ⟨2026, 12, 31⟩ ⟨2027, 3, 3⟩ ⟨2027, 4, 1⟩ = nein ∧
    begehrenRechtzeitig .ausnahmegenehmigung ⟨2027, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 25⟩ = nein ∧
    begehrenRechtzeitig .ausnahmegenehmigung ⟨2026, 1, 1⟩ ⟨2026, 3, 3⟩ ⟨2026, 3, 31⟩ = ja := by decide +kernel

/-- Verstoß vor 2021 (31. Dezember 2020): offen; am 1. Jänner 2021 wird gerechnet. -/
example : begehrenRechtzeitig .entscheidungOeadr ⟨2020, 12, 31⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 4⟩ = offen ∧
    begehrenRechtzeitig .entscheidungOeadr ⟨2021, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 4⟩ = ja := by decide +kernel

/-- Vor der Zustellung, beim bloßen Kostenbegehren des Verbandes und beim Versäumnis ab 2027: offen. -/
example : begehrenRechtzeitig .entscheidungOeadr ⟨2026, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 2⟩ = offen ∧
    begehrenRechtzeitig .versaeumnisKosten ⟨2026, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 4⟩ = offen ∧
    begehrenRechtzeitig .versaeumnis ⟨2027, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 4⟩ = offen := by decide +kernel

example : antragsberechtigt .kostenbestimmung .bundesSportfachverband ⟨2026, 1, 1⟩ false = ja ∧
    antragsberechtigt .kostenbestimmung .bundesSportfachverband ⟨2026, 1, 1⟩ true = nein ∧
    antragsberechtigt .versaeumnisKosten .bundesSportfachverband ⟨2026, 1, 1⟩ false = ja ∧
    antragsberechtigt .versaeumnisKosten .betroffene ⟨2026, 1, 1⟩ false = offen ∧
    antragsberechtigt .entscheidungOeadr .fachverbandBerechtigte ⟨2026, 1, 1⟩ false = ja ∧
    antragsberechtigt .versaeumnis .dopingkontrolleinrichtung ⟨2026, 1, 1⟩ false = nein ∧
    antragsberechtigt .versaeumnis .betroffene ⟨2020, 12, 31⟩ false = offen := by decide

/-- Ab 2027 sind WADA und Verbandsberechtigte auch bei den Kosten dabei; beim Versäumnis ist nichts geregelt. -/
example : antragsberechtigt .kostenbestimmung .fachverbandBerechtigte ⟨2026, 12, 31⟩ false = nein ∧
    antragsberechtigt .kostenbestimmung .fachverbandBerechtigte ⟨2027, 1, 1⟩ false = ja ∧
    antragsberechtigt .entscheidungOeadr .wada ⟨2026, 12, 31⟩ false = offen ∧
    antragsberechtigt .entscheidungOeadr .wada ⟨2027, 1, 1⟩ false = ja ∧
    antragsberechtigt .versaeumnis .betroffene ⟨2027, 1, 1⟩ false = offen ∧
    antragsberechtigt .ausnahmegenehmigung .betroffene ⟨2027, 1, 1⟩ false = ja ∧
    antragsberechtigt .ausnahmegenehmigung .wada ⟨2027, 1, 1⟩ false = nein ∧
    antragsberechtigt .kostenbestimmung .bundesSportfachverband ⟨2027, 1, 1⟩ true = nein := by decide

/-- Höchstdauer der Schiedskommission: bis 2026 zwölf Wochen (Kosten) bzw. zwei Wochen (Ausnahme), ab 2027 acht Wochen bzw. zwei. -/
example : uskHoechstdauerTage .ausnahmegenehmigung ⟨2026, 12, 31⟩ none = some 14 ∧
    uskHoechstdauerTage .ausnahmegenehmigung ⟨2026, 12, 31⟩ (some 7) = some 14 ∧
    uskHoechstdauerTage .ausnahmegenehmigung ⟨2026, 12, 31⟩ (some 30) = some 30 ∧
    uskHoechstdauerTage .kostenbestimmung ⟨2026, 12, 31⟩ none = some 84 ∧
    uskHoechstdauerTage .kostenbestimmung ⟨2027, 1, 1⟩ none = some 56 ∧
    uskHoechstdauerTage .kostenbestimmung ⟨2027, 1, 1⟩ (some 70) = some 70 ∧
    uskHoechstdauerTage .ausnahmegenehmigung ⟨2027, 1, 1⟩ (some 14) = some 14 ∧
    uskHoechstdauerTage .ausnahmegenehmigung ⟨2027, 1, 1⟩ (some 15) = none ∧
    uskHoechstdauerTage .versaeumnis ⟨2027, 1, 1⟩ none = none ∧
    uskHoechstdauerTage .entscheidungOeadr ⟨2026, 12, 31⟩ none = none := by decide

/-- Beginn 1. März 2027: sechs Monate enden am 1. September 2027 (Mittwoch). -/
example : abschlussRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = ja ∧
    abschlussRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = nein := by decide +kernel

/-- Erweiterter Prüfantrag: die Sechswochenfrist läuft neu. -/
example : ersterSchrittRechtzeitig .rechtskommission ⟨2026, 12, 31⟩ (fristbeginnOeadr ⟨2027, 3, 3⟩ none) ⟨2027, 4, 14⟩ = ja ∧
    ersterSchrittRechtzeitig .rechtskommission ⟨2026, 12, 31⟩ (fristbeginnOeadr ⟨2027, 3, 3⟩ none) ⟨2027, 4, 15⟩ = nein ∧
    ersterSchrittRechtzeitig .rechtskommission ⟨2026, 12, 31⟩ (fristbeginnOeadr ⟨2027, 3, 3⟩ (some ⟨2027, 3, 10⟩)) ⟨2027, 4, 21⟩ = ja := by decide +kernel

/-- Verstoß ab 2027: die Rechtskommission hat acht Wochen ab Einbringung (28. April), die Schiedskommission sechs. -/
example : ersterSchrittRechtzeitig .rechtskommission ⟨2027, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 4, 28⟩ = ja ∧
    ersterSchrittRechtzeitig .rechtskommission ⟨2027, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 4, 29⟩ = nein ∧
    ersterSchrittRechtzeitig .schiedskommission ⟨2027, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 4, 15⟩ = nein ∧
    ersterSchrittRechtzeitig .rechtskommission ⟨2020, 12, 31⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 4⟩ = offen := by decide +kernel

example : entscheidungNachVerhandlungRechtzeitig ⟨2027, 6, 2⟩ ⟨2027, 6, 30⟩ = ja ∧
    entscheidungNachVerhandlungRechtzeitig ⟨2027, 6, 2⟩ ⟨2027, 7, 1⟩ = nein ∧
    kostenersatzRechtzeitig ⟨2027, 6, 2⟩ ⟨2027, 6, 30⟩ = ja ∧
    vertreterEntsendungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 6, 2⟩ ⟨2027, 6, 16⟩ = ja ∧
    vertreterEntsendungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 6, 2⟩ ⟨2027, 6, 17⟩ = nein ∧
    vertreterEntsendungRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 6, 2⟩ ⟨2027, 6, 16⟩ = offen := by decide +kernel

example : bProbeKostenRueck nein 30000 = some 30000 ∧ bProbeKostenRueck ja 30000 = some 0 ∧
    bProbeKostenRueck offen 30000 = none := by decide

example : verhandlungDarfUnterbleiben ⟨true, nein, false, false⟩ = nein ∧
    verhandlungDarfUnterbleiben ⟨true, ja, false, false⟩ = offen ∧
    verhandlungDarfUnterbleiben ⟨false, nein, true, false⟩ = nein ∧
    verhandlungDarfUnterbleiben ⟨false, ja, true, false⟩ = ja ∧
    verhandlungDarfUnterbleiben ⟨false, nein, false, false⟩ = ja ∧
    verhandlungDarfUnterbleiben ⟨false, nein, true, true⟩ = offen := by decide

example : aeusserungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 31⟩ = ja ∧
    aeusserungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 3, 3⟩ ⟨2027, 4, 1⟩ = nein ∧
    aeusserungRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 17⟩ = ja ∧
    aeusserungRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 18⟩ = nein ∧
    aeusserungRechtzeitig ⟨2020, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 4⟩ = offen := by decide +kernel

example : vorlaeufigeAnhoerungZulaessig ⟨2026, 12, 31⟩ true true ja = ja ∧ vorlaeufigeAnhoerungZulaessig ⟨2026, 12, 31⟩ false true ja = nein ∧
    vorlaeufigeAnhoerungZulaessig ⟨2026, 12, 31⟩ true false ja = nein ∧ vorlaeufigeAnhoerungZulaessig ⟨2027, 1, 1⟩ true true ja = offen ∧
    beweisVerwertbarNichtAusgeschlossen nein nein = ja ∧ beweisVerwertbarNichtAusgeschlossen ja nein = nein := by decide

example : kommissionBeschlussfaehig .rechtskommission ⟨2026, 12, 31⟩ true 1 = ja ∧
    kommissionBeschlussfaehig .rechtskommission ⟨2026, 12, 31⟩ true 0 = nein ∧
    kommissionBeschlussfaehig .rechtskommission ⟨2026, 12, 31⟩ false 5 = nein ∧
    kommissionBeschlussfaehig .schiedskommission ⟨2026, 12, 31⟩ true 1 = nein ∧
    kommissionBeschlussfaehig .schiedskommission ⟨2026, 12, 31⟩ true 2 = ja ∧
    kommissionBeschlussfaehig .rechtskommission ⟨2027, 1, 1⟩ true 1 = offen ∧
    antragAngenommen 2 2 true = true ∧ antragAngenommen 2 2 false = false ∧ antragAngenommen 3 2 false = true ∧
    umlaufZulaessig ja false = ja ∧ umlaufZulaessig ja true = nein := by decide

example : streitwertstufe .entscheidungOeadr ⟨2027, 1, 1⟩ = some (700000, 3500000) ∧
    streitwertstufe .versaeumnis ⟨2026, 12, 31⟩ = some (350000, 700000) ∧
    streitwertstufe .versaeumnis ⟨2027, 1, 1⟩ = none ∧
    streitwertstufe .kostenbestimmung ⟨2027, 1, 1⟩ = some (350000, 700000) := by decide

example : aufschiebendeWirkungVorhanden true false = false ∧ aufschiebendeWirkungVorhanden true true = true ∧
    aufschiebendeWirkungVorhanden false true = false ∧
    oeffentlichkeitNichtAusgeschlossen true true = offen ∧ oeffentlichkeitNichtAusgeschlossen true false = nein ∧
    oeffentlichkeitNichtAusgeschlossen false true = nein ∧
    casUnmittelbarZulaessig true false = ja ∧ casUnmittelbarZulaessig false true = ja ∧ casUnmittelbarZulaessig false false = offen := by decide

example : casBerufungBerechtigt .wada ⟨2026, 12, 31⟩ = ja ∧ casBerufungBerechtigt .betroffene ⟨2026, 12, 31⟩ = offen ∧
    casBerufungBerechtigt .betroffene ⟨2027, 1, 1⟩ = ja ∧ casBerufungBerechtigt .dopingkontrolleinrichtung ⟨2027, 1, 1⟩ = ja ∧
    casBerufungBerechtigt .bundesSportfachverband ⟨2027, 1, 1⟩ = offen ∧ casBerufungBerechtigt .wada ⟨2020, 1, 1⟩ = offen := by decide

/-! ## Veröffentlichung (§ 21 Abs 3, § 23 Abs 14) und Rückerstattung an die Verbände (§ 10 Abs 5) -/

/-- @key p21/abs3/satz1
    Die Rechtskommission informiert spätestens 20 Tage nach Rechtskraft des Erkenntnisses. -/
def informationRechtzeitig (verstoss rechtskraft tag : Datum) : Wertung :=
  if altesVerfahrensrecht verstoss || Datum.lt tag rechtskraft then offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (rechtskraft.plusTage 20) tag

/-- Die Ziffern des § 1 Abs 2, bei denen der Verstoß einer Freizeitsportlerin oder eines Freizeitsportlers offenzulegen ist (bis 2026) oder ein Offenlegungsinteresse besteht (ab 2027, in der neuen Zählung). -/
def offenlegungsZiffern (verstoss : Datum) : List Nat := if neuesRecht verstoss then [7, 8, 9, 11] else [3, 9, 10, 11]

/-- @key p21/abs3/satz2
    @key p21/abs3/satz3
    @key p23/abs14
    Darf die Information mit Namen nach dem Wortlaut unterbleiben? `ziffern`: die festgestellten Verstöße nach § 1 Abs 2 in der Zählung des Gesetzes zur Zeit des Verstoßes. Bis 2026: Trifft die Offenlegungspflicht für Freizeitsportler mit besonderer Schutzbedürftigkeit
    oder mit einem wesentlichen Beitrag zur Aufdeckung zusammen, ordnet der Text keinen Vorrang an (offen). Ab 2027 wägt das Gesetz im Einzelfall ab; das Unterbleiben ist eine Befugnis bei besonders Schutzbedürftigen und im Freizeitsport, ein Hinweisgeber ist nicht mehr genannt, das Offenlegungsinteresse ist nur eines in der Abwägung. -/
def informationDarfUnterbleibenWortlaut (verstoss : Datum) (schutzbeduerftig freizeitsport hinweisgeber : Bool) (ziffern : List Nat) : Wertung :=
  if altesVerfahrensrecht verstoss then offen
  else if neuesRecht verstoss then
    if freizeitsport && ziffern.any ((offenlegungsZiffern verstoss).contains ·) then offen
    else if schutzbeduerftig || freizeitsport then ja
    else offen
  else if freizeitsport && ziffern.any ((offenlegungsZiffern verstoss).contains ·) then
    if schutzbeduerftig || hinweisgeber then offen else nein
  else if schutzbeduerftig || freizeitsport || hinweisgeber then ja
  else nein

/-- @key p21/abs3/satz2
    @key p23/abs14
    Wie der Wortlaut, aber wo er nein sagt, ist nach EuGH C-474/24 im Einzelfall abzuwägen (oder nach dem günstigeren neuen Recht): offen. -/
def informationDarfUnterbleiben (verstoss : Datum) (schutzbeduerftig freizeitsport hinweisgeber : Bool) (ziffern : List Nat) : Wertung :=
  match informationDarfUnterbleibenWortlaut verstoss schutzbeduerftig freizeitsport hinweisgeber ziffern with
  | .nein => offen
  | w => w

/-- Ausgewiesen (entfaltet die Definition; Lesart nach EuGH C-474/24; BVwG, ECLI:AT:BVWG:2026:W108.2250401.1.00): Ohne Abwägung steht nie fest, dass der Name veröffentlicht werden muss. -/
theorem information_abwaegung_c47424 (t : Datum) (s f h : Bool) (z : List Nat) : informationDarfUnterbleiben t s f h z ≠ nein := by
  unfold informationDarfUnterbleiben
  split
  · simp
  · assumption

/-- @key p10/abs5
    Muss die Dopingkontrolleinrichtung den nach § 10 Abs 3 oder 4 erhaltenen Kostenersatz rückerstatten? `angerufen`: Die Schiedskommission, der CAS oder ein Zivilgericht wurde angerufen (dessen Feststellung genügt in dieser Lesart auch allein). -/
def verbandsersatzRueckzuerstatten (verstoss : Datum) (angerufen : Bool) (keinVerstossFestgestellt : Wertung) : Wertung :=
  if altesVerfahrensrecht verstoss then offen
  else if angerufen then keinVerstossFestgestellt
  else nein

/-- Rechtskraft am Montag, 1. März 2027: der 20. Tag ist Sonntag, der 21. März. -/
example : informationRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 21⟩ = ja ∧
    informationRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = offen ∧
    informationRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = nein := by decide +kernel

example : informationDarfUnterbleiben ⟨2026, 1, 1⟩ false true false [1] = ja ∧ informationDarfUnterbleiben ⟨2026, 1, 1⟩ false true false [9] = offen ∧
    informationDarfUnterbleiben ⟨2026, 1, 1⟩ true true false [3] = offen ∧ informationDarfUnterbleiben ⟨2026, 1, 1⟩ false false false [1] = offen ∧
    informationDarfUnterbleiben ⟨2026, 1, 1⟩ true false false [3] = ja ∧ informationDarfUnterbleibenWortlaut ⟨2026, 1, 1⟩ false true false [9] = nein ∧
    informationDarfUnterbleibenWortlaut ⟨2026, 1, 1⟩ false false false [1] = nein ∧
    informationDarfUnterbleibenWortlaut ⟨2026, 12, 31⟩ false false true [1] = ja ∧ informationDarfUnterbleibenWortlaut ⟨2020, 12, 31⟩ true false false [1] = offen := by decide

/-- Ab 2027: neue Zählung (Z 8 statt Z 3), Hinweisgeber nicht mehr genannt. -/
example : informationDarfUnterbleibenWortlaut ⟨2027, 1, 1⟩ false true false [3] = ja ∧
    informationDarfUnterbleibenWortlaut ⟨2027, 1, 1⟩ false true false [8] = offen ∧
    informationDarfUnterbleibenWortlaut ⟨2027, 1, 1⟩ false false true [1] = offen ∧
    informationDarfUnterbleibenWortlaut ⟨2027, 1, 1⟩ true false false [8] = ja ∧
    informationDarfUnterbleibenWortlaut ⟨2027, 1, 1⟩ false false false [7] = offen := by decide

example : verbandsersatzRueckzuerstatten ⟨2027, 1, 1⟩ true ja = ja ∧ verbandsersatzRueckzuerstatten ⟨2027, 1, 1⟩ false ja = nein ∧
    verbandsersatzRueckzuerstatten ⟨2020, 1, 1⟩ true ja = offen := by decide

/-- Wer das Begehren stellen darf, je Gegenstand. -/
example : antragsberechtigt .kostenbestimmung .wada ⟨2026, 1, 1⟩ false = offen ∧
    antragsberechtigt .versaeumnis .betroffene ⟨2026, 1, 1⟩ false = ja ∧
    antragsberechtigt .versaeumnisKosten .bundesSportfachverband ⟨2026, 1, 1⟩ true = nein ∧
    antragsberechtigt .versaeumnisKosten .bundesSportfachverband ⟨2026, 1, 1⟩ false = ja ∧
    antragsberechtigt .ausnahmegenehmigung .betroffene ⟨2027, 1, 1⟩ false = ja ∧
    antragsberechtigt .ausnahmegenehmigung .wada ⟨2027, 1, 1⟩ false = nein := by decide +kernel

/-- Randtage: Begehren am Zustelltag, Fristbeginn am Tag des Inkrafttretens, Äußerung am Tag der Einleitung. -/
example : begehrenRechtzeitig .entscheidungOeadr ⟨2027, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 3⟩ = ja ∧
    ersterSchrittRechtzeitig .rechtskommission ⟨2021, 1, 1⟩ ⟨2021, 1, 1⟩ ⟨2021, 1, 4⟩ = ja ∧
    abschlussRechtzeitig ⟨2021, 1, 1⟩ ⟨2021, 1, 4⟩ = ja ∧ abschlussRechtzeitig ⟨2020, 12, 31⟩ ⟨2021, 1, 4⟩ = offen ∧
    aeusserungRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 3⟩ = ja ∧
    aeusserungRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 2⟩ = offen ∧
    vertreterEntsendungRechtzeitig ⟨2021, 1, 1⟩ ⟨2021, 1, 1⟩ ⟨2021, 1, 4⟩ = ja ∧
    vertreterEntsendungRechtzeitig ⟨2026, 1, 1⟩ ⟨2020, 12, 31⟩ ⟨2021, 1, 4⟩ = offen := by decide +kernel

/-- Höchstdauer ohne längere Frist: die gesetzliche Zahl. -/
example : uskHoechstdauerTage .kostenbestimmung ⟨2027, 1, 1⟩ none = some 56 ∧
    uskHoechstdauerTage .ausnahmegenehmigung ⟨2027, 1, 1⟩ none = some 14 ∧
    uskHoechstdauerTage .kostenbestimmung ⟨2026, 1, 1⟩ none = some 84 := by decide

/-- Die Ziffern des § 1 Abs 2, an denen die Offenlegung im Freizeitsport hängt. -/
example : offenlegungsZiffern ⟨2026, 12, 31⟩ = [3, 9, 10, 11] ∧ offenlegungsZiffern ⟨2027, 1, 1⟩ = [7, 8, 9, 11] := by decide

/-- Bis 2026: Offenlegungspflicht trifft auf nur einen der beiden Schutzgründe, dann ist es offen. -/
example : informationDarfUnterbleibenWortlaut ⟨2026, 1, 1⟩ true true false [3] = offen ∧
    informationDarfUnterbleibenWortlaut ⟨2026, 1, 1⟩ false true true [3] = offen ∧
    informationDarfUnterbleibenWortlaut ⟨2026, 1, 1⟩ false true false [3] = nein := by decide

/-- Die ganze Tabelle der Antragsberechtigten, in der Reihenfolge betroffene Person, Dopingkontrolleinrichtung, Fachverband, Bundes-Sportfachverband, WADA. -/
example :
    let wer : List Antragsteller := [.betroffene, .dopingkontrolleinrichtung, .fachverbandBerechtigte, .bundesSportfachverband, .wada]
    let z (g : Gegenstand) (d : Datum) (k : Bool) := wer.map fun w => antragsberechtigt g w d k
    z .entscheidungOeadr ⟨2021, 1, 1⟩ false = [ja, ja, ja, nein, offen] ∧
    z .kostenbestimmung ⟨2026, 1, 1⟩ false = [ja, ja, nein, ja, offen] ∧
    z .kostenbestimmung ⟨2026, 1, 1⟩ true = [ja, ja, nein, nein, offen] ∧
    z .versaeumnis ⟨2026, 1, 1⟩ false = [ja, nein, nein, nein, nein] ∧
    z .versaeumnisKosten ⟨2026, 1, 1⟩ false = [offen, offen, offen, ja, offen] ∧
    z .ausnahmegenehmigung ⟨2026, 1, 1⟩ false = [ja, nein, nein, nein, nein] ∧
    z .entscheidungOeadr ⟨2027, 1, 1⟩ false = [ja, ja, ja, nein, ja] ∧
    z .kostenbestimmung ⟨2027, 1, 1⟩ false = [ja, ja, ja, ja, ja] ∧
    z .versaeumnisKosten ⟨2027, 1, 1⟩ false = [offen, offen, offen, offen, offen] := by decide +kernel

end AustrianLawLean.ADBG.Verfahren

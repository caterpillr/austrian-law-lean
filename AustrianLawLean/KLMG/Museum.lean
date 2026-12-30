import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Landesmuseumsgesetz (K-LMG): Entlehnung, Genehmigung, Ausgabenmonat, Funktionsdauer, Auskunft, Fristkalender

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Landesmuseumsgesetz – K-LMG, Gesetzesnummer 10000280, Abruf vom 30. Dezember 2026
(Gesamtfassung). § 8 (`LKT40011730`), § 16 (`LKT40011737`), § 29 (`LKT40011752`), § 35
(`LKT40011756`), § 37 (`LKT40011757`), jeweils seit 2018-01-01; § 5a (`LKT40011729`), § 13 (`LKT40011732`), § 24a (`LKT40011746`), § 26
(`LKT12005315`), § 30 (`LKT40011753`), § 15 (`LKT40011735`), § 17 (`LKT40011738`) für den Fristkalender und die Stellvertretung. Vor dem Stichtag 2018-01-01 steht die Fassung von 1999 bis 2017; sie ist nicht verglichen,
deshalb sagt das Modul dort `nichtGeregelt` bzw. `offen`.

Zitate (Wortlaut der Fassung oben):
* § 8 Abs 3: „Die Dauer der Entlehnung darf – vorbehaltlich des Abs. 4 – ein Jahr nicht überschreiten. Eine Verlängerung dieser Frist
  ist über begründetes Ansuchen jeweils auf ein weiteres Jahr zulässig.“
* § 8 Abs 4: Sammlungsexponate, die „zur Besorgung der Aufgaben der Anstalt nicht unmittelbar benötigt werden, dürfen zu
  Ausstellungszwecken … auch für einen längeren Zeitraum … entlehnt werden, wenn a) die Voraussetzungen nach Abs. 1 lit. b bis lit. d
  vorliegen und b) in einer rechtsgeschäftlichen Vereinbarung … sichergestellt wird, daß die Sammlungsexponate bei Bedarf umgehend an
  die Anstalt zurückzustellen sind.“
* § 8 Abs 2: „Liegen die Voraussetzungen nach Abs. 1 nicht vor, dürfen Sammlungsexponate nicht im Original, sondern lediglich in der
  Form von Reproduktionen zur Verfügung gestellt werden.“
* § 35 Abs 1 lit b: „vor dem entgeltlichen Erwerb von Sammlungsexponaten für das Land Kärnten (§ 7 Abs. 1), wenn der damit verbundene
  finanzielle Aufwand 36.500 Euro übersteigt,“ die Genehmigung der Landesregierung einzuholen.
* § 29 Abs 3: „… hat sich die Gebarung der Anstalt … bis zur Genehmigung eines Voranschlages nach dem Voranschlag des abgelaufenen
  Geschäftsjahres zu richten, wobei die monatlichen Ausgaben ein Zwölftel der Ausgabenermächtigungen des abgelaufenen Geschäftsjahres
  nicht übersteigen dürfen.“
* § 16 Abs 1: „Der jeweilige Geschäftsführer … ist von der Landesregierung für eine Funktionsdauer von jeweils höchstens fünf Jahren zu
  bestellen. Die wiederholte Bestellung ist zulässig.“
* Anl. 1 Abs 8 (`LKT40005181`, LGBl. Nr. 56/2017): „Abweichend von Abs. 1 sind Art. I Z 31 (§§ 24a bis 24d) und Art. I Z 48 (§ 37 Abs. 1 bis 6) sowie sonstige
  Bestimmungen dieses Gesetzes, die sich auf das Kuratorium der Anstalt beziehen, mit Beginn der XXXII. Gesetzgebungsperiode des Landtages anzuwenden.“
  Den Tag dieses Beginns belegt keine gelesene Quelle; er ist eine Eingabe (`periodeBegonnen`).
* § 37 Abs 5 Satz 2: „Die Anstalt hat einem solchen Verlangen unverzüglich, längstens innerhalb von drei Wochen, zu entsprechen.“
* Fristen: § 5a Abs 4 und § 13 Abs 2 (30. November), § 5a Abs 5 und § 13 Abs 3 (1. März), § 26 Abs 1 (1. April), § 29 Abs 1 (1. April),
  § 30 Abs 1 (31. März), § 24a Abs 3 Z 15 (30. Juni).

Zählweise (Annahmen): „ein Jahr“ und „drei Wochen“ laufen ab dem Tag des Verlangens bzw. der Entlehnung, dieser Tag zählt nicht mit.
Keine Verschiebung auf einen Werktag: das Modell gibt den rechnerischen Tag. Die Verschiebung ist im Gesetz nicht geregelt (offen).

## Befunde

* Außer im Fall des Abs 4 ist eine Entlehnung über zwei Jahre nur mit einer begründeten Verlängerung um ein weiteres Jahr zulässig (Beispiele
  `beispielZweiJahre` und `beispielZweiJahreOhne`).
* Die Höchstdauer gilt nicht für Stücke, die die Anstalt nicht unmittelbar braucht, wenn zusätzlich die Rückstellung vereinbart ist
  und ein museales Gegenüber vorliegt (Abs 4; Beispiel `beispielAbs4`). Ob „andere museale Einrichtungen“ außerhalb von Inland,
  EU und EWR darunter fallen, ist nach dem Satzbau nicht sicher; dort antwortet das Modell `offen`. Das Modell verlangt dafür die Gesamtheit der Voraussetzungen
  des Abs 1 lit b bis d als Eingabe.
* Der Erwerb ist genehmigungspflichtig, wenn der finanzielle Aufwand 36.500 Euro übersteigt (`ja`); genau 36.500 Euro sind nicht
  genehmigungspflichtig (Beispiele am Rand). Unentgeltlicher Erwerb fällt nicht unter lit b (`nein`).
* Die Ausgaben eines Monats sind bei fehlendem Voranschlag auf ein Zwölftel der Ermächtigungen des Vorjahres begrenzt; ist der Betrag
  nicht durch zwölf teilbar, sagt das Modell `unrundet` (das Gesetz rundet nicht).

## Nicht modelliert

* § 8 Abs 1 lit a bis d (Voraussetzungen der Entlehnung im Einzelnen, Betreuung, Aufbewahrung, Versicherung) und § 8 Abs 5 bis 7
  (Kostenersatz, Richtlinien, Verzeichnis): als Gesamteingabe `abs1Erfuellt` übergeben, sonst nicht geprüft.
* § 6 (Verwaltung, Versicherung der Exponate), § 7 (Erwerb und Veräußerung, außer dem Genehmigungsfall des § 35), § 9 bis § 12
  (Reproduktionen, Beratung, Koordination): Pflichten der Anstalt ohne Zahl oder Frist.
* § 14a bis § 15a (außer § 15 Abs 5) und § 16 Abs 2 bis 8 (Geschäftsführung, Vertretung, Kuratorium): Organisation. Einen Ausschluss einer
  Wiederbestellung gibt es nicht; das Gesetz lässt sie zu.
* § 17 Abs 1 bis 3 (Stellvertreter): Organisation. § 17 Abs 4 ist mit einer Lesart der Zählweise gerechnet (`stellvertretungFrist`).
* § 18 bis § 24d (Museumskollegium, Kuratorium und seine Mitglieder): Zusammensetzung und Sitzungen; die Kuratorium-Fristen sind mit
  § 24a Abs 3 Z 15 (30. Juni) im Fristkalender erfasst.
* § 33 (Kostenersätze), § 36 (Mitwirkung des Amts), § 38 (Abgabenbefreiung): nicht Gegenstand dieses Moduls.
* Übergangsbestimmungen Art. II und § 40 (1999): historisch.

## Rechtsprechung

Keine Entscheidung zu den modellierten Paragraphen gefunden (Abfragen im RIS am 30. Dezember 2026 in Rechtssätzen und Texten bei VwGH und
LVwG nach dem Wort Landesmuseumsgesetz, keine Treffer).

## Geltungsbeginn

Stichtag 2018-01-01 (Anl. 1 Abs 1) für §§ 8, 16, 29 und 35; Entlehnung, Erwerb, Funktionsdauer, Monatsgrenze und Rahmenzielvereinbarung
antworten davor `nichtGeregelt` bzw. `offen`. Die Datumsfunktionen des Fristkalenders haben keinen Stichtag und gelten für Geschäftsjahre ab
2018. § 37 Abs 5 und die Kuratoriumsbestimmungen hängen an Anl. 1 Abs 8 (siehe oben). Die Betragsgrenze
36.500 Euro stand schon in der Fassung von 1999 und steht im geltenden Text; eine Verordnung, die sie anpasst, wurde nicht gesucht.
-/

-- Modultabelle: § 8 Abs 3 und 4 (Entlehnung ein Jahr, Verlängerung, Ausstellung ohne Höchstdauer), § 35 Abs 1 lit b (36.500 Euro), § 29 Abs 3 (Zwölftel), § 16 Abs 1 (fünf Jahre), § 37 Abs 5 (drei Wochen), Fristkalender der Anstalt | `beispielZweiJahre`, `beispielAbs4`, `beispielErwerb`

namespace AustrianLawLean.KLMG

open AustrianLawLean.Grundlagen

/-- Stichtag der Fassung seit 2018-01-01. -/
def gilt_ab : Datum := ⟨2018, 1, 1⟩

/-- Eingaben zur Entlehnung. Tatsachen sind Pflichtfelder.
    @nicht-modelliert 10000280/p8/abs1: Lit a bis d als Gesamteingabe `abs1Erfuellt` (Forschungszweck, Betreuung, Aufbewahrung, Versicherung).
    @nicht-modelliert 10000280/p8/abs5: Kostenersatz (§ 33) und Absehen davon bei Gegenseitigkeit; keine Frist.
    @nicht-modelliert 10000280/p8/abs6: Verzeichnis der Entlehnungen; Dokumentation ohne Frist.
    @nicht-modelliert 10000280/p8/abs7: Richtlinien der Geschäftsführung zur einheitlichen Vollziehung. -/
structure Entlehnung where
  /-- Vorgesehene Dauer in Monaten (nicht nur ganzen Jahren). -/
  dauerMonate : Nat
  /-- Bewilligte Verlängerungen (je ein weiteres Jahr, Abs 3 Satz 2). -/
  verlaengerungen : Nat
  /-- Zweck ist eine Ausstellung (Abs 4 gilt nur dafür; Forschungsleihen fallen nicht darunter). -/
  ausstellungszweck : Bool
  /-- Voraussetzungen des Abs 1 lit a bis d insgesamt erfüllt (Gesamteingabe, siehe Kopf). -/
  abs1Erfuellt : Bool
  /-- Voraussetzungen des Abs 1 lit b bis d erfüllt (Abs 4 lit a). -/
  abs4Erfuellt : Bool
  /-- Stück wird für die Aufgaben der Anstalt nicht unmittelbar benötigt (Abs 4 Eingang). -/
  nichtUnmittelbarBenoetigt : Bool
  /-- Rückstellung auf Verlangen der Anstalt ist vereinbart (Abs 4 lit b). -/
  rueckstellungVereinbart : Bool
  /-- Entlehner ist ein Museum oder eine museale Einrichtung im Inland, in der EU oder im EWR (Abs 4). -/
  musealeEinrichtung : Bool
  /-- Entlehner ist eine andere museale Einrichtung außerhalb dieses Raums (Abs 4: Reichweite offen). -/
  andereMusealeAusserhalb : Bool

/-- Ergebnis der Entlehnungsprüfung. -/
inductive EntlehnungLage where
  | nichtGeregelt
  /-- Abs 4 hängt an der offenen Reichweite von „andere museale Einrichtungen“. -/
  | offen
  /-- Abs 1 nicht erfüllt: nur Reproduktionen (Abs 2). -/
  | nurReproduktion
  /-- Abs 4: keine Höchstdauer. -/
  | keineHoechstdauer
  /-- Höchstdauer eingehalten: höchstens ein Jahr zuzüglich der Verlängerungen (Abs 3). -/
  | hoechstdauerEingehalten
  /-- Höchstdauer überschritten. -/
  | hoechstdauerUeberschritten
  deriving DecidableEq, Repr

/-- § 8 Abs 1 bis 4: Lage einer Entlehnung von Sammlungsexponaten im Original.
    @key 10000280/p8/abs2
    @key 10000280/p8/abs3
    @key 10000280/p8/abs4 -/
def entlehnungLage (e : Entlehnung) (stichtag : Datum) : EntlehnungLage :=
  if Datum.lt stichtag gilt_ab then .nichtGeregelt
  else if e.ausstellungszweck && e.nichtUnmittelbarBenoetigt && e.abs4Erfuellt && e.rueckstellungVereinbart && e.musealeEinrichtung then
    .keineHoechstdauer
  else if e.ausstellungszweck && e.nichtUnmittelbarBenoetigt && e.abs4Erfuellt && e.rueckstellungVereinbart && e.andereMusealeAusserhalb
      && (!e.abs1Erfuellt || decide (12 + 12 * e.verlaengerungen < e.dauerMonate)) then .offen
  else if !e.abs1Erfuellt then .nurReproduktion
  else if e.dauerMonate ≤ 12 + 12 * e.verlaengerungen then .hoechstdauerEingehalten
  else .hoechstdauerUeberschritten

/-- § 35 Abs 1 lit b: Genehmigungspflicht beim entgeltlichen Erwerb, wenn der Aufwand 36.500 Euro übersteigt (in Cent). Nur lit b;
    lit a, c und d sind nicht Gegenstand. Unentgeltlicher Erwerb fällt nicht darunter (`nein`).
    @key 10000280/p35/abs1/litb
    @nicht-modelliert 10000280/p35/abs1/satz1: Einvernehmen der Geschäftsführer und Erteilung der Genehmigung bei Rechtmäßigkeit und Sparsamkeit; Verfahren, keine Zahl.
    @nicht-modelliert 10000280/p35/abs1/lita: Nutzungsrechte an Liegenschaften; nicht Gegenstand dieses Moduls.
    @nicht-modelliert 10000280/p35/abs1/litc: Veräußerung von Sammlungsexponaten (§ 7 Abs 2); Genehmigung ohne Betragsgrenze.
    @nicht-modelliert 10000280/p35/abs1/litd: Betrauung von Leitungsfunktionen; Genehmigung ohne Zahl.
    @nicht-modelliert 10000280/p35/abs2: Genehmigung von Stellenplan, Voranschlag, Jahresabschluss und Haushaltsordnung; Verfahren. -/
def genehmigungErwerb (entgeltlich : Bool) (aufwandCent : Nat) (stichtag : Datum) : Wertung.Wertung :=
  if Datum.lt stichtag gilt_ab then .offen
  else if !entgeltlich then .nein
  else if 3650000 < aufwandCent then .ja
  else .nein

/-- Ergebnis der Monatsgrenze nach § 29 Abs 3. -/
inductive Monatsgrenze where
  | nichtGeregelt
  /-- Das Gesetz rundet nicht: die Ermächtigung ist nicht durch zwölf teilbar. -/
  | unrundet
  /-- Höchstbetrag je Monat in Cent. -/
  | grenze (cent : Nat)
  deriving DecidableEq, Repr

/-- § 29 Abs 3: Ohne genehmigten Voranschlag dürfen die monatlichen Ausgaben ein Zwölftel der Ausgabenermächtigungen des Vorjahres
    nicht übersteigen. Eingabe: Ausgabenermächtigungen des abgelaufenen Geschäftsjahres in Cent.
    @key 10000280/p29/abs3
    @nicht-modelliert 10000280/p29/abs2: Versagung des Voranschlags bei fehlender Bedeckung; Ermessen der Landesregierung.
    @nicht-modelliert 10000280/p29/abs4: Rücklage für frei verfügbare Sachausgaben; keine Zahl.
    @nicht-modelliert 10000280/p29/abs5: Kosten- und Leistungsrechnung, internes Kontrollsystem; Organisation.
    @nicht-modelliert 10000280/p29/abs6: Grundsätze der Gebarung; Maßstab, keine Frist.
    @nicht-modelliert 10000280/p29/abs7: Haushaltsordnung; Organisation. -/
def monatsgrenze (vorjahrCent : Nat) (stichtag : Datum) : Monatsgrenze :=
  if Datum.lt stichtag gilt_ab then .nichtGeregelt
  else if vorjahrCent % 12 = 0 then .grenze (vorjahrCent / 12)
  else .unrundet

/-- § 16 Abs 1: Die Funktionsdauer eines Geschäftsführers ist höchstens fünf Jahre; wiederholte Bestellung zulässig.
    `ja`, wenn die Dauer in Monaten 60 nicht übersteigt.
    @key 10000280/p16/abs1
    @nicht-modelliert 10000280/p16/abs2: Arbeitgeberfunktionen der Landesregierung; Organisation.
    @nicht-modelliert 10000280/p16/abs3: Ausschreibung vor der Bestellung; Verfahren ohne Frist.
    @nicht-modelliert 10000280/p16/abs4: Anforderungen an den Direktor; Eignung, keine Zahl.
    @nicht-modelliert 10000280/p16/abs5: Anforderungen an den kaufmännischen Geschäftsführer; Eignung.
    @nicht-modelliert 10000280/p16/abs6: Beendigung der Funktion (Ablauf, Verzicht, Abberufung, Tod); Liste ohne Rechtsfolge außer Beendigung.
    @nicht-modelliert 10000280/p16/abs7: Verzicht durch schriftliche Erklärung; Form.
    @nicht-modelliert 10000280/p16/abs8: Abberufung bei wichtigen Gründen; Ermessen. -/
def funktionsdauerZulaessig (monate : Nat) (stichtag : Datum) : Wertung.Wertung :=
  if Datum.lt stichtag gilt_ab then .offen
  else if monate ≤ 60 then .ja else .nein

/-- § 37 Abs 5 Satz 2: Die Anstalt entspricht einem Auskunftsverlangen unverzüglich, längstens innerhalb von drei Wochen.
    Ergebnis: der späteste Tag (Zählweise im Kopf: der Tag des Verlangens zählt nicht mit). Ohne Feststellung, dass die XXXII.
    Gesetzgebungsperiode begonnen hat (Anl. 1 Abs 8), `none`.
    @key 10000280/p37/abs5/satz2
    @nicht-modelliert 10000280/p37/abs5/satz1: Auskunftspflicht der Anstalt; ohne Frist.
    @nicht-modelliert 10000280/p37/abs5/satz3: Aufsichtsmittel der Landesregierung gegenüber der Geschäftsführung; Ermessen.
    @nicht-modelliert 10000280/p37/abs5/satz4: Wahl des gelindesten Aufsichtsmittels; Ermessen.
    @nicht-modelliert 10000280/p37/abs1: Aufsicht des Landes über die Anstalt; Zuständigkeit.
    @nicht-modelliert 10000280/p37/abs2: Aufsicht durch die Landesregierung; Zuständigkeit.
    @nicht-modelliert 10000280/p37/abs3: Umfang der Aufsicht (Rechtsvorschriften, Gebarung); Maßstab ohne Frist.
    @nicht-modelliert 10000280/p37/abs4: Ausnahme für die inhaltliche Forschung und künstlerische Belange; Organisation.
    @nicht-modelliert 10000280/p37/abs6: Einsicht in Rechnungsbücher und Erhebungen vor Ort; Befugnis ohne Frist.
    @nicht-modelliert 10000280/p37/abs7: Auftrag zur Wiederherstellung einer geordneten Gebarung; Ermessen. -/
def auskunftSpaetestens (periodeBegonnen : Wertung.Wertung) (verlangtAm : Datum) : Option Datum :=
  if periodeBegonnen = .ja then some (Datum.plusTage verlangtAm 21) else none

/-- § 15 Abs 5: Die Rahmenzielvereinbarung gilt höchstens fünf Jahre und längstens bis zum Ende der Funktionsdauer eines
    Geschäftsführers. Eingabe: Beginn und Ende; Am Jahrestag des Beginns lässt die Zählweise offen, ob die fünf Jahre schon überschritten sind.
    @nicht-modelliert 10000280/p15/abs6: Ausnahme von den Befugnissen des Direktors für den kaufmännischen Geschäftsführer und
    das Personal der wirtschaftlichen Geschäftsstelle; Zuständigkeit.
    @key 10000280/p15/abs5
    @nicht-modelliert 10000280/p15/abs1: Direktor ist für die wissenschaftlichen Angelegenheiten verantwortlich; Zuständigkeit.
    @nicht-modelliert 10000280/p15/abs1a: Zuständigkeiten des Direktors; Aufzählung ohne Frist.
    @nicht-modelliert 10000280/p15/abs2: Dienst- und Fachaufsicht über die Bediensteten; Organisation.
    @nicht-modelliert 10000280/p15/abs3: Dienstvorgesetzter und Ausnahmen; Dienstrecht.
    @nicht-modelliert 10000280/p15/abs4: Arbeitgeberfunktionen gegenüber privatrechtlich Beschäftigten; Organisation. -/
def rahmenzielDauerZulaessig (beginn ende funktionsende : Datum) : Wertung.Wertung :=
  if Datum.lt beginn gilt_ab then .offen
  else if Datum.lt funktionsende ende then .nein
  else if Datum.lt ende (Datum.plusJahre beginn 5) then .ja
  else if ende = Datum.plusJahre beginn 5 then .offen
  else .nein

/-- § 17 Abs 4: Nach Ablauf von drei Monaten der Verhinderung eines Geschäftsführers bestellt das Kuratorium einen Stellvertreter.
    Zählweise (Lesart): der Tag des Beginns zählt nicht mit; die Frist endet am gleichen Tag des dritten Folgemonats (Monatsende
    klemmt).
    @nicht-modelliert 10000280/p17/abs1: Stellvertreter aus dem Höheren Dienst bestellen; Organisation.
    @nicht-modelliert 10000280/p17/abs2: Zweiter Stellvertreter bei Bedarf; Organisation.
    @nicht-modelliert 10000280/p17/abs3: Reihenfolge der Stellvertreter bei Verhinderung; Organisation.
    Keine Hemmung 2020: die Frist ist eine Pflicht des Kuratoriums innerhalb der Anstalt, kein Verfahren eines Beteiligten vor einer
    Behörde; sie ist im Modell nicht Gegenstand von COVID-19-VwBG §§ 1, 2, 6 (Hinweis, nicht geprüft).
    @key 10000280/p17/abs4 -/
def stellvertretungFrist (verhinderungBeginn : Datum) : Datum := Datum.plusMonate verhinderungBeginn 3

/-! ## Fristkalender der Anstalt gegenüber dem Land

Alle Fristen gelten für das Geschäftsjahr, das Kalenderjahr ist (§ 34). Die Fassung gilt für Geschäftsjahre ab 2018; die
erstmaligen Termine der Novelle (Konzept 2019, Anl. 1 Abs 7) und frühere Jahre sind nicht geprüft. Ein Ende auf einem Samstag, Sonntag oder Feiertag
wird nicht verschoben (im Gesetz nicht geregelt). -/

/-- § 5a Abs 4 und § 13 Abs 2: Sammlungskonzept und Forschungsprogramm für das folgende Geschäftsjahr bis 30. November.
    @key 10000280/p5a/abs4
    @key 10000280/p13/abs2
    @nicht-modelliert 10000280/p5a/abs1: Sammlungsstrategie, langfristig; Festlegung ohne Frist.
    @nicht-modelliert 10000280/p5a/abs2: Kenntnisgabe der Sammlungsstrategie an die Landesregierung; „unverzüglich“ ohne Zahl.
    @nicht-modelliert 10000280/p5a/abs3: Sammlungskonzept, Schwerpunkte für das Folgejahr; Anhörung ohne Frist.
    @nicht-modelliert 10000280/p5a/abs6: Veröffentlichung auf der Homepage; ohne Frist.
    @nicht-modelliert 10000280/p13/abs1: Forschungsprogramm, Schwerpunkte; Festlegung ohne Frist.
    @nicht-modelliert 10000280/p13/abs4: Veröffentlichung der Ergebnisse; ohne Frist. -/
def konzeptFrist (laufendesJahr : Nat) : Datum := ⟨laufendesJahr, 11, 30⟩

/-- § 5a Abs 5 und § 13 Abs 3: Museumsbericht und Forschungsbericht bis 1. März des Folgejahres.
    @key 10000280/p5a/abs5
    @key 10000280/p13/abs3 -/
def berichtFrist (geschaeftsjahr : Nat) : Datum := ⟨geschaeftsjahr + 1, 3, 1⟩

/-- § 26 Abs 1 und § 29 Abs 1: Stellenplan und Voranschlag bis 1. April des laufenden Jahres für das folgende Geschäftsjahr.
    @key 10000280/p26/abs1
    @key 10000280/p29/abs1
    @nicht-modelliert 10000280/p26/abs2: Höchstzahl der Bediensteten im Stellenplan; Zahl ohne Rechtsfolge außer Genehmigung.
    @nicht-modelliert 10000280/p26/abs3: Trennung der Planstellen nach Dienstverhältnissen; Gliederung.
    @nicht-modelliert 10000280/p26/abs4: Genehmigung des Stellenplans; Maßstab ohne Frist.
    @nicht-modelliert 10000280/p29/abs2: Versagung der Genehmigung; Ermessen mit Stellungnahme des Kuratoriums. -/
def voranschlagFrist (laufendesJahr : Nat) : Datum := ⟨laufendesJahr, 4, 1⟩

/-- § 24a Abs 3 Z 15: Jährlicher Bericht des Kuratoriums an die Landesregierung bis 30. Juni des Folgejahres; `none` ohne Feststellung
    nach Anl. 1 Abs 8.
    @key 10000280/p24a/abs3/z15
    @nicht-modelliert 10000280/p24a/abs3: Die übrigen Aufgaben des Kuratoriums (Z 1 bis 14); ohne Frist.
    @nicht-modelliert 10000280/p24a/abs1: Einrichtung des Kuratoriums; Aufsicht ohne Frist.
    @nicht-modelliert 10000280/p24a/abs2: Einsichts- und Berichtsrecht des Kuratoriums; ohne Frist. -/
def kuratoriumsberichtFrist (periodeBegonnen : Wertung.Wertung) (geschaeftsjahr : Nat) : Option Datum :=
  if periodeBegonnen = .ja then some ⟨geschaeftsjahr + 1, 6, 30⟩ else none

/-- § 30 Abs 1: Jahresabschluss bis 31. März des Folgejahres.
    @key 10000280/p30/abs1
    @nicht-modelliert 10000280/p30/abs2: Versagung der Genehmigung des Jahresabschlusses bei Abweichung; Ermessen, keine Frist. -/
def jahresabschlussFrist (geschaeftsjahr : Nat) : Datum := ⟨geschaeftsjahr + 1, 3, 31⟩

/-! ## Beispiele und Sätze -/

/-- Entlehnung für zwei Jahre, eine Verlängerung ist bewilligt, Abs 1 erfüllt, Entlehner ein Museum. -/
def beispielZweiJahre : Entlehnung :=
  { dauerMonate := 24, verlaengerungen := 1, ausstellungszweck := true, abs1Erfuellt := true, abs4Erfuellt := true,
    nichtUnmittelbarBenoetigt := false, rueckstellungVereinbart := true, musealeEinrichtung := true, andereMusealeAusserhalb := false }

/-- Dieselbe Entlehnung ohne Verlängerung. -/
def beispielZweiJahreOhne : Entlehnung := { beispielZweiJahre with verlaengerungen := 0 }

/-- Stück, das die Anstalt nicht braucht, für fünf Jahre an ein Museum; Rückstellung vereinbart (Abs 4). -/
def beispielAbs4 : Entlehnung := { beispielZweiJahre with dauerMonate := 60, verlaengerungen := 0, nichtUnmittelbarBenoetigt := true }

/-- Erwerb für 40.000 Euro (4.000.000 Cent) und genau 36.500 Euro (3.650.000 Cent). -/
def beispielErwerb : Nat := 4000000

example : entlehnungLage beispielZweiJahre ⟨2026, 12, 30⟩ = .hoechstdauerEingehalten := by decide +kernel
example : entlehnungLage beispielZweiJahreOhne ⟨2026, 12, 30⟩ = .hoechstdauerUeberschritten := by decide +kernel
example : entlehnungLage beispielAbs4 ⟨2026, 12, 30⟩ = .keineHoechstdauer := by decide +kernel
example : entlehnungLage { beispielZweiJahre with abs1Erfuellt := false } ⟨2026, 12, 30⟩ = .nurReproduktion := by decide +kernel
example : entlehnungLage { beispielAbs4 with abs1Erfuellt := false } ⟨2026, 12, 30⟩ = .keineHoechstdauer := by decide +kernel
example : entlehnungLage { beispielAbs4 with ausstellungszweck := false } ⟨2026, 12, 30⟩ = .hoechstdauerUeberschritten := by decide +kernel
example : entlehnungLage beispielZweiJahre ⟨2017, 12, 31⟩ = .nichtGeregelt := by decide +kernel

example : genehmigungErwerb true beispielErwerb ⟨2026, 12, 30⟩ = .ja := by decide +kernel
example : genehmigungErwerb true 3650000 ⟨2026, 12, 30⟩ = .nein := by decide +kernel
example : genehmigungErwerb true 3650001 ⟨2026, 12, 30⟩ = .ja := by decide +kernel
example : genehmigungErwerb false beispielErwerb ⟨2026, 12, 30⟩ = .nein := by decide +kernel

example : monatsgrenze 1200000 ⟨2026, 12, 30⟩ = .grenze 100000 := by decide +kernel
example : monatsgrenze 1200001 ⟨2026, 12, 30⟩ = .unrundet := by decide +kernel

example : funktionsdauerZulaessig 60 ⟨2026, 12, 30⟩ = .ja := by decide +kernel
example : funktionsdauerZulaessig 66 ⟨2026, 12, 30⟩ = .nein := by decide +kernel

example : auskunftSpaetestens .ja ⟨2026, 12, 1⟩ = some ⟨2026, 12, 22⟩ := by decide +kernel
example : auskunftSpaetestens .offen ⟨2026, 12, 1⟩ = none := by decide +kernel
example : entlehnungLage { beispielAbs4 with musealeEinrichtung := false, andereMusealeAusserhalb := true } ⟨2026, 12, 30⟩ = .offen := by
  decide +kernel
-- Auch bei kurzer Dauer: Ohne Abs 1 hängt das Original an der Reichweite von Abs 4; mit Abs 1 genügt Abs 3.
example : entlehnungLage { beispielAbs4 with musealeEinrichtung := false, andereMusealeAusserhalb := true, dauerMonate := 6, abs1Erfuellt := false }
    ⟨2026, 12, 30⟩ = .offen := by decide +kernel
example : entlehnungLage { beispielAbs4 with musealeEinrichtung := false, andereMusealeAusserhalb := true, dauerMonate := 6, abs1Erfuellt := true }
    ⟨2026, 12, 30⟩ = .hoechstdauerEingehalten := by decide +kernel
example : konzeptFrist 2026 = ⟨2026, 11, 30⟩ := by decide +kernel
example : berichtFrist 2026 = ⟨2027, 3, 1⟩ := by decide +kernel
example : voranschlagFrist 2026 = ⟨2026, 4, 1⟩ := by decide +kernel
example : jahresabschlussFrist 2026 = ⟨2027, 3, 31⟩ := by decide +kernel
example : rahmenzielDauerZulaessig ⟨2026, 1, 1⟩ ⟨2030, 12, 31⟩ ⟨2032, 1, 1⟩ = .ja := by decide +kernel
example : rahmenzielDauerZulaessig ⟨2026, 1, 1⟩ ⟨2031, 1, 1⟩ ⟨2032, 1, 1⟩ = .offen := by decide +kernel
example : rahmenzielDauerZulaessig ⟨2026, 1, 1⟩ ⟨2031, 1, 2⟩ ⟨2032, 1, 1⟩ = .nein := by decide +kernel
example : rahmenzielDauerZulaessig ⟨2026, 1, 1⟩ ⟨2029, 1, 1⟩ ⟨2028, 6, 30⟩ = .nein := by decide +kernel
example : stellvertretungFrist ⟨2026, 11, 15⟩ = ⟨2027, 2, 15⟩ := by decide +kernel
example : kuratoriumsberichtFrist .ja 2026 = some ⟨2027, 6, 30⟩ := by decide +kernel

/-- Die Schwelle des § 35 Abs 1 lit b für jeden Aufwand: Ab dem Stichtag braucht ein entgeltlicher Erwerb genau dann die Genehmigung,
wenn der Aufwand 36.500 Euro übersteigt. -/
theorem genehmigungErwerb_ja_gdw (aufwandCent : Nat) (s : Datum) (hs : Datum.lt s gilt_ab = false) :
    genehmigungErwerb true aufwandCent s = .ja ↔ 3650000 < aufwandCent := by
  unfold genehmigungErwerb
  rw [hs]
  by_cases h : 3650000 < aufwandCent <;> simp [h]

end AustrianLawLean.KLMG

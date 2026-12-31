import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.VStG.Verjaehrung

/-!
# Salzburger Güter- und Seilwegegesetz 1970 (S.GSG): Entschädigungs- und Beitragsfristen, Zahlungsfrist, Strafrahmen (§§ 2, 14, 16, 22, 24)

Keine Rechtsauskunft. Siehe README.

Modellierte Stellen: § 2 Abs 1 lit a, 2, 4, 5, 8 Satz 2 und 9 (Einräumungspflicht, Parteienübereinkommen), § 2 Abs 10 Satz 3 (Frist für den Entschädigungsanspruch), § 14 Abs 4 Satz 3
(Frist für den Antrag auf Beitrag bei Einbeziehung), § 16 Abs 2 (zwei Wochen für Zahlung und Einspruch, Fälligkeit), § 22 Abs 1
(Strafrahmen) mit der Verjährung nach § 31 VStG, § 24 Abs 2 (Altverfahren vor der Novelle, in `bewilligungenGesichert`). Bringungsanlagen (§§ 3, 4, 6, 7, 9,
11, 12) stehen in `AustrianLawLean.SbgGSG.Anlagen`, Gemeinschaft und Beiträge (§§ 13 bis 16, 20) in `AustrianLawLean.SbgGSG.Gemeinschaft`.

Fassung: RIS, Salzburger Güter- und Seilwegegesetz 1970, Gesetzesnummer `10000188` (Stand der Texte: 30. Dezember 2026).
Fassung (LGBl Nr 79/2014, ab 1. Dezember 2014): § 2 (`LSB40016594`), § 14 (`LSB40016604`), § 16 (`LSB40016605`), § 22 (`LSB40016607`), § 24 (`LSB40016610`), Gesetzesnummer 10000188. Vorfassungen: § 16 (`LSB12002216`, 28. September 1971 bis 30. November 2014, LGBl Nr 90/1971) und § 22 (`LSB40002401`,
1. Jänner 2002 bis 30. November 2014, LGBl Nr 46/2001) sind gelesen; ebenso §§ 2 und 14 (`LSB12002202`, `LSB12002214`). § 14 hatte
keinen Abs 4, § 2 Abs 10 keine Anspruchsfrist. Kundmachung LGBl Nr 79/2014 am 28. November 2014.

## Geltungsbeginn

Die Novelle LGBl Nr 79/2014 wurde am 28. November 2014 kundgemacht; die novellierten Bestimmungen gelten ab dem 1. Dezember 2014
(`fassungAb`, § 24 Abs 1). Für einen Tag davor gibt das Modell grundsätzlich `offen` (`inFassung`). Zwei Ausnahmen, weil der Text der
Vorfassung dort gleich rechnet oder eigene Beträge nennt: Die zwei Wochen und die Fälligkeit des § 16 Abs 2 gelten seit dem
28. September 1971 (`seit1971`), und für eine Tat vom 1. Jänner 2002 bis 30. November 2014 gibt `strafrahmen` die Strafen der
damaligen Fassung des § 22 (2.200 € oder Arrest, 730 € oder Arrest).

## Zitate (wörtlich, RIS, Fassung ab 1. Dezember 2014)

* **§ 2 Abs 2 (Einleitung):** „ist durch die Agrarbehörde einzuräumen, wenn“
* **§ 2 Abs 10 Satz 3:** „Der Anspruch auf Entschädigung ist innerhalb von drei Jahren ab dem Zeitpunkt der rechtskräftigen Einräumung des Bringungsrechts bzw der Beendigung von Maßnahmen zur Gewährleistung einer gefahrlosen Benutzbarkeit der Bringungsanlage geltend zu machen“
* **§ 14 Abs 4 Satz 3:** „Ein solcher Antrag kann nur innerhalb von drei Jahren ab der Rechtswirksamkeit des Beschlusses bzw der Einbeziehung gestellt werden.“
* **§ 16 Abs 2 Satz 2:** „den Betrag binnen zwei Wochen zu bezahlen oder innerhalb derselben Frist gegen die Vorschreibung Einspruch zu erheben“
* **§ 16 Abs 2 Satz 5:** „Wurde ein Einspruch nicht erhoben, so wird der in der Rechnung vorgeschriebene Betrag mit Ablauf der zweiwöchigen Frist fällig.“
* **§ 22 Abs 1 (Schlussteil):** „mit Geldstrafe bis zu 3.000 € und in den Fällen der Z 2 und 3 mit Geldstrafe bis 1.000 € und für den Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu einer Woche“
* **§ 22 Abs 1 (Fassung 2002 bis 2014, `LSB40002401`):** „ist im Falle der Z 1 mit einer Geldstrafe bis zu 2.200 € oder mit Arrest bis zu drei Wochen, im Falle der Z 2 und 3 mit einer Geldstrafe bis 730 € oder Arrest bis zu einer Woche zu bestrafen“
* **§ 24 Abs 2:** „§ 2 Abs 4 und 5 in der Fassung des Gesetzes LGBl Nr 79/2014 ist nur auf Verfahren anzuwenden, in welchen bis zu dem im Abs 1 bestimmten Zeitpunkt noch keine mündliche Verhandlung der Agrarbehörde zur Einräumung oder Beurkundung eines Bringungsrechts stattgefunden hat.“

## Rechtsprechung

Abfragen vom 30. Dezember 2026: VwGH mit der Norm ‚GSG Slbg‘ 0 Treffer; VwGH, LVwG und OGH mit dem Suchwort ‚Seilwegegesetz‘
(46, 9 und 8 Treffer, davon die neuesten und die Salzburger gelesen), VwGH mit dem Index L66205 (106 Treffer, erste Seite). Zu §§ 2 Abs 10,
16 und 22 wurde keine Entscheidung gefunden (der Index nicht vollständig gelesen). Für diese Stellen stützt sich das Modell
auf den Wortlaut. Die Wortsuche ‚Güter- und Seilwegegesetz‘ beim VfGH (30. Dezember 2026) ergab nur G 149/06 zum Vorarlberger Gesetz.
Rechtsprechung zu § 13 Abs 3 und § 20 Abs 3 steht in `AustrianLawLean.SbgGSG.Gemeinschaft`.

## Lesarten

* **Strafe für alte Taten:** `strafrahmen` gibt die Strafen der Fassung am Tattag. Ob nach § 1 Abs 2 VStG eine spätere, günstigere
  Fassung anzuwenden ist, prüft das Modell nicht. Vor 2002 (Schillingbeträge, `LSB12002222`) ist das Ergebnis `offen`.
* **Zählweise der Fristen:** Die Frist beginnt mit dem Ereignis, der Tag des Ereignisses zählt nicht mit; das Ende ist der Jahrestag (drei Jahre)
  bzw. der vierzehnte Tag nach dem Zugang (zwei Wochen). Der Text sagt zur Zählung nichts; die Lesart folgt dem § 32 Abs 2 AVG.
* **Frühjahr 2020:** Überschneidet sich eine Frist mit dem 22. März bis 30. April 2020, ist eine sonst verspätete Handlung bis zum um diese
  Zeit verlängerten Ende `offen` (`fristErgebnis`; ob die COVID-19-Gesetze hier gelten, ist nicht geprüft).
* **Verschiebung am Wochenende und Feiertag:** Der Text sagt nichts dazu, ob Samstag, Sonntag oder Feiertag das Ende verschieben. Die Frist
  wird deshalb nach beiden Lesarten gerechnet, dazwischen ist das Ergebnis `offen` (`Fristende.rechtzeitigMitOderOhneVerschiebung`).
* **Zugang der Rechnung:** § 16 Abs 2 knüpft die Frist an die Rechnung; ihr Zugang ist eine Tatfrage und als Eingabe geführt.
* **Beginn der Dreijahresfrist:** § 2 Abs 10 nennt zwei Anknüpfungen (Einräumung bzw. Beendigung der Maßnahmen; für Anlagen mit Errichtungsrecht
  die Bewilligung der Inbetriebnahme oder eine unbeanstandete Überprüfung nach § 7). Welche gilt, ist eine Tatfrage: Das Modell nimmt den
  Beginn als Eingabe.

## Befunde

* Der Text sagt nicht, ob sich ein Fristende an einem Samstag, Sonntag oder Feiertag verschiebt; die Fristen der §§ 2 Abs 10, 14 Abs 4 und
  16 Abs 2 bleiben für die Tage dazwischen offen (Beispiel `beispiel_dreijahresfrist_wochenende`).

## Nicht modelliert

* § 1 (Begriff und Inhalt), § 2 Abs 1 lit b (Begründung durch Übereinkommen ohne Genehmigungsfragen), Abs 3 (Katalog der öffentlichen
  Interessen), Abs 4 (Voraussetzungen der Rodungs- und Wasserbewilligungen selbst; ob sie vorliegen oder erteilbar sind, ist Eingabe), Abs 7 und Abs 8 Satz 1, Abs 6 (Festsetzung von Art, Inhalt und Umfang: Wertung),
  Abs 10 Satz 1 und 2 (Wer Entschädigung bekommt; Höhe unter sinngemäßer Anwendung des § 5), Abs 11 (Parteien).
* §§ 5, 8, 10, 17 bis 19 und 21: Bemessung, Ermessen, Verfahren und Zuständigkeit (Näheres in den anderen beiden Modulen).
* § 14 Abs 4 Satz 1 und 2 sind in `AustrianLawLean.SbgGSG.Gemeinschaft` (Beitrag), Satz 3 hier.
* § 22 Abs 2 (privatrechtliche Ansprüche im Straferkenntnis nach § 57 VStG): nicht modelliert.
* § 22a (Verweisungen auf Bundesrecht): nur Fassungsbezug. § 23 (Übergang vom Gesetz 1955, mit eigenen Rechtsfolgen für alte Rechte):
  nicht modelliert.
* **Allgemeine Gesetze, die hineinreichen:** Die Verjährung nach § 31 VStG ist für Verhalten ab 1. Juli 2013 modelliert (`verjaehrung`);
  Strafbemessung (§ 19 VStG) und Versuch (§ 8 VStG) nicht.
  Ob § 33 AVG und die COVID-19-Gesetze für die Fristen dieses Gesetzes gelten, ist nicht geprüft; das Modell führt beides als offene
  Lesart (siehe Lesarten).
* § 24 Abs 1 (Inkrafttreten der novellierten Bestimmungen) ist nur über § 24 Abs 2 und das Fassungsdatum berücksichtigt.

## Stellen ohne eigene Rechnung

@nicht-modelliert p2/abs1/litb: Begründung durch Übereinkommen; die Genehmigung steht bei Abs 8
@nicht-modelliert p2/abs3: Katalog öffentlicher Interessen, Wertung über die Eingabe oeffentlicheInteresseVerletzt
@nicht-modelliert p2/abs6/satz1: Festsetzung von Art, Inhalt und Umfang, Wertung über die Eingabe abs6Erfuellt
@nicht-modelliert p2/abs6/z1-4: Erfordernisse dieser Festsetzung
@nicht-modelliert p2/abs7: ob das Recht unbegrenzt ist, hängt allein an der Tatfrage eines dauernden Bedürfnisses
@nicht-modelliert p2/abs8/satz1: die Genehmigung ist Wirksamkeitsbedingung, keine weitere Rechnung
@nicht-modelliert p2/abs10/satz1-2: Kreis der Entschädigungsberechtigten und Bemessung nach § 5
@nicht-modelliert p2/abs11/satz1-2: Parteistellung im Verfahren
@nicht-modelliert p16/abs2/satz1: Umlage nach dem Anteilsverhältnis, ohne Zahlen im Gesetz
@nicht-modelliert p16/abs2/satz3: Form und Stelle des Einspruchs
@nicht-modelliert p16/abs2/satz4: die Weiterleitung hängt allein daran, dass dem Einspruch nicht voll entsprochen wird
@nicht-modelliert p22/abs2: privatrechtliche Ansprüche im Straferkenntnis, Verweis auf § 57 VStG

-/

-- Modultabelle: § 2 Abs 2 und Abs 10, § 14 Abs 4, § 16 Abs 2, § 22 Abs 1 und § 24 Abs 2 S.GSG (Einräumung, Fristen, Strafrahmen) | `dreiJahresfrist`, `entschaedigungsfrist`, `zweiWochenFrist`, `strafrahmen`, `faelligkeit`

namespace AustrianLawLean.SbgGSG.Bringungsrecht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)

/-! ## Fassung -/

/-- Beginn der Fassung LGBl Nr 79/2014 (RIS: in Kraft ab dem Monat nach der Kundmachung, für die Texte ab 1. Dezember 2014).

@key p24/abs1 -/
def fassungAb : Datum := ⟨2014, 12, 1⟩

/-- Ob der Tag in der modellierten Fassung liegt: `ja` ab `fassungAb`, sonst `offen` (Vorfassungen nicht modelliert). -/
def inFassung (stichtag : Datum) : Wertung := if Datum.lt stichtag fassungAb then .offen else .ja

/-- Beide Tage in der modellierten Fassung: sonst `offen`. -/
def fassungBeide (a b : Datum) : Wertung :=
  match inFassung a, inFassung b with
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Beginn der Fassung des § 16 (LGBl Nr 90/1971): die zwei Wochen und die Fälligkeit ohne Einspruch rechnen seither gleich. -/
def seit1971 : Datum := ⟨1971, 9, 28⟩

/-- Beide Tage liegen in der Zeit, in der § 16 Abs 2 die zweiwöchige Frist so anordnet. -/
def fristSeit1971 (a b : Datum) : Bool := !Datum.lt a seit1971 && !Datum.lt b seit1971

/-- Ist die Handlung am Tag `tag` in der Frist, die am `beginn` anfängt und rechnerisch am `ende` abläuft? Ein Ende am freien Tag: beide
    Lesarten. Berührt die (auch verschobene) Frist den 22. März bis 30. April 2020, ist eine sonst verspätete Handlung bis zum verlängerten
    Ende `offen` (**Lesart**: die Zeit wird wie bei einem Antrag nach § 2 Abs 1 Z 1 COVID-19-VwBG nicht eingerechnet). Was bis zum
    gewöhnlichen Ende geschieht, bleibt `ja`. -/
def fristErgebnis (beginn ende tag : Datum) : Wertung :=
  GrundverkehrFrist.offenBis (Fristende.rechtzeitigMitOderOhneVerschiebung ende tag)
    (GrundverkehrFrist.beruehrt2020 beginn (Fristende.fristendeAvg33 ende))
    (GrundverkehrFrist.endeMitOderOhne (GrundverkehrFrist.verlaengertAntrag beginn (Fristende.fristendeAvg33 ende))) tag

/-! ## § 2: Einräumung durch die Agrarbehörde und Parteienübereinkommen -/

/-- Das Ergebnis `w` gilt nur für Tage in der modellierten Fassung; davor ist es `offen`. -/
def abFassung (stichtag : Datum) (w : Wertung) : Wertung :=
  match inFassung stichtag with
  | .ja => w
  | _ => .offen

/-- § 2 Abs 2 („ist durch die Agrarbehörde einzuräumen, wenn“): Z 1 die Bewirtschaftung ist erheblich beeinträchtigt, weil keine oder
    nur eine unzulängliche Bringungsmöglichkeit besteht; Z 2 der Nachteil ist nur durch ein Bringungsrecht zu beseitigen oder zu mildern, das
    öffentliche Interessen (§ 2 Abs 3) nicht verletzt und den Erfordernissen des § 2 Abs 6 entspricht. Die Eingaben sind Wertungen.

@key p2/abs2/satz1
@key p2/abs2/z1-2 -/
def voraussetzungenAbs2 (beeintraechtigung nurDurchBringungsrecht oeffentlicheInteresseVerletzt abs6Erfuellt : Wertung) : Wertung :=
  und beeintraechtigung (und nurDurchBringungsrecht (und (nicht oeffentlicheInteresseVerletzt) abs6Erfuellt))

/-- § 2 Abs 5 („darf ein Bringungsrecht nur eingeräumt werden, wenn der Gewerbeinhaber oder Bergbauberechtigte zustimmt“): Führt das Recht durch
    oder über einen Werks- oder Lagerplatz einer gewerblichen Betriebsanlage oder eines Bergbaubetriebes, braucht es die Zustimmung. `ja` heißt
    nur, dass dieser Satz nicht entgegensteht.

@key p2/abs5 -/
def werksplatzHindertNicht (fuehrtUeberWerksplatz zustimmung : Wertung) : Wertung :=
  oder (nicht fuehrtUeberWerksplatz) zustimmung

/-- § 2 Abs 9: Ist mit dem Recht die Errichtung oder Ausgestaltung einer Bringungsanlage verbunden, darf es nur eingeräumt (oder ein
    Übereinkommen nach Abs 8 nur genehmigt) werden, wenn ein zur technischen Beurteilung geeignetes Projekt vorliegt und die Anlage,
    allenfalls mit Auflagen und Bedingungen, den Voraussetzungen des § 3 Abs 2 entspricht (`entsprichtParagraph3`). `ja` heißt nur, dass
    dieser Satz nicht entgegensteht.

@key p2/abs9 -/
def projektHindertNicht (anlageVerbunden geeignetesProjekt entsprichtParagraph3 : Wertung) : Wertung :=
  oder (nicht anlageVerbunden) (und geeignetesProjekt entsprichtParagraph3)

/-- Die nach § 2 Abs 4 erforderlichen Bewilligungen. -/
structure Bewilligungen where
  /-- § 24 Abs 2: Schon vor dem 1. Dezember 2014 hat eine mündliche Verhandlung der Agrarbehörde stattgefunden. -/
  verhandlungVorher : Wertung
  /-- Die Rodungs- und wasserrechtlichen Bewilligungen liegen schon vor (keine nötig: `ja`). -/
  forstWasserLiegtVor : Wertung
  /-- Die Agrarbehörde kann diese Bewilligungen selbst erteilen (§ 2 Abs 4 Satz 1 und 2; keine nötig: `ja`). -/
  forstWasserErteilbar : Wertung
  /-- Die anderen Bewilligungen sind eingeholt (§ 2 Abs 4 Satz 3; keine nötig: `ja`). -/
  andereEingeholt : Wertung

/-- § 2 Abs 4 und § 24 Abs 2: Sind die Bewilligungen gesichert? Ohne frühere mündliche Verhandlung gilt die neue Fassung: Über
    Rodung und Wasser entscheidet die Agrarbehörde mit, die anderen hat sie einzuholen. Mit früherer Verhandlung gilt Abs 4 in der
    Vorfassung (`LSB12002202`): Jede Genehmigung einer anderen Behörde muss vorliegen. Ist die Verhandlung offen, gibt es nur ein
    Ergebnis, wenn beide Fassungen gleich ausgehen.

    @key p2/abs4/satz1-3
    @key p24/abs2
    @nicht-modelliert p2/abs4/satz4: Parteistellung der Agrarbehörde in den anderen Verfahren, keine Voraussetzung der Einräumung -/
def bewilligungenGesichert (b : Bewilligungen) : Wertung :=
  let neu := und b.forstWasserErteilbar b.andereEingeholt
  let alt := und b.forstWasserLiegtVor b.andereEingeholt
  match b.verhandlungVorher with
  | .nein => neu
  | .ja => alt
  | .offen => if neu = alt then neu else .offen

/-- Die Pflicht der Agrarbehörde zur Einräumung: Antrag des Grundeigentümers (§ 2 Abs 1 lit a), die Voraussetzungen des Abs 2, weder
    Abs 5 (Werks- oder Lagerplatz) noch Abs 9 (Projekt) steht entgegen, und die Bewilligungen nach Abs 4 sind gesichert
    (`bewilligungenGesichert`, mit der Übergangsregel des § 24 Abs 2). `stichtag` ist der Tag der Entscheidung.

    @key p2/abs1/satz1
    @key p2/abs1/lita -/
def einraeumungPflicht (stichtag : Datum) (antrag voraussetzungen werksplatz projekt : Wertung) (b : Bewilligungen) : Wertung :=
  abFassung stichtag (und antrag (und voraussetzungen (und werksplatz (und projekt (bewilligungenGesichert b)))))

/-- Keine Bewilligung nötig, keine frühere Verhandlung. -/
def keineBewilligungNoetig : Bewilligungen := ⟨.nein, .ja, .ja, .ja⟩

/-- Ohne Antrag, ohne Voraussetzungen nach Abs 2, ohne nötige Zustimmung, ohne nötiges Projekt oder ohne gesicherte Bewilligungen
    besteht keine Pflicht zur Einräumung. -/
theorem keine_einraeumung_bei_hindernis (stichtag : Datum) (h : inFassung stichtag = .ja) (a v w p : Wertung) (b : Bewilligungen)
    (hn : a = .nein ∨ v = .nein ∨ w = .nein ∨ p = .nein ∨ bewilligungenGesichert b = .nein) :
    einraeumungPflicht stichtag a v w p b = .nein := by
  unfold einraeumungPflicht abFassung
  rw [h]
  generalize bewilligungenGesichert b = g at hn ⊢
  rcases hn with rfl | rfl | rfl | rfl | rfl
  · cases v <;> cases w <;> cases p <;> cases g <;> rfl
  · cases a <;> cases w <;> cases p <;> cases g <;> rfl
  · cases a <;> cases v <;> cases p <;> cases g <;> rfl
  · cases a <;> cases v <;> cases w <;> cases g <;> rfl
  · cases a <;> cases v <;> cases w <;> cases p <;> rfl

/-- Beispiel: Alle Voraussetzungen erfüllt ergibt die Pflicht; führt der Weg über einen Lagerplatz ohne Zustimmung, nicht; fehlt bei einer
    Anlage das Projekt, auch nicht. Fehlt nur die erteilbare, aber noch nicht erteilte Rodungsbewilligung, entscheidet die frühere
    Verhandlung. -/
theorem beispiel_einraeumung :
    voraussetzungenAbs2 .ja .ja .nein .ja = .ja ∧
    voraussetzungenAbs2 .ja .ja .ja .ja = .nein ∧
    einraeumungPflicht ⟨2026, 6, 1⟩ .ja .ja (werksplatzHindertNicht .nein .nein) (projektHindertNicht .ja .ja .ja)
      keineBewilligungNoetig = .ja ∧
    einraeumungPflicht ⟨2026, 6, 1⟩ .ja .ja (werksplatzHindertNicht .ja .nein) .ja keineBewilligungNoetig = .nein ∧
    einraeumungPflicht ⟨2026, 6, 1⟩ .ja .ja .ja (projektHindertNicht .ja .ja .nein) keineBewilligungNoetig = .nein ∧
    einraeumungPflicht ⟨2026, 6, 1⟩ .ja .ja .ja .ja ⟨.nein, .nein, .ja, .ja⟩ = .ja ∧
    einraeumungPflicht ⟨2026, 6, 1⟩ .ja .ja .ja .ja ⟨.ja, .nein, .ja, .ja⟩ = .nein ∧
    einraeumungPflicht ⟨2026, 6, 1⟩ .ja .ja .ja .ja ⟨.offen, .nein, .ja, .ja⟩ = .offen ∧
    einraeumungPflicht ⟨2026, 6, 1⟩ .ja .ja .ja .ja ⟨.offen, .ja, .ja, .ja⟩ = .ja ∧
    einraeumungPflicht ⟨2026, 6, 1⟩ .ja .ja .ja .ja ⟨.nein, .ja, .nein, .ja⟩ = .nein ∧
    einraeumungPflicht ⟨2014, 11, 30⟩ .ja .ja .ja .ja keineBewilligungNoetig = .offen := by
  decide

/-- § 2 Abs 8 Satz 2: Die Genehmigung eines Parteienübereinkommens „ist zu erteilen, wenn“ sein Inhalt öffentlichen Interessen nicht
    widerspricht; bei einer Anlage braucht es außerdem das Projekt nach Abs 9.

@key p2/abs8/satz2 -/
def genehmigungZuErteilen (stichtag : Datum) (widersprichtInteressen projekt : Wertung) : Wertung :=
  abFassung stichtag (und (nicht widersprichtInteressen) projekt)

theorem beispiel_uebereinkommen :
    genehmigungZuErteilen ⟨2026, 6, 1⟩ .nein .ja = .ja ∧
    genehmigungZuErteilen ⟨2026, 6, 1⟩ .ja .ja = .nein ∧
    genehmigungZuErteilen ⟨2026, 6, 1⟩ .nein .nein = .nein := by
  decide

/-! ## § 2 Abs 10 Satz 3 und § 14 Abs 4 Satz 3: Dreijahresfrist -/

/-- Die Dreijahresfrist, nur als Zeitbedingung: ab dem Ereignis `beginn` (Lesart: der Tag zählt nicht mit), Ende am Jahrestag. `geltendAm`
    ist der Tag der Anspruchs- oder Antragstellung. `ja`: die Frist ist eingehalten; `nein`: sie ist versäumt. Notwendige Bedingung:
    ohne eingehaltene Frist kann der Anspruch nicht mehr geltend gemacht werden. Bei `offen` (Fassung, Hemmung 2020 oder Verschiebung)
    ist das Ergebnis `offen`. Ein Ende an einem Samstag, Sonntag oder Feiertag: beide Lesarten (`Fristende.rechtzeitigMitOderOhneVerschiebung`).

@key p14/abs4/satz3 -/
def dreiJahresfrist (beginn geltendAm : Datum) : Wertung :=
  match fassungBeide beginn geltendAm with
  | .ja => fristErgebnis beginn (Datum.plusJahre beginn 3) geltendAm
  | _ => .offen

/-- Entschädigung nach § 2 Abs 10 Satz 3: Umfasst das Bringungsrecht die Errichtung oder Ausgestaltung einer Anlage (`umfasstAnlage`,
    Rechtsfrage aus dem Bescheid), läuft die Frist ab der Bewilligung der Inbetriebnahme oder der unbeanstandeten Überprüfung
    (`inbetriebnahme`); sonst ab der rechtskräftigen Einräumung bzw. der Beendigung der Maßnahmen (`einraeumung`). Geht es um Nachteile aus
    den Maßnahmen (`ausMassnahmen`, dann ist `einraeumung` deren Ende) und hat das Recht ein Anlagenrecht, lässt der Text beide
    Anknüpfungen zu: nur ein übereinstimmendes Ergebnis steht fest. Mit Anlagenrecht und einer `einraeumung` vor dem 1. Dezember 2014 ist
    das Ergebnis `offen`, weil die Vorfassung keine Frist kannte.

@key p2/abs10/satz3 -/
def entschaedigungsfrist (umfasstAnlage ausMassnahmen : Wertung) (einraeumung inbetriebnahme geltendAm : Datum) : Wertung :=
  match umfasstAnlage with
  | .nein => dreiJahresfrist einraeumung geltendAm
  | .offen => .offen
  | .ja =>
    match inFassung einraeumung with
    | .ja =>
      if ausMassnahmen = .nein then dreiJahresfrist inbetriebnahme geltendAm
      else if dreiJahresfrist inbetriebnahme geltendAm = dreiJahresfrist einraeumung geltendAm then
        dreiJahresfrist inbetriebnahme geltendAm
      else .offen
    | _ => .offen

/-- Mit Anlagenrecht zählt die Inbetriebnahme; eine Einräumung vor der Fassung bleibt offen, und bei Nachteilen aus Maßnahmen ist
    das Ergebnis offen, wenn die beiden Anknüpfungen verschieden ausgehen. -/
theorem beispiel_entschaedigungsfrist :
    entschaedigungsfrist .ja .nein ⟨2016, 6, 14⟩ ⟨2016, 6, 14⟩ ⟨2019, 6, 15⟩ = .nein ∧
    entschaedigungsfrist .nein .nein ⟨2016, 6, 14⟩ ⟨2016, 6, 14⟩ ⟨2019, 6, 15⟩ = .nein ∧
    entschaedigungsfrist .offen .nein ⟨2016, 6, 14⟩ ⟨2016, 6, 14⟩ ⟨2019, 6, 14⟩ = .offen ∧
    entschaedigungsfrist .ja .nein ⟨2016, 6, 14⟩ ⟨2016, 6, 20⟩ ⟨2019, 6, 14⟩ = .ja ∧
    entschaedigungsfrist .ja .nein ⟨2012, 1, 1⟩ ⟨2015, 1, 1⟩ ⟨2018, 6, 1⟩ = .offen ∧
    entschaedigungsfrist .ja .ja ⟨2025, 6, 1⟩ ⟨2016, 1, 10⟩ ⟨2025, 7, 1⟩ = .offen := by
  decide +kernel

/-- Ein Anspruch, dessen Dreijahresfrist am Freitag, dem 14. Juni 2019 endet, ist am Tag davor und am Tag selbst rechtzeitig, einen Tag später nicht. -/
theorem beispiel_dreijahresfrist :
    dreiJahresfrist ⟨2016, 6, 14⟩ ⟨2019, 6, 14⟩ = .ja ∧
    dreiJahresfrist ⟨2016, 6, 14⟩ ⟨2019, 6, 15⟩ = .nein := by
  decide +kernel

/-- Endet die Frist am Sonntag, dem 16. Juni 2019, ist der Tag selbst noch rechtzeitig, der Montag, 17. Juni 2019 ist offen (die Lesart mit
    Verschiebung ließe ihn zu, die ohne Verschiebung nicht), am Dienstag nicht mehr. -/
theorem beispiel_dreijahresfrist_wochenende :
    dreiJahresfrist ⟨2016, 6, 16⟩ ⟨2019, 6, 16⟩ = .ja ∧
    dreiJahresfrist ⟨2016, 6, 16⟩ ⟨2019, 6, 17⟩ = .offen ∧
    dreiJahresfrist ⟨2016, 6, 16⟩ ⟨2019, 6, 18⟩ = .nein := by
  decide +kernel

/-- Vor der Fassung (1. Dezember 2014) gibt das Modell keine Antwort. -/
theorem beispiel_dreijahresfrist_vorfassung :
    dreiJahresfrist ⟨2011, 6, 14⟩ ⟨2014, 6, 14⟩ = .offen ∧
    dreiJahresfrist ⟨2013, 6, 14⟩ ⟨2016, 6, 14⟩ = .offen := by
  decide +kernel

/-! ## § 16 Abs 2: Zahlung, Einspruch und Fälligkeit -/

/-- Die zweiwöchige Frist des § 16 Abs 2 ab dem Zugang der Rechnung `zugang` (vorausgesetzt ist eine Rechnung mit der Aufforderung zu zahlen
    oder Einspruch zu erheben; Lesart: der Tag des Zugangs zählt nicht mit; seit dem 1. Dezember 2014 ist der Einspruch schriftlich beim Obmann oder bei der Obfrau zu erheben; `geltendAm`
    ist der Tag des Einlangens bzw. der Zahlung); gleich für die
    Zahlung und für den Einspruch. Ob ein Samstag, Sonntag oder Feiertag das Ende verschiebt, sagt der Text nicht: offen.

@key p16/abs2/satz2 -/
def zweiWochenFrist (zugang geltendAm : Datum) : Wertung :=
  match fristSeit1971 zugang geltendAm with
  | true => fristErgebnis zugang (Datum.plusTage zugang 14) geltendAm
  | false => .offen

/-- Der rechnerische Tag der Fälligkeit ohne Einspruch (§ 16 Abs 2 Satz 5): das Ende der zweiwöchigen Frist, mit beiden Lesarten zur
    Verschiebung. Ein Ende, das nicht feststeht, ist `Ende.offen`. Wurde Einspruch erhoben oder ist das offen (`einspruchErhoben`), gibt
    Satz 5 keine Fälligkeit: `none`.

@key p16/abs2/satz5 -/
def faelligkeit (zugang : Datum) (einspruchErhoben : Wertung) : Option Fristende.Ende :=
  match fristSeit1971 zugang zugang && einspruchErhoben == .nein with
  | true =>
      if GrundverkehrFrist.beruehrt2020 zugang (Fristende.fristendeAvg33 (Datum.plusTage zugang 14)) then none
      else some (Fristende.Ende.aus (Datum.plusTage zugang 14).toTag (Fristende.fristendeAvg33 (Datum.plusTage zugang 14)).toTag)
  | false => none

/-- Rechnung am Montag, dem 1. Juni 2026 zugegangen: Der Einspruch am Montag, dem 15. Juni 2026 ist rechtzeitig, am Dienstag nicht. -/
theorem beispiel_zweiWochenFrist :
    zweiWochenFrist ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = .ja ∧
    zweiWochenFrist ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = .nein := by
  decide +kernel

/-- Ohne Einspruch wird der Betrag mit dem Ende der Frist fällig; hier an einem Montag steht das Ende fest. -/
theorem beispiel_slbg_faelligkeit :
    faelligkeit ⟨2026, 6, 1⟩ .nein = some (.am (⟨2026, 6, 15⟩ : Datum).toTag) ∧
    faelligkeit ⟨2026, 6, 1⟩ .ja = none ∧
    faelligkeit ⟨1971, 6, 1⟩ .nein = none ∧
    zweiWochenFrist ⟨2011, 6, 1⟩ ⟨2011, 6, 15⟩ = .ja ∧
    zweiWochenFrist ⟨1971, 9, 27⟩ ⟨1971, 10, 1⟩ = .offen := by
  decide +kernel

/-- Frühjahr 2020: Die Frist vom 7. März 2020 endet rechnerisch am Samstag, dem 21. März; das verschobene Ende am 23. März fällt in die
    Hemmungszeit, der 24. März ist daher `offen`. Eine vor dem gewöhnlichen Ende liegende Handlung bleibt `ja`; die Dreijahresfrist ab dem
    10. April 2017 ist am 20. Mai 2020 `offen`, 2021 versäumt. -/
theorem sbggsg_beispiel_frist_2020 :
    zweiWochenFrist ⟨2020, 3, 7⟩ ⟨2020, 3, 24⟩ = .offen ∧
    dreiJahresfrist ⟨2018, 1, 10⟩ ⟨2018, 2, 1⟩ = .ja ∧
    dreiJahresfrist ⟨2017, 4, 10⟩ ⟨2020, 5, 20⟩ = .offen ∧
    dreiJahresfrist ⟨2017, 4, 10⟩ ⟨2021, 1, 4⟩ = .nein := by
  decide +kernel

/-! ## § 22 Abs 1: Strafrahmen -/

/-- Die drei Tatbilder des § 22 Abs 1: Z 1 Anlage, Z 2 Hinderung der Organe, Z 3 Zeichen. -/
inductive Verstoss where
  /-- Z 1: Bringungsanlage entgegen dem Gesetz, einer Verordnung oder einem Bescheid errichtet, abgeändert oder benützt (vor dem
  1. Dezember 2014 nur entgegen dem Gesetz). -/
  | anlage
  /-- Z 2: Organe der Agrarbehörde oder Ermächtigte an der Ausübung ihrer Befugnisse gehindert. -/
  | hinderung
  /-- Z 3: Markierungs- oder Grenzzeichen oder sonstige Behelfe beschädigt, entfernt, versetzt oder verändert. -/
  | zeichen
  deriving DecidableEq, Repr

/-- Das Ergebnis: eine Verwaltungsübertretung mit der Obergrenze der Geldstrafe in Cent und der Ersatzfreiheitsstrafe in Tagen; eine
    gerichtlich zu ahndende Tat; kein Verstoß; `offen`. -/
inductive Strafbarkeit where
  /-- Verwaltungsübertretung: Geldstrafe bis zur Obergrenze (in Cent), Ersatzfreiheitsstrafe bis zu so vielen Tagen. -/
  | verwaltungsuebertretung (hoechstbetragCent ersatzTage : Nat)
  /-- Fassung 2002 bis 2014: Geldstrafe bis zur Obergrenze (in Cent) oder, als eigene Strafe, Arrest bis zu so vielen Tagen. -/
  | geldOderArrest (hoechstbetragCent arrestTage : Nat)
  /-- Ein gerichtlich zu ahndender Tatbestand liegt vor: keine Verwaltungsübertretung (§ 22 Abs 1 Schlussteil). -/
  | gerichtlichZuAhnden
  /-- Die Tat ist nicht begangen: keine Verwaltungsübertretung. -/
  | keineUebertretung
  /-- Offen (Tatfrage, gerichtliche Frage oder Fassung). -/
  | offen
  deriving DecidableEq, Repr

/-- Der Strafrahmen des § 22 Abs 1. `tat`: der Tatbestand des § 22 Abs 1 ist erfüllt (Tatfrage: bei Z 1 entgegen dem Gesetz, seit dem 1. Dezember 2014 auch entgegen einer Verordnung oder einem Bescheid; bei Z 2 und 3 die Handlung); `gerichtlich`: ein gerichtlich zu ahndender
    Tatbestand (Rechtsfrage, als Eingabe). `stichtag` ist der Tattag. Ab dem 1. Dezember 2014: Z 1 bis 3.000 € (300 000 Cent), Z 2 und 3 bis
    1.000 € (100 000 Cent), Ersatzfreiheitsstrafe bis zu einer Woche (sieben Tage). Vom 1. Jänner 2002 bis 30. November 2014: Z 1 bis 2.200 € oder
    Arrest bis zu drei Wochen, Z 2 und 3 bis 730 € oder Arrest bis zu einer Woche; die Z 1 erfasste damals nur Verstöße gegen das Gesetz, nicht gegen
    Verordnungen und Bescheide (das ist Teil der Eingabe `tat`). Davor `offen`.

@key p22/abs1/satz1
@key p22/abs1/z1-3
@key p22/abs1/s1 -/
def strafrahmen (v : Verstoss) (tat gerichtlich : Wertung) (stichtag : Datum) : Strafbarkeit :=
  match tat, (if Datum.lt stichtag ⟨2002, 1, 1⟩ then Wertung.offen else .ja), gerichtlich with
  | .nein, _, _ => .keineUebertretung
  | _, .offen, _ => .offen
  | _, .nein, _ => .offen
  | .ja, .ja, .ja => .gerichtlichZuAhnden
  | .offen, .ja, .ja => .offen
  | _, .ja, .offen => .offen
  | .ja, .ja, .nein =>
      if Datum.lt stichtag fassungAb then
        match v with
        | .anlage => .geldOderArrest 220000 21
        | _ => .geldOderArrest 73000 7
      else
        match v with
        | .anlage => .verwaltungsuebertretung 300000 7
        | _ => .verwaltungsuebertretung 100000 7
  | .offen, .ja, .nein => .offen

/-- Beispiel: Z 1 mit 3.000 €, Z 2 mit 1.000 €, und die Gerichtsfrage schließt die Verwaltungsübertretung aus. -/
theorem beispiel_slbg_strafrahmen :
    strafrahmen .anlage .ja .nein ⟨2020, 5, 1⟩ = .verwaltungsuebertretung 300000 7 ∧
    strafrahmen .hinderung .ja .nein ⟨2020, 5, 1⟩ = .verwaltungsuebertretung 100000 7 ∧
    strafrahmen .anlage .ja .ja ⟨2020, 5, 1⟩ = .gerichtlichZuAhnden := by
  decide

/-- Eine Tat, die nicht begangen ist, bleibt straflos, auch wenn die Gerichtsfrage offen ist. Am 30. November 2014 gelten noch die alten
    Strafen, am 1. Dezember 2014 die neuen; eine Tat vor 2002 ist offen. -/
theorem beispiel_slbg_strafrahmen_grenzen :
    strafrahmen .zeichen .nein .offen ⟨2020, 5, 1⟩ = .keineUebertretung ∧
    strafrahmen .zeichen .ja .offen ⟨2020, 5, 1⟩ = .offen ∧
    strafrahmen .anlage .ja .nein ⟨2014, 11, 30⟩ = .geldOderArrest 220000 21 ∧
    strafrahmen .zeichen .ja .nein ⟨2014, 11, 30⟩ = .geldOderArrest 73000 7 ∧
    strafrahmen .anlage .ja .nein ⟨2014, 12, 1⟩ = .verwaltungsuebertretung 300000 7 ∧
    strafrahmen .hinderung .ja .nein ⟨2002, 1, 1⟩ = .geldOderArrest 73000 7 ∧
    strafrahmen .anlage .ja .nein ⟨2001, 12, 31⟩ = .offen := by
  decide

/-- Die Z 1 hat die dreifache Obergrenze der Z 2 und 3 (3.000 € zu 1.000 €), und Z 3 hat die Obergrenze der Z 2. Das gilt für jede Tat,
    die als Verwaltungsübertretung zu ahnden ist, bei einer Tat ab dem 1. Dezember 2014. -/
theorem strafrahmen_drittel (stichtag : Datum) (h : Datum.lt stichtag fassungAb = false)
    (h2 : Datum.lt stichtag ⟨2002, 1, 1⟩ = false) :
    strafrahmen .anlage .ja .nein stichtag = .verwaltungsuebertretung 300000 7 ∧
    strafrahmen .hinderung .ja .nein stichtag = .verwaltungsuebertretung 100000 7 ∧
    strafrahmen .zeichen .ja .nein stichtag = .verwaltungsuebertretung 100000 7 := by
  simp [strafrahmen, h, h2]

/-! ## § 31 VStG: Verjährung der Verwaltungsübertretung nach § 22 -/

/-- Die Verjährung nach § 31 Abs 1 und 2 VStG (`VStG.Verjaehrung.pruefe`) für eine Übertretung des § 22 Abs 1. `beendet` ist der Tag, an dem
    die strafbare Tätigkeit abgeschlossen war oder das Verhalten aufgehört hat: Wer eine Anlage entgegen dem Gesetz benützt, beginnt die Frist
    erst mit dem Ende der Benützung. `none` für Verhalten, das vor dem 1. Juli 2013 endete (damals andere Verfolgungsfrist, nicht gerechnet). -/
def verjaehrung (beendet : Datum) (verfolgungshandlungen : List Nat) (nichtEingerechnet erlassen : Nat) :
    Option VStG.Verjaehrung.Ausgang :=
  if Datum.lt beendet ⟨2013, 7, 1⟩ then none
  else some (VStG.Verjaehrung.pruefe (some (Fristende.argKalender .offen).toKalender) { abgeschlossen := beendet } nichtEingerechnet
    verfolgungshandlungen erlassen)

/-- Beispiel: Die Benützung endet am 4. März 2024. Eine Verfolgungshandlung am 4. März 2025 ist rechtzeitig, am 5. März 2025 nicht mehr. -/
theorem beispiel_slbg_verjaehrung :
    verjaehrung ⟨2024, 3, 4⟩ [(Datum.toTag ⟨2025, 3, 4⟩)] 0 (Datum.toTag ⟨2025, 6, 2⟩) = some .nichtVerjaehrt ∧
    verjaehrung ⟨2024, 3, 4⟩ [(Datum.toTag ⟨2025, 3, 5⟩)] 0 (Datum.toTag ⟨2025, 6, 2⟩) = some .verfolgungsverjaehrt ∧
    verjaehrung ⟨2013, 6, 30⟩ [] 0 0 = none := by
  decide +kernel

end AustrianLawLean.SbgGSG.Bringungsrecht

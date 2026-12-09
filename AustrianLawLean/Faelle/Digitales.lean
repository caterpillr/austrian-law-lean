import AustrianLawLean.NISG.Einstufung
import AustrianLawLean.NISG.Registrierung
import AustrianLawLean.NISG.Meldung
import AustrianLawLean.NISG.Aufsicht
import AustrianLawLean.NISG.Strafen

/-!
# Fall: Ein Rechenzentrum, eine verspätete Registrierung und ein Sicherheitsvorfall

**Fiktiver Fall.** Alle Personen, Unternehmen, Daten und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall oder Unternehmen. Der Fall ist **kein Praxisfall**: Zum NISG 2026 (in Kraft seit 1. Oktober 2026)
gibt es noch keine Rechtsprechung. Fristen nach Monaten und Stunden sind Lesarten (das NISG ordnet keine Fristberechnung an), siehe die Dateiköpfe der Module.

## Sachverhalt

Die erfundene Beispiel-Datenzentrum GmbH betreibt ein Rechenzentrum (Art der Einrichtung nach Anlage 1 NISG 2026) mit 300 Mitarbeitern, hat Sitz in Österreich und gehört zu einer Gruppe mit einem weltweiten Jahresumsatz von 800 Millionen Euro im
vorangegangenen Geschäftsjahr. Ihre Schwestergesellschaft Beispiel-Betriebsservice GmbH (Art nach Anlage 2, 120 Mitarbeiter) gehört zur selben Gruppe. Die Geschäftsführerin Marlene sieht das NISG 2026 am 5. Jänner 2027 erstmals durch und registriert die
Beispiel-Datenzentrum GmbH an diesem Tag bei der Cybersicherheitsbehörde. Am Montag, dem 1. März 2027, um 10:00 Uhr bemerkt der Sicherheitsverantwortliche Jonas einen erheblichen Cybersicherheitsvorfall. Die Frühwarnung geht am Dienstag, dem 2. März 2027,
um 9:00 Uhr hinaus, die Meldung über den Vorfall erst am Freitag, dem 5. März 2027, um 10:00 Uhr. Der Vorfall wird am 20. April 2027 beendet. Die Cybersicherheitsbehörde ordnet eine Ad-hoc-Prüfung an. Die Datenschutzbehörde hat wegen desselben Verhaltens
(Datenpanne) schon eine Geldbuße nach Art 58 Abs 2 lit i DSGVO verhängt.

1. Wie ist die Beispiel-Datenzentrum GmbH eingestuft, und wie die Beispiel-Betriebsservice GmbH?
2. War die Registrierung am 5. Jänner 2027 rechtzeitig, und in welchem Rahmen bewegt sich eine Strafe dafür?
3. Waren Frühwarnung und Meldung rechtzeitig? Wann sind Fortschrittsbericht und Abschlussbericht fällig?
4. In welchem Rahmen bewegt sich eine Strafe für die verspätete Meldung, und was ändert die Geldbuße der Datenschutzbehörde?
5. Darf die Behörde bei der Beispiel-Betriebsservice GmbH ohne Anlass eine Ad-hoc-Prüfung anordnen?

## Was der Fall zeigt

* **Einstufung (`fall_einstufung`):** Eine Einrichtung der Art der Anlage 1 mit 300 Mitarbeitern ist ein großes Unternehmen und eine wesentliche Einrichtung (§ 24 Abs 1 Z 3 mit § 25 Abs 2); die Schwestergesellschaft mit 120 Mitarbeitern in Anlage 2 ist mittelgroß und
  wichtig (§ 24 Abs 2 Z 1). Die Größe wird im Modell je Einrichtung gemessen (`NISG.Einstufung`); das Gesetz rechnet dagegen Daten von Partner- und verbundenen Unternehmen zu (§ 25 Abs 1, außer bei Unabhängigkeit der Netz- und
  Informationssysteme nach Abs 4), was das Modell nicht nachbildet. Bei einer Zurechnung der Gruppe wäre die Betriebsservice GmbH ein großes Unternehmen; wichtig bliebe sie trotzdem (Anlage 2: groß oder mittel), das Ergebnis ändert sich hier also nicht.
* **Registrierung (`fall_registrierung`):** Wer schon am 1. Oktober 2026 wesentlich war, registriert sich innerhalb von drei Monaten, nach der Lesart bis Ablauf des 1. Jänner 2027 (sicherheitshalber bis 31. Dezember 2026). Am 5. Jänner 2027 ist die Registrierung nach dieser Lesart vier Tage
  verspätet; sie wäre auch bei jeder anderen Lesart verspätet (bis 31. Dezember 2026, bis 1. Jänner 2027 oder mit Verschiebung auf den Montag, 4. Jänner 2027). Das ist der Tatbestand des § 45 Abs 4 Z 1 NISG 2026 mit einem Rahmen von bis zu 50 000 Euro (kein Wiederholungsfall). Ob die Geschäftsführerin schuldhaft gehandelt hat, ist eine andere Frage (§ 5 VStG, nicht modelliert).
* **Meldung (`fall_meldung`):** Die Frühwarnung am 2. März 2027 um 9:00 Uhr liegt innerhalb der 24 Stunden (Frist 10:00 Uhr). Die Meldung am 5. März 2027 um 10:00 Uhr ist 24 Stunden verspätet: Die Frist von 72 Stunden ab Kenntnisnahme endete am 4. März 2027 um 10:00 Uhr (1 440 Minuten
  verspätet). Die Frühwarnung verlängert sie nicht.
* **Berichte (`fall_berichte`):** Abschlussbericht einen Monat nach Übermittlung der Meldung (5. April 2027); da der Vorfall an diesem Tag noch andauert (Ende 20. April 2027), ist am 5. April 2027 ein Fortschrittsbericht fällig und der Abschlussbericht
  einen Monat nach der Beendigung der Vorfallsbehandlung, am 20. Mai 2027.
* **Strafrahmen (`fall_strafrahmen`):** Für die verspätete Meldung (§ 45 Abs 1 Z 4) bis zu 16 Millionen Euro (2 % von 800 Millionen Euro sind mehr als 10 Millionen Euro); für die Schwestergesellschaft als wichtige Einrichtung wären es 1,4 %, also 11,2 Millionen Euro (mehr als 7 Millionen Euro).
  Das sind Höchstbeträge, nicht die Strafe; die Bemessung folgt § 44 Abs 6 mit § 39 Abs 7 (nicht modelliert).
* **Sperre durch die Datenschutzbehörde (`fall_dsgvo`):** Hat die Datenschutzbehörde für dasselbe Verhalten schon eine Geldbuße nach Art 58 Abs 2 lit i DSGVO verhängt, darf keine Geldstrafe nach dem NISG verhängt werden (§ 44 Abs 7). Das betrifft die Geldstrafe für die verspätete
  Meldung, wenn dasselbe Verhalten Gegenstand der Geldbuße war; die Registrierung ist ein anderes Verhalten, für sie bleibt der Rahmen von 50 000 Euro.
* **Aufsicht (`fall_aufsicht`):** Die Ad-hoc-Prüfung einer wesentlichen Einrichtung ist nach § 38 Abs 1 Z 5 zulässig. Bei der wichtigen Schwestergesellschaft gibt es ohne begründete Hinweise keine Aufsichtsmaßnahme, auch bei Hinweisen keine Ad-hoc-Prüfung (§ 38 Abs 2).
  Folgt die wesentliche Einrichtung einem Bescheid nach § 39 Abs 2 nicht, kommt auch die Untersagung von Leitungsaufgaben (Abs 4 Z 2) in Betracht, bei der wichtigen nicht.

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026. Der Wortlaut steht in den importierten Modulen `NISG.Einstufung` (§§ 24, 25, 26, 28), `NISG.Registrierung` (§§ 29, 33, 51), `NISG.Meldung` (§§ 34, 35), `NISG.Aufsicht` (§§ 38, 39, 41) und `NISG.Strafen` (§§ 44, 45, 46 NISG 2026).

## Nicht modelliert

* Die Sektoren und Arten der Anlagen 1 und 2 (nur PDF im RIS; Sektor als Eingabe), Verbundunternehmen und die Berechnung der Größe nach dem Unionsrecht, die Beurteilung, ob der Vorfall „erheblich“ ist (§ 35 Abs 2), die Risikomanagementmaßnahmen (§ 32).
* Verschulden, Strafbemessung, Verjährung, Zuständigkeit der Bezirksverwaltungsbehörde, Beschwerde an das Verwaltungsgericht, die Reichweite der Geldbuße der Datenschutzbehörde (ob sie dasselbe Verhalten betrifft, ist hier Annahme des Falls).
* Kein Praxisfall angelegt: Sachverhalt und Zahlen dieses Falls sind erfunden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Digitales

open AustrianLawLean.NISG
open AustrianLawLean.NISG.Einstufung (Einrichtung euro)

/-- Die Beispiel-Datenzentrum GmbH: Anlage 1, 300 Mitarbeiter (Umsatz und Bilanzsumme sind hier ohne Bedeutung, 0 angenommen). -/
def datenzentrum : Einrichtung := Einrichtung.nur ⟨300, 0, 0⟩ .anlage1

/-- Die Beispiel-Betriebsservice GmbH: Anlage 2, 120 Mitarbeiter. -/
def betriebsservice : Einrichtung := Einrichtung.nur ⟨120, 0, 0⟩ .anlage2

/-- Der Vorfall: Kenntnis am Montag, 1. März 2027, 10:00 Uhr, kein Vertrauensdiensteanbieter. -/
def vorfall : Meldung.Vorfall := ⟨Meldung.Zeitpunkt.um ⟨2027, 3, 1⟩ 10 0, false⟩

/-- **Frage:** Wie sind die beiden Gesellschaften eingestuft? **Antwort:** Die Datenzentrum GmbH ist eine wesentliche Einrichtung (große Einrichtung der Anlage 1), die Betriebsservice GmbH eine wichtige (mittlere Einrichtung der Anlage 2). -/
theorem fall_einstufung :
    Einstufung.einstufung datenzentrum = .wesentlich ∧ Einstufung.einstufung betriebsservice = .wichtig := by
  decide

/-- **Frage:** War die Registrierung am 5. Jänner 2027 rechtzeitig, und welcher Rahmen gilt? **Antwort:** Nein, die Frist endet (Lesart) mit Ablauf des 1. Jänner 2027, die Registrierung ist vier Tage verspätet; der Rahmen nach § 45 Abs 4 NISG 2026 ist 50 000 Euro, es ist kein Wiederholungsfall. -/
theorem fall_registrierung :
    Registrierung.registrierungBis (Registrierung.pflichtBeginn Registrierung.inkrafttretenNisg2026 ⟨2026, 10, 1⟩) = ⟨2027, 1, 1⟩ ∧
    Registrierung.pruefeFrist ⟨2027, 1, 1⟩ ⟨2027, 1, 5⟩ = .verspaetet 4 ∧
    Strafen.ausgang ⟨.wesentlich, false, .abs4 .z1Registrierung, euro 800000000, false, false, false⟩ = .hoechstens (euro 50000) := by
  decide +kernel

/-- **Frage:** Waren Frühwarnung und Meldung rechtzeitig? **Antwort:** Die Frühwarnung ja (9:00 Uhr am 2. März 2027, Frist 10:00 Uhr), die Meldung nein: am 5. März 2027 um 10:00 Uhr ist sie genau 1 440 Minuten nach dem Fristende (4. März 2027, 10:00 Uhr) eingegangen. -/
theorem fall_meldung :
    Meldung.pruefeSchritt vorfall .fruehwarnung (Meldung.Zeitpunkt.um ⟨2027, 3, 2⟩ 9 0) = .rechtzeitig ∧
    Meldung.pruefeSchritt vorfall .meldung (Meldung.Zeitpunkt.um ⟨2027, 3, 5⟩ 10 0) = .verspaetet 1440 := by
  decide +kernel

/-- **Frage:** Wann sind Fortschritts- und Abschlussbericht fällig? **Antwort:** Meldung am 5. März 2027, Vorfall bis 20. April 2027: Fortschrittsbericht am 5. April 2027, Abschlussbericht am 20. Mai 2027. -/
theorem fall_berichte :
    Meldung.berichtsfristen ⟨2027, 3, 5⟩ (some ⟨2027, 4, 20⟩) = ⟨some ⟨2027, 4, 5⟩, some ⟨2027, 5, 20⟩⟩ := by
  decide

/-- **Frage:** In welchem Rahmen bewegt sich die Strafe für die verspätete Meldung? **Antwort:** Bis zu 16 Millionen Euro bei der wesentlichen Einrichtung (2 % von 800 Millionen Euro), bei der wichtigen Schwestergesellschaft bis zu 11,2 Millionen Euro (1,4 %). -/
theorem fall_strafrahmen :
    Strafen.ausgang ⟨.wesentlich, false, .abs1 .z4Meldung, euro 800000000, false, false, false⟩ = .hoechstens (euro 16000000) ∧
    Strafen.ausgang ⟨.wichtig, false, .abs1 .z4Meldung, euro 800000000, false, false, false⟩ = .hoechstens (euro 11200000) := by
  decide

/-- **Frage:** Was ändert die Geldbuße der Datenschutzbehörde? **Antwort:** Für das verspätete Melden (dasselbe Verhalten wie bei der Datenpanne, Annahme des Falls) darf keine Geldstrafe nach dem NISG verhängt werden; die verspätete Registrierung bleibt strafbar mit bis zu 50 000 Euro. -/
theorem fall_dsgvo :
    Strafen.ausgang ⟨.wesentlich, false, .abs1 .z4Meldung, euro 800000000, false, false, true⟩ = .gesperrtDurchDsgvo ∧
    Strafen.ausgang ⟨.wesentlich, false, .abs4 .z1Registrierung, euro 800000000, false, false, false⟩ = .hoechstens (euro 50000) := by
  decide

/-- **Frage:** Darf die Behörde ohne Anlass eine Ad-hoc-Prüfung anordnen? **Antwort:** Bei der wesentlichen Datenzentrum GmbH ja, bei der wichtigen Betriebsservice GmbH nein, auch nicht bei Verdacht; bei Verdacht nur die Maßnahmen nach § 38 Abs 1 Z 1 bis 4. -/
theorem fall_aufsicht :
    Aufsicht.aufsichtZulaessig .wesentlich false .adHocPruefung = true ∧
    Aufsicht.aufsichtZulaessig .wichtig false .adHocPruefung = false ∧
    Aufsicht.aufsichtZulaessig .wichtig true .adHocPruefung = false ∧
    Aufsicht.aufsichtZulaessig .wichtig true .kontrolle = true := by
  decide

end AustrianLawLean.Faelle.Digitales

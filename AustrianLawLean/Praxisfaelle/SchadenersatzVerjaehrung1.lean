import AustrianLawLean.ABGB.VerjaehrungSchadenersatz

/-!
# Praxisfall 5: Planungsfehler an Türbändern, Schadenersatz verjährt drei Jahre nach spätester zumutbarer Kenntnis

Der OGH bestätigt, dass die Frist des § 1489 ABGB gegen die Generalplanerin spätestens 2019 zu laufen begann und die Klage vom 8. 2. 2024 daher
verspätet ist; das Modell kommt mit derselben Wertung zum selben Ergebnis.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** OGH 7 Ob 219/25v, 27. 5. 2026 (Beschluss, Revision zurückgewiesen; das Berufungsgericht hatte die Klage
  gegen die Generalplanerin wegen Verjährung abgewiesen)
* **ECLI:** ECLI:AT:OGH0002:2026:0070OB00219.25V.0527.000
* **RIS-Dokumentnummer:** JJT_20260527_OGH0002_0070OB00219_25V0000_000
* **Angewandte Rechtssätze:** RS0034951 (Dokumentnummer des Rechtssatzes `JJR_19241209_OGH0002_0020OB00851_2400000_002`, mehr als hundert
  Folgeentscheidungen): „Die Verjährungsfrist des § 1489 ABGB beginnt mit dem Zeitpunkte zu laufen, in dem dem Geschädigten sowohl der Schaden und
  die Person des Schädigers als auch die Schadensursache bekannt geworden ist.“ RS0034327 (`JJR_19900404_OGH0002_0010OB00535_9000000_001`, mehr als
  hundert Folgeentscheidungen): „Wenn der Geschädigte die für die erfolgversprechende Anspruchsverfolgung notwendigen Voraussetzungen ohne
  nennenswerte Mühe in Erfahrung bringen kann, gilt die Kenntnisnahme schon als in dem Zeitpunkt erlangt, in welchem sie ihm bei angemessener
  Erkundigung zuteil geworden wäre. Dabei ist auf die Umstände des konkreten Falles abzustellen. Die Erkundigungspflicht des Geschädigten darf nicht
  überspannt werden.“
* **Tragende Stelle (RIS-Volltext, Rz 17 und 18):** „Die Ansicht des Berufungsgerichts, die Frist für allfällige Schadenersatzansprüche aus Fehlern in
  der Planung und bei der örtlichen Bauaufsicht habe spätestens 2019 zu laufen begonnen, ist in Hinblick auf die über viele Jahre aufgetretenen
  Probleme mit den Türen, die stets nur vorübergehend beseitigt werden konnten, insbesondere aber angesichts der von der Klägerin vorgelegten
  Mängelliste vom 3. 11. 2011 (RS0121557 [T3]), in der angeführt ist, dass die Türbänder nicht der erforderlichen Lastklasse entsprechen, nicht
  korrekturbedürftig.“ Und: „Im Übrigen wären der Klägerin ohne Überspannung ihrer Erkundigungspflicht bereits mehr als drei Jahre vor Klagseinbringung
  weitere Erkundigungen hinsichtlich der nunmehr geltend gemachten Fehler bei der Planung und der örtlichen Bauaufsicht, also dem vertraglichen
  Aufgabenbereich der Erstbeklagten, zumutbar gewesen.“

## Sachverhalt

Eine Gemeinde (die Klägerin, Rechtsnachfolgerin der Bauherrin) beauftragte eine Generalplanerin (die Erstbeklagte) mit dem Generalplanervertrag vom
9. 2. 2010 mit Planung und örtlicher Bauaufsicht für ein Sozialzentrum, darunter die Türen. Eine Türenlieferantin (die Zweitbeklagte) montierte sie 2011;
in Betrieb ging das Haus am 14. 10. 2011. Ab 2013 gab es immer wieder Probleme mit Türbändern, zwischen 2013 und 2019 beseitigte die Lieferantin sie
mindestens sechs Mal, zuletzt zu einem nicht feststellbaren Zeitpunkt im Jahr 2019. Eine Mängelliste vom 3. 11. 2011 nannte schon die zu geringe
Lastklasse der Türbänder. Am 12. 2. 2021 schrieb die Gemeinde an die Lieferantin, die Einstellungen seien aufgebraucht. Die Generalplanerin wurde am
11. 5. 2022 erstmals kontaktiert; die Klage gegen beide wurde am 8. 2. 2024 eingebracht. Eingesetzt wird nur die Frage der Verjährung des
Schadenersatzanspruchs gegen die Generalplanerin.

## Wertungen des Gerichts

* Kenntnis von Schaden, Schädiger und Ursache (RS0034951) lag **bei zumutbarer Erkundigung spätestens 2019** vor (Rz 17). Das Modell nimmt dafür den
  letzten möglichen Tag, den 31. 12. 2019, als Tag der Kenntnis bei Erkundigung (`Wissen.beiErkundigung`); jeder frühere Tag macht die Frist nur kürzer.
* Eine Erkundigung wäre ohne Überspannung zumutbar gewesen (Rz 18; die Wertung „ohne nennenswerte Mühe“ trifft das Gericht, im Modell der Parameter).
* Von den Daten des Sachverhalts sind nur der Beginn des Schadens („ab 2013“, im Modell der 1. 1. 2013) und der Vertrag (9. 2. 2010, für die lange
  Frist) nicht im Wortlaut festgestellt; beide sind für das Ergebnis ohne Einfluss.

## Ergebnis

Spruch (nach dem Berufungsgericht): Der Anspruch gegen die Erstbeklagte ist verjährt. Modell: Die Klagefrist endet spätestens am 31. 12. 2022; die Klage
vom 8. 2. 2024 ist verspätet. Modell und Gericht stimmen überein. Das Gegenstück zeigt, dass die Entscheidung am Zeitpunkt der Kenntnis hängt: Läge sie
erst am 12. 2. 2021 (Schreiben der Gemeinde), wäre die Klage rechtzeitig.

## Verwendete Module

* `AustrianLawLean.ABGB.VerjaehrungSchadenersatz`: `Fall`, `Wissen`, `ende`, `rechtzeitig`.

## Nicht nachgerechnet

Die Zurechnung der Verbesserungsversuche der Zweitbeklagten an die Erstbeklagte (verneint, Rz 21), die Gewährleistungsansprüche, die Zuständigkeit und die
Kosten. Nicht modelliert ist, ob die Mängelliste vom 3. 11. 2011 für sich schon Kenntnis war; das Gericht stellt auf „spätestens 2019“ ab.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.SchadenersatzVerjaehrung1

open AustrianLawLean.ABGB.VerjaehrungSchadenersatz
open AustrianLawLean.AVG.Fristen

/-- Kenntnis bei zumutbarer Erkundigung spätestens im Jahr 2019, im Modell der 31. 12. 2019 (Rz 17). -/
def spaetestens2019 : Wissen := { beiErkundigung := some ⟨2019, 12, 31⟩ }

/-- Der Sachverhalt: Generalplanervertrag 9. 2. 2010, Probleme ab 2013, Kenntnis bei Erkundigung spätestens 31. 12. 2019. -/
def tueren : Fall :=
  { handlung := ⟨2010, 2, 9⟩, schadenseintritt := ⟨2013, 1, 1⟩,
    schaden := spaetestens2019, schaediger := spaetestens2019, ursache := spaetestens2019 }

/-- Tag der Klage: 8. 2. 2024. -/
def klagetag : Tag := tagNr 2024 2 8

/-- **Frage:** Ist die am 8. 2. 2024 eingebrachte Klage gegen die Generalplanerin verspätet, wenn die Gemeinde bei zumutbarer Erkundigung spätestens 2019 Kenntnis von Schaden, Schädiger und Ursache hatte? **Antwort:** Ja, die Frist von drei Jahren endete spätestens am 31. 12. 2022; so hat es der OGH entschieden (7 Ob 219/25v). -/
theorem tueren_wie_entschieden :
    ende tueren ≤ tagNr 2022 12 31 ∧ rechtzeitig tueren klagetag = false := by
  decide

/-- Gegenstück mit anderem Zeitpunkt der Kenntnis. -/
def tueren2021 : Fall :=
  { tueren with
    schaden := { tatsaechlich := some ⟨2021, 2, 12⟩ },
    schaediger := { tatsaechlich := some ⟨2021, 2, 12⟩ },
    ursache := { tatsaechlich := some ⟨2021, 2, 12⟩ } }

/-- **Frage:** Wäre dieselbe Klage rechtzeitig gewesen, wenn die Gemeinde erst am 12. 2. 2021 Kenntnis von Schaden, Schädiger und Ursache erlangt hätte? **Antwort:** Ja, im Modell endet die Frist dann am 12. 2. 2024; das ist eine Rechnung des Modells, keine Aussage des Gerichts über diesen anderen Sachverhalt. -/
theorem tueren_gegenstueck : rechtzeitig tueren2021 klagetag = true := by
  decide

end AustrianLawLean.Praxisfaelle.SchadenersatzVerjaehrung1

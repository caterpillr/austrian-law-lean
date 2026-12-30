import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Heeresdisziplinargesetz 2014: Verjährung (§ 3) und Überprüfung nach dem Einsatz (§ 82 Abs 5 und 6 HDG 2014)

Keine Rechtsauskunft. Siehe README.

Bund, Gesetzesnummer 20008766 (BGBl. I Nr. 2/2014 idF). Modelliert wird die Fassung des § 3, die
seit dem 9. Juli 2019 gilt (Dokumentnummer `NOR40215958`); der Text dieser Fassung ist im RIS
abgefragt, die Vorfassung vom 22. Jänner 2014 bis 8. Juli 2019 (`NOR40160826`) ist hier nicht gelesen.

Fassung: RIS, Bundesrecht, Heeresdisziplinargesetz 2014, Gesetzesnummer `20008766`: § 3 (`NOR40215958`), § 23 (`NOR40215965`),
§ 82 (`NOR40215988`). Abgerufen am 30. Dezember 2026.

## Geltungsbeginn

Die modellierte Fassung gilt für Vorgänge ab dem 9. Juli 2019 (`geltungsbeginn`). Kenntnis, Ende der
Pflichtverletzung, Einleitung und Bestrafung müssen alle auf oder nach diesem Tag liegen; sonst
antwortet das Modell `offen` (Vorfassung nicht modelliert). Übergangsrecht im Sinn von § 90 HDG
betrifft Kommissionsverfahren vor 2014 und die bei der Disziplinarkommission anhängigen Verfahren, für die nach § 90 Abs 3 bis
30. September 2020 die alte Rechtslage weiter gilt. An § 3 änderte die 2. Dienstrechts-Novelle 2019 laut § 89 Abs 3 nur Abs 4 Z 2, der
hier nicht modelliert ist.

## Zitate

* **§ 3 Abs 1 HDG 2014 (`NOR40215958`):** „Ein Verdächtiger darf wegen einer Pflichtverletzung nur bestraft werden, wenn gegen ihn ein
  Disziplinarverfahren eingeleitet wurde 1. innerhalb von sechs Monaten ab dem Zeitpunkt, an dem die Pflichtverletzung einer für den
  Verdächtigen in Betracht kommenden Disziplinarbehörde zur Kenntnis gelangt ist, und 2. innerhalb von drei Jahren seit Beendigung der
  Pflichtverletzung.“
* **§ 82 Abs 5 Satz 1 HDG 2014:** „Wurde während eines Einsatzes 1. eine gegen den Bestraften nur im Einsatz zulässige Disziplinarstrafe
  oder 2. die Disziplinarstrafe der Unfähigkeit zur Beförderung oder der Degradierung gegen einen Soldaten, der dem Bundesheer auf
  Grund eines Dienstverhältnisses angehört, von einer Disziplinarbehörde rechtskräftig verhängt, so ist diese Entscheidung auf Antrag
  des Bestraften nach Beendigung des Einsatzes zu überprüfen.“
* **§ 82 Abs 6 Satz 1 HDG 2014:** „Der Antrag auf Überprüfung nach Abs. 5 ist binnen vier Wochen nach Beendigung des Einsatzes bei der zur
  Entscheidung zuständigen Disziplinarbehörde einzubringen.“
* **§ 23 HDG 2014 (Auszug):** Im Kommandanten- und im Senatsverfahren gelten unter anderem die „§§ 32 und 33 (Fristen)“ des AVG, soweit
  dieses Gesetz nichts anderes bestimmt.
* **§ 3 Abs 2 HDG 2014:** „Ein Beschuldigter darf wegen einer Pflichtverletzung nur innerhalb von drei Jahren nach Einleitung des
  Verfahrens bestraft werden. Nach Ablauf dieser Frist gilt das Disziplinarverfahren als eingestellt.“

## Rechtsprechung

Gefunden (VwGH, HDG 2014 § 3): **VwGH Ra 2016/09/0113, 23. 2. 2017, ECLI:AT:VWGH:2017:RA2016090113.L01** und **VwGH Ra 2017/09/0050,
22. 2. 2018, ECLI:AT:VWGH:2018:RA2017090050.L01** (gleichlautender Rechtssatz): Durch einen rechtskräftig ergangenen und bezüglich der
Vorwürfe ausreichend konkreten Einleitungsbeschluss wird ungeachtet seiner allfälligen Fehlerhaftigkeit die Verjährungsfrist im
Disziplinarverfahren wirksam unterbrochen. Das Modell nimmt dies nicht vorweg: `einleitung` ist das Datum, das die Eingabe liefert.
**VwGH Ra 2021/09/0040, 26. 3. 2021, ECLI:AT:VWGH:2021:RA2021090040.L01** (Rechtssatz): Die rechtzeitige Einleitung des
Kommandantenverfahrens wahrt die Frist des § 3 Abs 1 Z 1, wenn es ex lege als eingestellt gilt (§ 62 Abs 4); das Modell nimmt das Datum
der Einleitung als gegeben hin und rechnet die Kontinuität nicht selbst nach.
Weitere Entscheidung VwGH Ra 2026/09/0024 (13. 5. 2026) betrifft die Suspendierung und ist nicht modelliert. Eine gezielte Abfrage nach
§ 3 ist nicht gemacht; die Entscheidungen stammen aus der Abfrage des Themas.

## Befunde

* Die Fristen des § 3 Abs 1 Z 1 und Z 2 sind **kumulativ** („und“): Eine Einleitung ist nur rechtzeitig, wenn sie innerhalb
  beider Fristen liegt (`einleitungRechtzeitig_ja_gdw`, mit den weiteren Bedingungen Fassung und Einleitung nicht vor der Kenntnis).
* Die Einleitungsfristen allein antworten nie `nein` (`einleitungRechtzeitig_nie_nein`): Hemmung (§ 3 Abs 4), die Verlängerung durch eine strafgerichtliche Frist (§ 3 Abs 3) und
  eine Verschiebung des Fristendes (siehe unten) können jede Frist verlängern. Eine verstrichene Frist ist daher `offen`, nicht `nein`.
  Ein `nein` gibt es nur dort, wo der Text eine Voraussetzung nennt, die feststeht: eine Bestrafung vor der Einleitung, oder bei einer
  vor einem Einsatz begangenen Pflichtverletzung eine Einleitung oder Bestrafung während dieses Einsatzes (§ 82 Abs 1 und 2).
* Die sechsmonatige Frist (Z 1) entfällt nach § 3 Abs 3 Satz 2, wenn eine längere strafrechtliche Verjährung gilt. Das Modell
  nimmt Abs 3 nicht an; daher bleibt ein Verstoß gegen Z 1 `offen`.

## Nicht modelliert

* @nicht-modelliert 20008766/p3/abs3: strafrechtliche Verjährungsfrist nach StGB (setzt eine Verurteilung voraus, Ergebnis `offen`)
* @nicht-modelliert 20008766/p3/abs4: Hemmung der Fristen (keine Tageszählung, Ergebnis `offen`)
* @nicht-modelliert 20008766/p82/abs3: Ende der Sonderregeln für Verfahren über eine Tat im Einsatz (Lage ist Eingabe in `HDG.Strafrahmen`)
* @nicht-modelliert 20008766/p82/abs4: Ersatzgeldstrafe statt nicht vollstreckter Strafen nach dem Einsatz
* @nicht-modelliert 20008766/p82/abs5/s1/satz2-3: zuständige Disziplinarbehörde für die Überprüfung
* @nicht-modelliert 20008766/p82/abs6/satz2-4: Verfahren der Überprüfung und Entscheidungsmöglichkeiten
* @nicht-modelliert 20008766/p82/abs6/z1-2: die beiden Entscheidungsmöglichkeiten
* @nicht-modelliert 20008766/p82/abs6/s1/satz1-2: Schranke für die schwersten Strafen und Schriftlichkeit
* @nicht-modelliert 20008766/p23: Anwendung des AVG; die §§ 32 und 33 AVG sind in `ueberpruefungsantragRechtzeitig` berücksichtigt
* @nicht-modelliert 20008766/p82/abs7: Gutmachung und Entschädigung nach dem StEG 2005
* @nicht-modelliert 20008766/p82/abs8: Überprüfung durch Angehörige nach dem Tod (eigene Fristen)
* @nicht-modelliert 20008766/p82/abs9-12: Vergleichsmaßstab, Ernennung, Dienstenthebung, Verbindung von Verfahren
* **§ 82 Abs 6, COVID-Fristenregeln 2020:** Berührt die Frist die Zeit vom 22. März bis 30. April 2020, ist nach dem Ende `offen`.
* **§ 3 Abs 3 HDG:** die strafrechtliche Verjährungsfrist nach §§ 57, 58 StGB als Ersatz für die Dreijahresfrist und die Entfallung der
  Halbjahresfrist. Setzt eine Verurteilung voraus, daher `offen`.
* **§ 3 Abs 4 HDG:** Hemmung (Verfahren vor VfGH, VwGH, Verwaltungsgericht; Strafanzeige bis Mitteilung der Staatsanwaltschaft;
  Strafverfahren; PVG § 28; EuGH-Vorabentscheidung). Keine Tageszählung, daher `offen`.
* **Ende der Frist an einem Sonntag oder Feiertag:** § 3 HDG enthält keine Verschiebungsregel. Ob § 903 ABGB für die
  Verjährungsfrist gilt (vgl. ABGB-Modul), ist nicht gerechnet: nach dem rechnerischen Ende ist das Ergebnis `offen`.
* **§ 3 Abs 2 HDG, Einstellungsfolge:** die Rechtsfolge ‚gilt als eingestellt‘ ist nicht als eigener Ausgang modelliert.
* **Vorfassung vom 22. Jänner 2014 bis 8. Juli 2019** (`NOR40160826`): nicht gelesen, Ergebnis `offen`.
* **Zeitraum 22. März bis 30. April 2020 (COVID-19-Fristenregeln):** nicht geprüft. Ob die Fristenregeln der COVID-19-Gesetze die
  Verfolgungsfrist des § 3 berühren, ist an keiner Quelle nachgelesen; das Modell gibt deshalb nie `nein`, sondern `offen`, wo eine Frist
  verstrichen ist.
* **Einsatz (§ 82 Abs 1 und 2 HDG):** Für Pflichtverletzungen, die vor einem Einsatz begangen wurden, ist die Einleitung während des
  Einsatzes nicht zulässig, und ein schon eingeleitetes Verfahren ist bis zum Ende des Einsatzes unterbrochen. Die Eingabe `vorEinsatz`
  von `bestrafungFristgerecht` bildet das ab; `einleitungRechtzeitig` prüft nur die Fristen des § 3. Die Hemmung der Fristen ist nicht gerechnet.
* **Weitere Voraussetzungen einer Bestrafung:** Unterbrechung des Verfahrens (§ 5 Abs 3), Einstellung ex lege (§ 62 Abs 4) und die
  Regeln bei Ausscheiden aus dem Dienst (§ 85 Abs 7) sind nicht modelliert; `bestrafungFristgerecht` sagt nichts über sie.
* **Verfahrensfristen (§ 23 HDG, AVG §§ 32 und 33):** Ob die Fristenregeln des AVG für die Frist des § 3 gelten, ist eine offene Lesart;
  das Modell rechnet nur Kalendertage ohne Verschiebung.
* **Einleitung mit Wiederaufnahme (§ 36 Abs 6 HDG):** nicht modelliert.
* **§ 31 HDG (Dienstweg):** die Tage des Dienstweges laufen nicht in die Frist; sie sind als Eingabe nicht modelliert.

## Fassung und Rechnung

Die Frist des § 3 Abs 1 Z 1 („sechs Monate“) rechnet das Modell mit `Datum.plusMonate` (gleicher Tag des sechsten Monats danach,
bei Monatsende nach der Klemmregel von `Datum.plusMonate`). Die Dreijahresfrist („drei Jahre“) rechnet es mit `Datum.plusJahre`.
Dass der letzte Tag mit dem Tag gleicher Zahl endet, ist eine Lesart (Zählweise im Wortlaut nicht geregelt).
-/

-- Modultabelle: § 3 und § 82 Abs 5 und 6 HDG 2014 (Verfolgung und Bestrafung, Überprüfung nach dem Einsatz; Fassung seit 9. Juli 2019) | `einleitungRechtzeitig_ja_gdw`, `einleitungRechtzeitig_nie_nein`, `ueberpruefungsfrist_vier_wochen`

namespace AustrianLawLean.HDG.Verjaehrung

open AustrianLawLean.Grundlagen

/-- Beginn der modellierten Fassung des § 3 HDG 2014 (`NOR40215958`): 9. Juli 2019. -/
def geltungsbeginn : Datum := ⟨2019, 7, 9⟩

/-- Die Halbjahresfrist des § 3 Abs 1 Z 1 HDG 2014: sechs Monate ab Kenntnis (Lesart: `plusMonate`). -/
def halbjahresfristEnde (kenntnis : Datum) : Datum := Datum.plusMonate kenntnis 6

/-- Die Dreijahresfrist des § 3 Abs 1 Z 2 HDG 2014: drei Jahre seit Beendigung (Lesart: `plusJahre`). -/
def dreijahresfristEnde (beendigung : Datum) : Datum := Datum.plusJahre beendigung 3

/-- Die Dreijahresfrist des § 3 Abs 2 HDG 2014: drei Jahre nach Einleitung. -/
def bestrafungsfristEnde (einleitung : Datum) : Datum := Datum.plusJahre einleitung 3

/-- Eine Frist ist eingehalten, wenn das Ereignis am oder vor dem rechnerischen Ende liegt; nach dem Ende
    bleibt es `offen` (Hemmung und Verschiebung nicht gerechnet, siehe Kopf). -/
def eingehalten (ende ereignis : Datum) : Grundlagen.Wertung.Wertung :=
  if Datum.le ereignis ende then .ja else .offen

/-- Alle genannten Daten liegen in der modellierten Fassung (ab `geltungsbeginn`). -/
def inFassung (ds : List Datum) : Bool := ds.all (fun d => Datum.le geltungsbeginn d)

/-- Einleitung des Disziplinarverfahrens nach § 3 Abs 1 HDG 2014 (Z 1 und Z 2, kumulativ). Eingaben: Tag der Kenntnis durch eine
    Disziplinarbehörde (Z 1), Tag der Beendigung der Pflichtverletzung (Z 2), Tag der Einleitung. Vor `geltungsbeginn` und bei einer
    Einleitung vor der Kenntnis (unmögliche Eingabe) `offen`.
    @key 20008766/p3/abs1/satz1
    @key 20008766/p3/abs1/z1
    @key 20008766/p3/abs1/z2 -/
def einleitungRechtzeitig (kenntnis beendigung einleitung : Datum) : Grundlagen.Wertung.Wertung :=
  if inFassung [kenntnis, beendigung, einleitung] && Datum.le kenntnis einleitung then
    Grundlagen.Wertung.Wertung.und (eingehalten (halbjahresfristEnde kenntnis) einleitung)
      (eingehalten (dreijahresfristEnde beendigung) einleitung)
  else .offen

/-- Bestrafung nach § 3 Abs 2 HDG 2014: nur nach der Einleitung und innerhalb von drei Jahren danach. Bestrafung vor der Einleitung
    ist `nein` (das Gesetz verlangt die Einleitung als Voraussetzung). Vor `geltungsbeginn` `offen`.
    @key 20008766/p3/abs2/satz1
    @key 20008766/p3/abs2/satz2 -/
def bestrafungRechtzeitig (einleitung bestrafung : Datum) : Grundlagen.Wertung.Wertung :=
  if inFassung [einleitung, bestrafung] then
    if Datum.le einleitung bestrafung then eingehalten (bestrafungsfristEnde einleitung) bestrafung
    else .nein
  else .offen

/-- Ist die Bestrafung nach den Fristen des § 3 Abs 1 und 2 HDG 2014 und nach § 82 Abs 1 und 2 noch möglich? Eingabe `vorEinsatz`: Die
    Pflichtverletzung wurde vor einem Einsatz begangen, und Einleitung oder Bestrafung fällt in diesen Einsatz (dann `nein`). Eine
    Bestrafung vor der Einleitung ist immer `nein`. Über andere Voraussetzungen (§§ 5 Abs 3, 62 Abs 4, 85 Abs 7), Hemmung und § 3 Abs 3
    sagt die Funktion nichts.
    @key 20008766/p82/abs1
    @key 20008766/p82/abs2 -/
def bestrafungFristgerecht (kenntnis beendigung einleitung bestrafung : Datum) (vorEinsatz : Grundlagen.Wertung.Wertung) :
    Grundlagen.Wertung.Wertung :=
  if inFassung [einleitung, bestrafung] && !Datum.le einleitung bestrafung then .nein
  else match vorEinsatz with
  | .nein => Grundlagen.Wertung.Wertung.und (einleitungRechtzeitig kenntnis beendigung einleitung)
      (bestrafungRechtzeitig einleitung bestrafung)
  | .ja => if inFassung [einleitung, bestrafung] then .nein else .offen
  | .offen => .offen

/-- § 82 Abs 5: Ist die rechtskräftig verhängte Strafe nach dem Einsatz auf Antrag zu überprüfen? `verhaengtImEinsatz` und
    `rechtskraeftig` sind Voraussetzungen; dazu eine nur im Einsatz zulässige Strafe, oder die Unfähigkeit zur Beförderung oder
    Degradierung gegen einen Soldaten auf Grund eines Dienstverhältnisses.
    @key 20008766/p82/abs5/satz1
    @key 20008766/p82/abs5/z1
    @key 20008766/p82/abs5/z2
    @key 20008766/p82/abs5/s1/satz1 -/
def ueberpruefbar (verhaengtImEinsatz rechtskraeftig nurImEinsatzZulaessig befoerderungsStrafe dienstverhaeltnis : Bool) : Bool :=
  verhaengtImEinsatz && rechtskraeftig && (nurImEinsatzZulaessig || (befoerderungsStrafe && dienstverhaeltnis))

/-- § 82 Abs 6 Satz 1: Ist der Überprüfungsantrag binnen vier Wochen nach Beendigung des Einsatzes eingebracht? Das Ende wird nach
    § 33 Abs 2 AVG (§ 23 HDG) auf den nächsten Werktag verschoben; `eingebracht` ist der Tag, der nach § 33 Abs 3 AVG zählt (bei Post die
    Aufgabe). Vor dem 9. Juli 2019, vor dem Einsatzende und bei berührten COVID-Regeln nach dem Ende `offen`.
    @key 20008766/p82/abs6/satz1 -/
def ueberpruefungsantragRechtzeitig (einsatzEnde eingebracht : Datum) : Grundlagen.Wertung.Wertung :=
  if Datum.lt einsatzEnde geltungsbeginn || Datum.lt eingebracht einsatzEnde then .offen
  else
    let ende := Grundlagen.Fristende.fristendeAvg33 (Datum.plusTage einsatzEnde 28)
    if Datum.le eingebracht ende then .ja
    else if Datum.le einsatzEnde ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende then .offen
    else .nein

/-! ## Beispiele und Sätze -/

/-- Vier Wochen: Einsatzende Montag, 1. März 2021, Frist bis Montag, 29. März 2021. -/
theorem ueberpruefungsfrist_vier_wochen :
    ueberpruefungsantragRechtzeitig ⟨2021, 3, 1⟩ ⟨2021, 3, 29⟩ = .ja ∧
      ueberpruefungsantragRechtzeitig ⟨2021, 3, 1⟩ ⟨2021, 3, 30⟩ = .nein := by decide +kernel

/-- Ende am Sonntag, 28. März 2021 (Einsatzende 28. Februar): am Montag noch rechtzeitig, am Dienstag nicht. -/
example : ueberpruefungsantragRechtzeitig ⟨2021, 2, 28⟩ ⟨2021, 3, 29⟩ = .ja ∧
    ueberpruefungsantragRechtzeitig ⟨2021, 2, 28⟩ ⟨2021, 3, 30⟩ = .nein := by decide +kernel
/-- Vor der Fassung, vor dem Einsatzende und in der COVID-Zeit offen. -/
example : ueberpruefungsantragRechtzeitig ⟨2019, 7, 8⟩ ⟨2019, 7, 20⟩ = .offen ∧
    ueberpruefungsantragRechtzeitig ⟨2019, 7, 9⟩ ⟨2019, 8, 6⟩ = .ja ∧
    ueberpruefungsantragRechtzeitig ⟨2021, 3, 1⟩ ⟨2021, 2, 28⟩ = .offen ∧
    ueberpruefungsantragRechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 6, 1⟩ = .offen ∧
    ueberpruefungsantragRechtzeitig ⟨2020, 5, 1⟩ ⟨2020, 6, 1⟩ = .nein := by decide +kernel
example : ueberpruefbar true true true false false = true ∧ ueberpruefbar true true false true true = true ∧
    ueberpruefbar true true false true false = false ∧ ueberpruefbar true true false false true = false ∧
    ueberpruefbar true false true true true = false ∧ ueberpruefbar false true true true true = false := by decide

/-- Beispiel: Kenntnis am 10. Jänner 2020, Ende am 1. Dezember 2019, Einleitung am 10. Juli 2020 (die Halbjahresfrist endet am 10. Juli 2020). -/
example : einleitungRechtzeitig ⟨2020, 1, 10⟩ ⟨2019, 12, 1⟩ ⟨2020, 7, 10⟩ = .ja := by decide

/-- Beispiel: dieselbe Einleitung einen Tag später: die Halbjahresfrist ist verstrichen, nicht `nein` (Hemmung nicht gerechnet). -/
example : einleitungRechtzeitig ⟨2020, 1, 10⟩ ⟨2019, 12, 1⟩ ⟨2020, 7, 11⟩ = .offen := by decide

/-- Beispiel: die Dreijahresfrist ist eine eigene Grenze: Ende 1. August 2019, Einleitung am letzten Tag der Frist (1. August 2022). -/
example : einleitungRechtzeitig ⟨2022, 7, 1⟩ ⟨2019, 8, 1⟩ ⟨2022, 8, 1⟩ = .ja := by decide

/-- Beispiel: vor dem Geltungsbeginn (Kenntnis am 8. Juli 2019) ist nichts entschieden. -/
example : einleitungRechtzeitig ⟨2019, 7, 8⟩ ⟨2019, 7, 8⟩ ⟨2019, 8, 1⟩ = .offen := by decide

/-- Beispiel: Kenntnis und Ende am 1. Februar 2021, Einleitung am 1. März 2021, Bestrafung am 1. März 2022 (§ 3 Abs 1 und 2 HDG,
    alle Fristen eingehalten). -/
example : bestrafungFristgerecht ⟨2021, 2, 1⟩ ⟨2021, 2, 1⟩ ⟨2021, 3, 1⟩ ⟨2022, 3, 1⟩ .nein = .ja := by decide

/-- Beispiel: Bestrafung vor der Einleitung (1. 1. 2021 bei Einleitung 1. 3. 2021) ist `nein`. -/
example : bestrafungRechtzeitig ⟨2021, 3, 1⟩ ⟨2021, 1, 1⟩ = .nein := by decide

/-- Beispiel: vor einem Einsatz begangen und währenddessen verfolgt (§ 82 Abs 1) `nein`; Bestrafung vor der Einleitung `nein`, auch wenn
    der Einsatz ungeklärt ist. -/
example : bestrafungFristgerecht ⟨2021, 2, 1⟩ ⟨2021, 2, 1⟩ ⟨2021, 3, 1⟩ ⟨2022, 3, 1⟩ .ja = .nein ∧
    bestrafungFristgerecht ⟨2021, 2, 1⟩ ⟨2021, 2, 1⟩ ⟨2021, 3, 1⟩ ⟨2021, 1, 1⟩ .offen = .nein := by decide

/-- Beispiel: Einleitung vor der Kenntnis ist eine unmögliche Eingabe (`offen`). -/
example : einleitungRechtzeitig ⟨2021, 3, 1⟩ ⟨2021, 2, 1⟩ ⟨2021, 2, 15⟩ = .offen := by decide

/-- Beispiel: Einsatz nicht festgestellt `offen`. -/
example : bestrafungFristgerecht ⟨2021, 2, 1⟩ ⟨2021, 2, 1⟩ ⟨2021, 3, 1⟩ ⟨2022, 3, 1⟩ .offen = .offen := by decide

/-- **Satz:** `einleitungRechtzeitig` antwortet genau dann `ja`, wenn alle Daten in der Fassung liegen, die Einleitung nicht vor der
    Kenntnis liegt und sie beide Fristen des § 3 Abs 1 HDG wahrt. -/
theorem einleitungRechtzeitig_ja_gdw (kenntnis beendigung einleitung : Datum) :
    einleitungRechtzeitig kenntnis beendigung einleitung = .ja ↔
      inFassung [kenntnis, beendigung, einleitung] = true ∧ Datum.le kenntnis einleitung = true ∧
        Datum.le einleitung (halbjahresfristEnde kenntnis) = true ∧
        Datum.le einleitung (dreijahresfristEnde beendigung) = true := by
  unfold einleitungRechtzeitig eingehalten
  cases hf : inFassung [kenntnis, beendigung, einleitung] <;> cases hk : Datum.le kenntnis einleitung <;>
    cases h1 : Datum.le einleitung (halbjahresfristEnde kenntnis) <;>
    cases h2 : Datum.le einleitung (dreijahresfristEnde beendigung) <;>
    simp [Grundlagen.Wertung.Wertung.und]

/-- **Satz:** Die Einleitungsfristen allein ergeben nie `nein`. -/
theorem einleitungRechtzeitig_nie_nein (kenntnis beendigung einleitung : Datum) :
    einleitungRechtzeitig kenntnis beendigung einleitung ≠ .nein := by
  unfold einleitungRechtzeitig eingehalten
  cases inFassung [kenntnis, beendigung, einleitung] <;> cases Datum.le kenntnis einleitung <;>
    cases Datum.le einleitung (halbjahresfristEnde kenntnis) <;>
    cases Datum.le einleitung (dreijahresfristEnde beendigung) <;>
    simp [Grundlagen.Wertung.Wertung.und]

/-- Beispiel für den Satz: Kenntnis 10. Jänner 2020, Einleitung 10. Juli 2020, Ende 1. Dezember 2019 erfüllen die Voraussetzungen. -/
example : einleitungRechtzeitig ⟨2020, 1, 10⟩ ⟨2019, 12, 1⟩ ⟨2020, 7, 10⟩ = .ja :=
  (einleitungRechtzeitig_ja_gdw _ _ _).mpr (by decide)

/-- Antrag am Tag des Einsatzendes; Ränder der COVID-Regeln. Die Grenze 22. März trifft nie ein Fristende, weil sie auf einen Sonntag
    fällt: Mutanten, die sie um einen Tag verschieben, ändern kein Ergebnis. -/
example : ueberpruefungsantragRechtzeitig ⟨2021, 3, 1⟩ ⟨2021, 3, 1⟩ = .ja ∧
    ueberpruefungsantragRechtzeitig ⟨2020, 4, 30⟩ ⟨2020, 7, 1⟩ = .offen ∧
    ueberpruefungsantragRechtzeitig ⟨2020, 2, 21⟩ ⟨2020, 6, 1⟩ = .nein := by decide +kernel

end AustrianLawLean.HDG.Verjaehrung

import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# OÖ: Verfahren zur Bestellung der Patientenvertretung (VO Gesetzesnummer 20000312)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 1. Jänner 2027 (Gesetzesnummer `20000312`): § 1 (`LOO40005254`, seit 2004-10-30), § 2 (`LOO40007836`,
seit 2007-07-26; davor `LOO40005255`), § 3 (`LOO40005256`, seit 2004-10-30), § 4 (`LOO40009648`, seit 2009-07-01; davor `LOO40007837`
2007-07-26 bis 2009-06-30 und `LOO40005257` 2004-10-30 bis 2007-07-25), § 5 und § 6 (seit 2007-07-26; § 6 durch LGBl. Nr. 65/2007
entfallen), § 7 (seit 2004-10-30). Die Vorfassung LGBl. Nr. 68/1990 ist nicht gelesen.
Die Funktionen mit Stichtag antworten vor dem 30. Oktober 2004 `offen`, die Voraussetzungen des § 2 vor dem 26. Juli 2007 ebenso (eigene
Fassung, nicht gelesen). `fristgerecht` und `verlautbarungVollstaendig` haben keinen Stichtag: sie gelten für die Fassung von 2027, und
ihre Anwendung auf ältere Verfahren ist nicht gelesen.

**Was modelliert ist.** Die Fristen des Verfahrens: Ausschreibung nach der Konstituierung der Landesregierung (§ 1 Abs 1), die Ausschreibung
nach Enthebung oder Ausscheiden innerhalb von vier Wochen (§ 1 Abs 1 Satz 2), die Verlautbarung (§ 1 Abs 2), die Bewerbungsfrist von
mindestens drei Wochen (§ 1 Abs 3), die Fristgerechtigkeit der Bewerbung (§ 4 Abs 1), die Obergrenze von vier Wochen für die Stellungnahme
der Begutachtungskommission (§ 4 Abs 1 Satz 2) und die Voraussetzungen des § 2.

**Zählweise (Annahmen).** „Vier Wochen“ sind 28 Tage, gerechnet ab dem Tag des Ereignisses; der Tag des Ereignisses zählt nicht mit.
„Mindestens drei Wochen ab dem Tag der Verlautbarung“ bedeutet: das Ende der Bewerbungsfrist liegt höchstens 21 Tage nach der
Verlautbarung nicht vor dem 21. Tag (der Tag der Verlautbarung zählt nicht mit).

**Frühjahr 2020 (Lesart).** Das Modell wendet § 2 Abs 1 COVID-19-VwBG auf die Fristen dieser Verordnung an; ob die Verordnung dort gilt,
ist nicht gelesen. Ein Zeitraum im Frühjahr 2020 ist deshalb `offen`, nie `nein`.

**Verschiebung eines Endes (Lesart).** Fällt das rechnerische Ende auf einen Samstag, Sonntag oder Feiertag, verschiebt sich das Ende
nach dem Text nicht ausdrücklich. Ob § 33 AVG oder ein anderer Rahmen gilt, ist offen. Das Modell lässt deshalb bis sieben Tage nach dem
rechnerischen Ende `offen` und antwortet erst danach mit `nein`. Eine Kette freier Tage in Österreich ist kürzer als eine Woche (Annahme).

**Lesarten.**
* „Nach Konstituierung“ und „nach Enthebung“: am selben Tag ist die Lage nicht entschieden (`offen`).
* „Angemessene Frist“ in § 4 Abs 1: das Modell prüft nur die Obergrenze von vier Wochen; ob eine kürzere Frist angemessen ist, sagt der
  Text nicht.
* Die Bewerbung ist „fristgerecht“, wenn sie bis zum Ende der Bewerbungsfrist eingelangt ist (§ 4 Abs 1 Satz 1 knüpft an das Wort an).

**Voraussetzungen des § 2 (Schlussteil).** Staatsbürgerschaft, Wahlrecht zum Oö. Landtag und das abgeschlossene Studium der
Rechtswissenschaften sind Tatsachen (Pflichtfelder). Fehlt eine von ihnen, ist die Antwort `nein`. Der Schlussteil nach Z 2 („abgeschlossenes
Studium … und Nachweis einer ausreichenden Berufserfahrung“) trägt die Markierung „zu allen Punkten davor“; ob er auch die persönlichen
Voraussetzungen der Z 1 erfasst, ist eine Lesart. Das Ergebnis hängt davon nicht ab, denn das Studium ist in beiden Lesarten nötig. Die
persönliche Eignung, die Vertrauenswürdigkeit, die Kommunikations- und Konfliktfähigkeit und die ausreichende Berufserfahrung sind Wertungen
(`offen`, wenn nicht entschieden).

**Was nicht modelliert ist.** Die Zusammensetzung der Begutachtungskommission (§ 4 Abs 2 und 2a), die Vertraulichkeit (§ 4 Abs 3), die
Bewerbungsgesuche selbst (§ 3, Schriftform, Inhalt), die Nichtberücksichtigung (§ 5 Abs 2: formlos), der Ausschluss von Rechtsanspruch und
Parteistellung (§ 5 Abs 1) und die Frage, wer die Bestellung trifft (Landesregierung nach Auswahl; nicht Gegenstand dieser Verordnung).

## Rechtsprechung

Im RIS ist zu diesem Titel kein Rechtssatz eingetragen (Vwgh, Lvwg, Vfgh; Stand 31. Dezember 2026).

## Geltungsbeginn

Die Fristen antworten ab dem 30. Oktober 2004 (`fassungStichtag`), die Voraussetzungen ab dem 26. Juli 2007 (`fassungVoraussetzungen`).

## Befunde

* **Nach einer Enthebung zählt das Ereignis, nicht die Konstituierung:** Die Ausschreibung muss binnen vier Wochen ab dem Ereignis erfolgen
  (`ausschreibungNachEnthebung`); die Frist nach § 1 Abs 1 Satz 1 gilt daneben nicht.
* **Die Bewerbungsfrist hat eine Untergrenze, keine feste Länge** (`bewerbungsfristMindestens`): eine längere Frist ist zulässig.

## Nicht modelliert

* § 1 Abs 1 Satz 1: Konstituierung der Landesregierung als Tatsache (Eingabe).
* § 4 Abs 2 und 2a: Zusammensetzung und Teilnahmerechte in der Begutachtungskommission.
* § 4 Abs 3: Vertraulichkeit.
* § 5 Abs 1 und 2: Rechtsanspruch, Parteistellung, formlose Mitteilung.
* § 6: entfallen. § 7: Inkrafttreten und Außerkrafttreten der Vorfassung von 1990.
-/

-- Modultabelle: VO OÖ Bestellung Patientenvertretung §§ 1 bis 4 (Ausschreibungsfristen, Verlautbarung, Bewerbungsfrist, Stellungnahme, Voraussetzungen) | `beispiel_enthebung_fristgerecht`, `beispiel_bewerbungsfrist_drei_wochen`, `beispiel_fruehjahr_2020_offen`

namespace AustrianLawLean.OoPatBestellung.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Fassung der Fristen gilt ab dem 30. Oktober 2004 (§§ 1, 3, 7 und § 4 in der Fassung von 2004 und 2007). -/
def fassungStichtag : Datum := ⟨2004, 10, 30⟩

/-- Die Fassung der Voraussetzungen des § 2 gilt ab dem 26. Juli 2007 (`LOO40007836`). -/
def fassungVoraussetzungen : Datum := ⟨2007, 7, 26⟩

/-- § 1 Abs 1 Satz 1: Die Funktion ist „jeweils nach Konstituierung der Landesregierung“ auszuschreiben. `ja`: die Ausschreibung liegt
nach der Konstituierung; `nein`: davor; am selben Tag `offen` (Lesart). Stelle: § 1 Abs 1 Satz 1. -/
def ausschreibungNachKonstituierung (stichtag konstituierung ausschreibung : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else if Datum.lt konstituierung ausschreibung then .ja
  else if Datum.lt ausschreibung konstituierung then .nein
  else .offen

/-- Spring 2020 (§ 2 Abs 1 COVID-19-VwBG, Lesart): Ein Zeitraum, der den 22. März bis 30. April 2020 berührt, ist nach dem Text
gehemmt oder verlängert. Das Modell rechnet die Hemmung nicht; es antwortet `offen`. Die Ausnahme gilt nur für Zeiträume, die sich
überschneiden (`von` vor dem 30. April 2020, `bis` nach dem 22. März 2020). -/
def beruehrt2020 (von bis : Datum) : Bool :=
  Datum.le von ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ bis

/-- § 1 Abs 1 Satz 2: Nach Enthebung oder sonstigem Ausscheiden vor Ende der Funktionsdauer ist „innerhalb von vier Wochen nach“ dem
Ereignis auszuschreiben. Die Frist rechnet 28 Tage ab dem Ereignis (Zählweise, siehe Kopf). `ja`: bis zum 28. Tag; `offen`: am Tag des
Ereignisses oder in der Woche nach dem rechnerischen Ende (Verschiebung offen); `nein`: später. Stelle: § 1 Abs 1 Satz 2. -/
def ausschreibungNachEnthebung (stichtag ereignis ausschreibung : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag || !(Datum.lt ereignis ausschreibung) || beruehrt2020 ereignis (ereignis.plusTage 28) then .offen
  else
    let ende := ereignis.plusTage 28
    if Datum.le ausschreibung ende then .ja
    else if Datum.le ausschreibung (ende.plusTage 7) then .offen
    else .nein

/-- § 1 Abs 2: Die Ausschreibung wird „jedenfalls“ in der Amtlichen Linzer Zeitung und in zumindest zwei oberösterreichischen
Tageszeitungen verlautbart. `ja` heißt: beides ist geschehen. Stelle: § 1 Abs 2 Satz 1. -/
def verlautbarungVollstaendig (linzer : Bool) (tageszeitungen : Nat) : Wertung :=
  Wertung.ofBool (linzer && decide (2 ≤ tageszeitungen))

/-- § 1 Abs 3: Die Bewerbungsfrist muss „mindestens drei Wochen ab dem Tag der Verlautbarung in der Amtlichen Linzer Zeitung“ betragen.
`ja`: das Ende liegt nicht vor dem 21. Tag nach der Verlautbarung; `nein`: früher. Stelle: § 1 Abs 3. -/
def bewerbungsfristMindestens (stichtag verlautbarung ende : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag || beruehrt2020 verlautbarung ende then .offen
  else if Datum.le (verlautbarung.plusTage 21) ende then .ja
  else .nein

/-- § 4 Abs 1 Satz 1 („fristgerecht eingelangt“): `ja`, wenn die Bewerbung bis zum Ende eingelangt ist; `offen` in der Woche nach dem
Ende (Verschiebung offen) und bei einer Frist im Frühjahr 2020 (`beruehrt2020`); `nein` später. Stelle: § 4 Abs 1 Satz 1 und § 1 Abs 3. -/
def fristgerecht (verlautbarung ende eingang : Datum) : Wertung :=
  if beruehrt2020 verlautbarung ende then .offen
  else if Datum.le eingang ende then .ja
  else if Datum.le eingang (ende.plusTage 7) then .offen
  else .nein

/-- § 4 Abs 1 Satz 2: Die Begutachtungskommission nimmt Stellung „binnen angemessener Frist, die vier Wochen nicht überschreiten darf“.
Das Modell prüft nur die Obergrenze: `ja`, wenn die Frist höchstens 28 Tage beträgt. Ob sie angemessen ist, sagt der Text nicht. -/
def stellungnahmeObergrenzeEingehalten (stichtag : Datum) (tage : Nat) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else if tage ≤ 28 then .ja
  else .nein

/-- § 2 Z 1 und 2: Die Voraussetzungen. Tatsachen (Pflichtfelder): Staatsbürgerschaft (lit a), Wahlrecht zum Oö. Landtag (lit b) und
abgeschlossenes Studium der Rechtswissenschaften (Schlussteil zu Z 2). Fehlt eine davon, ist die Antwort `nein`. Wertungen: persönliche
Eignung (lit c), Vertrauenswürdigkeit (lit d), Kommunikations- und Konfliktfähigkeit (lit e), ausreichende Berufserfahrung (Schlussteil).
Vor dem 26. Juli 2007 `offen`. Stelle: § 2 Z 1 und 2. -/
def voraussetzungen (stichtag : Datum) (staatsbuergerschaft wahlrecht studium : Bool)
    (eignung vertrauenswuerdig kommunikation berufserfahrung : Wertung) : Wertung :=
  if Datum.lt stichtag fassungVoraussetzungen then .offen
  else if !(staatsbuergerschaft && wahlrecht && studium) then .nein
  else Wertung.und eignung (Wertung.und vertrauenswuerdig (Wertung.und kommunikation berufserfahrung))

/-- Die Obergrenze von vier Wochen (28 Tage) hält: bei 28 Tagen `ja`, bei 29 Tagen `nein`. -/
theorem stellungnahme_obergrenze_vier_wochen :
    stellungnahmeObergrenzeEingehalten ⟨2027, 1, 1⟩ 28 = .ja ∧ stellungnahmeObergrenzeEingehalten ⟨2027, 1, 1⟩ 29 = .nein := by
  decide

/-- Beispiel: Enthebung am 1. März 2027, Ausschreibung am 20. März 2027: innerhalb von vier Wochen. -/
theorem beispiel_enthebung_fristgerecht :
    ausschreibungNachEnthebung ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ = .ja := by decide

/-- Beispiel: dieselbe Enthebung, Ausschreibung am 6. April 2027 (36 Tage nach dem Ereignis): `nein`. -/
theorem beispiel_enthebung_zu_spaet :
    ausschreibungNachEnthebung ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 6⟩ = .nein := by decide

/-- Beispiel: Verlautbarung am 1. Februar 2027, Bewerbungsfrist bis 22. Februar 2027 (21 Tage): genau die Untergrenze, `ja`. -/
theorem beispiel_bewerbungsfrist_drei_wochen :
    bewerbungsfristMindestens ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 22⟩ = .ja := by decide

/-- Beispiel: dieselbe Verlautbarung, Ende am 21. Februar 2027 (20 Tage): zu kurz, `nein`. -/
theorem beispiel_bewerbungsfrist_zu_kurz :
    bewerbungsfristMindestens ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 21⟩ = .nein := by decide

/-- Beispiel: nur eine Tageszeitung neben der Linzer Zeitung: die Verlautbarung genügt § 1 Abs 2 nicht. -/
theorem beispiel_eine_tageszeitung :
    verlautbarungVollstaendig true 1 = .nein := by decide

/-- Beispiel: ohne abgeschlossenes Studium ist die Antwort `nein`, auch wenn alle Wertungen `ja` sind. -/
theorem beispiel_ohne_studium :
    voraussetzungen ⟨2027, 1, 1⟩ true true false .ja .ja .ja .ja = .nein := by decide

/-- Beispiel (Frühjahr 2020, Lesart): Enthebung am 1. April 2020, Ausschreibung am 20. April 2020. Die Frist ist im Zeitraum der
Hemmung, das Modell antwortet `offen` statt `ja`. -/
theorem beispiel_fruehjahr_2020_offen :
    ausschreibungNachEnthebung ⟨2027, 1, 1⟩ ⟨2020, 4, 1⟩ ⟨2020, 4, 20⟩ = .offen := by decide

end AustrianLawLean.OoPatBestellung.Verfahren

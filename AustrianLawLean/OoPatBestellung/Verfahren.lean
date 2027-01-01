import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# OÖ: Verfahren zur Bestellung der Patientenvertretung (VO Gesetzesnummer 20000312)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 1. Jänner 2027 (Gesetzesnummer `20000312`): § 1 (`LOO40005254`, seit 2004-10-30), § 2 (`LOO40007836`,
seit 2007-07-26; davor `LOO40005255`), § 3 (`LOO40005256`, seit 2004-10-30), § 4 (`LOO40009648`, seit 2009-07-01; davor `LOO40007837`
2007-07-26 bis 2009-06-30 und `LOO40005257` 2004-10-30 bis 2007-07-25), § 5 und § 6 (seit 2007-07-26; § 6 durch LGBl. Nr. 65/2007
entfallen), § 7 (seit 2004-10-30). Die Vorfassung LGBl. Nr. 68/1990 ist nicht gelesen.
Die Funktionen mit Stichtag antworten vor dem 30. Oktober 2004 `offen`, die Voraussetzungen des § 2 vor dem 26. Juli 2007 ebenso (eigene
Fassung, nicht gelesen). `verlautbarungVollstaendig` hat keinen Stichtag: Sie gilt für die Fassung von 2027, ihre Anwendung auf ältere
Verfahren ist nicht gelesen.

**Was modelliert ist.** Die Fristen des Verfahrens: Ausschreibung nach der Konstituierung der Landesregierung (§ 1 Abs 1), die Ausschreibung
nach Enthebung oder Ausscheiden innerhalb von vier Wochen (§ 1 Abs 1 Satz 2), die Verlautbarung (§ 1 Abs 2), die Bewerbungsfrist von
mindestens drei Wochen (§ 1 Abs 3), die Fristgerechtigkeit der Bewerbung (§ 4 Abs 1), die Obergrenze von vier Wochen für die Stellungnahme
der Begutachtungskommission (§ 4 Abs 1 Satz 2) und die Voraussetzungen des § 2.

**Zählweise (Annahmen).** „Vier Wochen“ sind 28 Tage; der Tag des Ereignisses zählt nicht mit. „Mindestens drei Wochen ab dem Tag
der Verlautbarung“ heißt: Die Bewerbungsfrist endet frühestens am 21. Tag nach der Verlautbarung (der Tag der Verlautbarung zählt
nicht mit). Die Frist der Begutachtungskommission beginnt mit der Übermittlung der Bewerbungen (Lesart).

**Verschiebung eines Endes (Lesart).** Ob ein Ende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt (§ 33 Abs 2
AVG), ordnet die Verordnung nicht an. Das Modell antwortet `ja` bis zum rechnerischen Ende, `nein` nach dem verschobenen und
dazwischen `offen` (`Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`). Für die Mindestfrist des § 1 Abs 3 heißt das: Endet
die gesetzte Frist an einem freien Tag kurz vor dem 21. Tag und reicht erst der nächste Werktag bis dorthin, ist die Länge `offen`.

**Frühjahr 2020 (Lesart).** Das Modell wendet § 2 Abs 1 COVID-19-VwBG auf die Fristen dieser Verordnung an; ob die Verordnung dort gilt,
ist nicht gelesen. Ein Zeitraum, der (mit dem verschobenen Ende) den 22. März bis 30. April 2020 berührt, ist `offen`.

**Lesarten.**
* „Nach Konstituierung“ und „nach Enthebung“: am selben Tag ist die Lage nicht entschieden (`offen`).
* „Angemessene Frist“ in § 4 Abs 1: das Modell prüft nur die Obergrenze von vier Wochen; ob eine kürzere Frist angemessen ist, sagt der
  Text nicht.
* Die Bewerbung ist „fristgerecht“, wenn sie bis zum Ende der Bewerbungsfrist eingelangt ist (§ 4 Abs 1 Satz 1 knüpft an das Wort an).

**Voraussetzungen des § 2.** Staatsbürgerschaft, Wahlrecht zum Oö. Landtag (Z 1 lit a und b) und das abgeschlossene Studium der
Rechtswissenschaften (Z 2) sind Tatsachen (Pflichtfelder). Fehlt eine von ihnen, ist die Antwort `nein`. Die persönliche Eignung, die
Vertrauenswürdigkeit, die Kommunikations- und Konfliktfähigkeit (Z 1 lit c bis e) und die ausreichende Berufserfahrung (Z 2) sind
Wertungen (`offen`, wenn nicht entschieden).

**Was nicht modelliert ist.** Die Zusammensetzung der Begutachtungskommission (§ 4 Abs 2 und 2a), die Vertraulichkeit (§ 4 Abs 3), die
Bewerbungsgesuche selbst (§ 3, Schriftform, Inhalt), die Nichtberücksichtigung (§ 5 Abs 2: formlos), der Ausschluss von Rechtsanspruch und
Parteistellung (§ 5 Abs 1) und die Frage, wer die Bestellung trifft (Landesregierung nach Auswahl; nicht Gegenstand dieser Verordnung).

@nicht-modelliert 20000312/p1@LOO40005254/t1: Überschrift des Paragraphen ohne Inhalt.
@nicht-modelliert 20000312/p1@LOO40005254/abs2/satz2: weitere Verlautbarung ist freigestellt.
@nicht-modelliert 20000312/p1@LOO40005254/abs4: Inhalt der Ausschreibung (die Voraussetzungen des § 2); ob sie enthalten sind, wird nicht geprüft.
@nicht-modelliert 20000312/p2@LOO40007836/s1: Anmerkung zur Novelle.
@nicht-modelliert 20000312/p3: Form und Inhalt des Bewerbungsgesuchs (schriftlich, beim Amt der Landesregierung, Nachweise); ein formmangelhaftes Gesuch bewertet die Verordnung nicht.
@nicht-modelliert 20000312/p4@LOO40009648/t1: Überschrift des Paragraphen ohne Inhalt.
@nicht-modelliert 20000312/p4@LOO40009648/abs2: Zusammensetzung der Begutachtungskommission; ihre Richtigkeit wird nicht geprüft.
@nicht-modelliert 20000312/p4@LOO40009648/abs2a: Teilnahmerecht ohne Stimmrecht.
@nicht-modelliert 20000312/p4@LOO40009648/abs3: Vertraulichkeit.

## Rechtsprechung

Im RIS ist zu diesem Titel kein Rechtssatz eingetragen (Vwgh, Lvwg, Vfgh; Stand 31. Dezember 2026).

## Geltungsbeginn

Die Fristen antworten ab dem 30. Oktober 2004 (`fassungStichtag`), die Voraussetzungen ab dem 26. Juli 2007 (`fassungVoraussetzungen`).

## Befunde

* **Nach einer Enthebung zählt das Ereignis, nicht die Konstituierung:** Die Ausschreibung muss binnen vier Wochen ab dem Ereignis erfolgen
  (`ausschreibungNachEnthebung`).
* **Die Bewerbungsfrist hat eine Untergrenze, keine feste Länge** (`bewerbungsfristMindestens`): eine längere Frist ist zulässig.

## Nicht modelliert

* § 1 Abs 1 Satz 1: Konstituierung der Landesregierung als Tatsache (Eingabe).
* § 1 Abs 4: Inhalt der Ausschreibung (Voraussetzungen des § 2).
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
nach der Konstituierung; `nein`: davor; am selben Tag `offen` (Lesart). Stelle: § 1 Abs 1 Satz 1.
@key 20000312/p1@LOO40005254/abs1/satz1 -/
def ausschreibungNachKonstituierung (stichtag konstituierung ausschreibung : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else if Datum.lt konstituierung ausschreibung then .ja
  else if Datum.lt ausschreibung konstituierung then .nein
  else .offen

/-- Frühjahr 2020 (§ 2 Abs 1 COVID-19-VwBG, Lesart): Berührt ein Zeitraum von `von` bis `bis` (beide eingeschlossen) den 22. März bis
30. April 2020, rechnet das Modell die Hemmung nicht, sondern antwortet `offen`. Als `bis` übergeben die Fristen das verschobene
Ende. -/
def beruehrt2020 (von bis : Datum) : Bool :=
  Datum.le von ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ bis

/-- § 1 Abs 1 Satz 2: Nach Enthebung oder sonstigem Ausscheiden vor Ende der Funktionsdauer ist „innerhalb von vier Wochen nach“ dem
Ereignis auszuschreiben (28 Tage, Zählweise im Kopf). `ja` bis zum 28. Tag; `nein` nach dem auf den nächsten Werktag verschobenen
Ende; `offen` dazwischen, am Tag des Ereignisses oder davor und bei einem Zeitraum im Frühjahr 2020. Stelle: § 1 Abs 1 Satz 2.
@key 20000312/p1@LOO40005254/abs1/satz2 -/
def ausschreibungNachEnthebung (stichtag ereignis ausschreibung : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag || !(Datum.lt ereignis ausschreibung)
      || beruehrt2020 ereignis (Fristende.fristendeAvg33 (ereignis.plusTage 28)) then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (ereignis.plusTage 28) ausschreibung

/-- § 1 Abs 2: Die Ausschreibung wird „jedenfalls“ in der Amtlichen Linzer Zeitung und in zumindest zwei oberösterreichischen
Tageszeitungen verlautbart. `ja` heißt: beides ist geschehen. Stelle: § 1 Abs 2 Satz 1.
@key 20000312/p1@LOO40005254/abs2/satz1 -/
def verlautbarungVollstaendig (linzer : Bool) (tageszeitungen : Nat) : Wertung :=
  Wertung.ofBool (linzer && decide (2 ≤ tageszeitungen))

/-- § 1 Abs 3: Die Bewerbungsfrist muss „mindestens drei Wochen ab dem Tag der Verlautbarung in der Amtlichen Linzer Zeitung“ betragen.
`ja`: das gesetzte Ende liegt nicht vor dem 21. Tag nach der Verlautbarung; `offen`: erst der nächste Werktag nach dem gesetzten Ende
erreicht den 21. Tag, oder Frühjahr 2020; `nein`: auch dann zu kurz. Stelle: § 1 Abs 3.
@key 20000312/p1@LOO40005254/abs3 -/
def bewerbungsfristMindestens (stichtag verlautbarung ende : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag || beruehrt2020 verlautbarung (Fristende.fristendeAvg33 ende) then .offen
  else if Datum.le (verlautbarung.plusTage 21) ende then .ja
  else if Datum.le (verlautbarung.plusTage 21) (Fristende.fristendeAvg33 ende) then .offen
  else .nein

/-- § 4 Abs 1 Satz 1 („fristgerecht eingelangt“): `ja` bis zum gesetzten Ende; `nein` nach dem verschobenen Ende; `offen` dazwischen,
im Frühjahr 2020 und nach dem Ende einer Frist, die kürzer als die drei Wochen des § 1 Abs 3 gesetzt ist (was dann gilt, sagt der
Text nicht). Stelle: § 4 Abs 1 Satz 1 und § 1 Abs 3.
@key 20000312/p4@LOO40009648/abs1/satz1 -/
def fristgerecht (stichtag verlautbarung ende eingang : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag || beruehrt2020 verlautbarung (Fristende.fristendeAvg33 ende) then .offen
  else if Datum.lt ende (verlautbarung.plusTage 21) && !(Datum.le eingang ende) then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung ende eingang

/-- § 4 Abs 1 Satz 2: Die Begutachtungskommission nimmt Stellung „binnen angemessener Frist, die vier Wochen nicht überschreiten darf“.
Das Modell prüft nur die Obergrenze (28 Tage ab der Übermittlung, Lesart): `ja` innerhalb, `nein` nach dem verschobenen Ende, `offen`
dazwischen und im Frühjahr 2020. Ob eine kürzere Frist angemessen ist, sagt der Text nicht.
@key 20000312/p4@LOO40009648/abs1/satz2 -/
def stellungnahmeObergrenzeEingehalten (stichtag uebermittlung stellungnahme : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag
      || beruehrt2020 uebermittlung (Fristende.fristendeAvg33 (uebermittlung.plusTage 28)) then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (uebermittlung.plusTage 28) stellungnahme

/-- § 2 Z 1 und 2: Die Voraussetzungen. Tatsachen (Pflichtfelder): Staatsbürgerschaft (lit a), Wahlrecht zum Oö. Landtag (lit b) und
abgeschlossenes Studium der Rechtswissenschaften (Z 2). Fehlt eine davon, ist die Antwort `nein`. Wertungen: persönliche
Eignung (lit c), Vertrauenswürdigkeit (lit d), Kommunikations- und Konfliktfähigkeit (lit e), ausreichende Berufserfahrung (Z 2).
Vor dem 26. Juli 2007 `offen`. Stelle: § 2 Z 1 und 2.
@key 20000312/p2@LOO40007836/t1
@key 20000312/p2@LOO40007836/z1/satz1
@key 20000312/p2@LOO40007836/z1/lita
@key 20000312/p2@LOO40007836/z1/litb
@key 20000312/p2@LOO40007836/z1/litc
@key 20000312/p2@LOO40007836/z1/litd
@key 20000312/p2@LOO40007836/z1/lite
@key 20000312/p2@LOO40007836/z2 -/
def voraussetzungen (stichtag : Datum) (staatsbuergerschaft wahlrecht studium : Bool)
    (eignung vertrauenswuerdig kommunikation berufserfahrung : Wertung) : Wertung :=
  if Datum.lt stichtag fassungVoraussetzungen then .offen
  else if !(staatsbuergerschaft && wahlrecht && studium) then .nein
  else Wertung.und eignung (Wertung.und vertrauenswuerdig (Wertung.und kommunikation berufserfahrung))

/-- Die Obergrenze von vier Wochen: Übermittlung am 4. Jänner 2027, Stellungnahme am 1. Februar `ja`, am 2. Februar `nein`. -/
theorem stellungnahme_obergrenze_vier_wochen :
    stellungnahmeObergrenzeEingehalten ⟨2027, 1, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    stellungnahmeObergrenzeEingehalten ⟨2027, 1, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein := by decide +kernel

/-- Beispiel: Enthebung am 1. März 2027, Ausschreibung am 20. März 2027: innerhalb von vier Wochen. -/
theorem beispiel_enthebung_fristgerecht :
    ausschreibungNachEnthebung ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ = .ja := by decide

/-- Beispiel: dieselbe Enthebung, Ausschreibung am 6. April 2027 (36 Tage nach dem Ereignis): `nein`. -/
theorem beispiel_enthebung_zu_spaet :
    ausschreibungNachEnthebung ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 6⟩ = .nein := by decide

/-- Beispiel: Verlautbarung am 1. Februar 2027, Bewerbungsfrist bis 22. Februar 2027 (21 Tage): genau die Untergrenze, `ja`. -/
theorem beispiel_bewerbungsfrist_drei_wochen :
    bewerbungsfristMindestens ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 22⟩ = .ja := by decide

/-- Beispiel: dieselbe Verlautbarung, Ende am Freitag, 19. Februar 2027: zu kurz, `nein`; Ende am Sonntag, 21. Februar: `offen`. -/
theorem beispiel_bewerbungsfrist_zu_kurz :
    bewerbungsfristMindestens ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 19⟩ = .nein ∧
    bewerbungsfristMindestens ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 21⟩ = .offen := by decide +kernel

/-- Bewerbung am letzten Tag `ja`, am Tag danach (Werktag) `nein`; bei einer zu kurz gesetzten Frist danach `offen`. -/
theorem beispiel_bewerbung_letzter_tag :
    fristgerecht ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 22⟩ ⟨2027, 2, 22⟩ = .ja ∧
    fristgerecht ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 22⟩ ⟨2027, 2, 23⟩ = .nein ∧
    fristgerecht ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 8⟩ ⟨2027, 2, 18⟩ = .offen := by decide +kernel

/-- Verschobenes Ende am 23. März 2020: Die Ausschreibung nach einem Ausscheiden am 22. Februar 2020 bleibt `offen`. -/
theorem beispiel_ende_vor_hemmung_offen :
    ausschreibungNachEnthebung ⟨2027, 1, 1⟩ ⟨2020, 2, 22⟩ ⟨2020, 4, 15⟩ = .offen := by decide +kernel

/-- Ausschreibung nach der Konstituierung (gewählte Daten): danach `ja`, davor `nein`, am selben Tag `offen`. -/
theorem beispiel_konstituierung :
    ausschreibungNachKonstituierung ⟨2027, 1, 1⟩ ⟨2027, 10, 20⟩ ⟨2027, 11, 3⟩ = .ja ∧
    ausschreibungNachKonstituierung ⟨2027, 1, 1⟩ ⟨2027, 10, 20⟩ ⟨2027, 10, 1⟩ = .nein ∧
    ausschreibungNachKonstituierung ⟨2027, 1, 1⟩ ⟨2027, 10, 20⟩ ⟨2027, 10, 20⟩ = .offen := by decide

/-- Vollständige Verlautbarung und die Ausgänge der Voraussetzungen. -/
theorem beispiel_vollstaendig_und_voraussetzungen :
    verlautbarungVollstaendig true 2 = .ja ∧ verlautbarungVollstaendig false 3 = .nein ∧
    voraussetzungen ⟨2027, 1, 1⟩ true true true .ja .ja .ja .ja = .ja ∧
    voraussetzungen ⟨2027, 1, 1⟩ true true true .ja .ja .ja .offen = .offen := by decide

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

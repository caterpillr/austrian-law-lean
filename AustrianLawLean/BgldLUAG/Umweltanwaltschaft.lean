import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gesetz über die Burgenländische Landesumweltanwaltschaft: Amtszeit, Abberufung, Tätigkeitsbericht, Übergang

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gesetz über die Burgenländische Landesumweltanwaltschaft (Gesetzesnummer 20000163), Gesamtfassung vom 2. Jänner 2027
(Zwischenspeicher des Projekts, abgerufen am 2. Jänner 2027).
Fassung: § 8 (`LBG40025309`), § 9 (`LBG40025310`), § 11 (`LBG40026236`). Seit 2. Februar 2023 gelten § 8 und § 9 in dieser Fassung, seit 1. März 2024 § 11.

Ergänzend gelesen: § 3 (`LBG40025308`), Anlage 1 (`LBG40026238`, im Zwischenspeicher leer).

Vorfassungen zum Vergleich gelesen: § 8 bis 1. Februar 2023 (`LBG40002849`): die Amtszeit von fünf Jahren steht dort schon; Abs 6a
(Abberufung) fehlt. § 9 bis 1. Februar 2023 (`LBG40002850`): derselbe Bericht alle zwei Jahre bis 31. Oktober des Folgejahres; der Satz
zum Bericht 2002/2003 ist gestrichen; er zeigt, dass die Zeiträume in ungeraden Jahren enden (Lesart).

**§ 8 Abs 3:** Der Landesumweltanwalt wird „für die Dauer von fünf Jahren bestellt“; eine Wiederbestellung ist zulässig.
**§ 8 Abs 6a:** Die Landesregierung „kann den … Landesumweltanwalt … abberufen, wenn“ 1. die geistige oder körperliche Eignung nicht mehr
gegeben ist, 2. die Voraussetzungen seiner Bestellung nicht mehr bestehen oder 3. er seine Amtspflichten grob verletzt oder dauernd
vernachlässigt. Im Fall der Abberufung hat „für den Rest der Funktionsperiode eine Neubestellung zu erfolgen“.
**§ 9 Abs 1:** Der Bericht an Landtag und Öffentlichkeit erfolgt „alle zwei Jahre“ und ist „bis spätestens 31. Oktober des Folgejahres“ zu erstatten.
**§ 11 Abs 3:** § 3 ist „sinngemäß auf anhängige Verfahren anzuwenden, wenn nach den Verwaltungsvorschriften eine Verhandlung durchzuführen ist und
diese nach dem 1. September 2002 anberaumt wird“.

Rechtsprechung: Keine. Die RIS-Abfrage nach „Landesumweltanwaltschaft“ ergab am 2. Jänner 2027 keinen Treffer (Vwgh, Lvwg, Vfgh, Justiz; Justiz nur in den Rechtssätzen).
Treffer zum Wort „Umweltanwalt“ aus anderen Zusammenhängen sind nicht vollständig gelesen.

## Spannungen

Keine belegte Spannung.

## Befunde

* Die Amtszeit endet nach der Lesart am Tag vor dem fünften Jahrestag der Bestellung. Wer am 15. Jänner 2026 bestellt wird, ist am
  14. Jänner 2031 im Amt; ob der Jahrestag selbst noch zählt, sagt der Text nicht, das Modell sagt dort `offen`.
* Die Abberufung ist eine Befugnis der Landesregierung, keine Pflicht. Sie gibt es erst seit der Fassung vom 2. Februar 2023; davor
  sagt das Gesetz dazu nichts (`offen`).
* Der Bericht ist nach § 9 Abs 1 „bis spätestens“ an einem festen Tag fällig. Fällt dieser auf einen Samstag, Sonntag oder Feiertag, sagt der
  Text nicht, ob er sich verschiebt: bis zum 31. Oktober `ja`, bis zum nächsten Werktag `offen`, danach `nein`.

## Annahmen

* Die Amtszeit beginnt mit dem Tag der Bestellung. Der Text sagt nicht, ob der fünfte Jahrestag selbst noch zählt: Lesart „Tag vor dem Jahrestag“,
  am Jahrestag selbst `offen`.
* Die Eingaben zu den Gründen des § 8 Abs 6a sind Wertungen (`ja`, `nein`, `offen`), weil sie Beurteilungen sind (Eignung, grobe Verletzung).
* `letztesJahr` im Bericht ist das letzte Jahr des Berichtszeitraums (zwei Jahre). Der Text zählt die Berichtszeiträume nicht auf; das Modell
  nimmt einen Zweijahrestakt an, der in ungeraden Jahren endet (Lesart nach dem Satz zu 2002/2003 in der Vorfassung). Der Berichtszeitraum beginnt am 1. Jänner des vorletzten Jahres.
* Der Fassungsbeginn der Abberufung, der 2. Februar 2023, ist das Datum der Fassung im RIS; der Kundmachungstag selbst ist nicht gelesen.

## Nicht modelliert

* § 1 (Ziele), § 2 (Aufgaben, Prioritätenreihung in Abs 4, Beratung in Abs 2): Zielbestimmung und Aufgabenkatalog ohne Fristen.
* § 3 Abs 1 (Parteistellung nach § 8 AVG in den Verfahren der Anlage 1, bei „erhebliche und dauernde negative Auswirkungen“) und Abs 2
  (Verständigung, Zustellung, Ladung): Die Anlage 1 ist im Zwischenspeicher leer und nicht gelesen; ob ein Verfahren dazugehört, ist eine Tatfrage
  außerhalb des Moduls. Die Prognose „kann haben“ ist eine Wertung, die der Text nicht auf Daten stellt.
* § 4 (Initiativrecht, Rechtsmittel, Anzeige), § 5 (Akteneinsicht, Auskünfte), § 6 (Betreten mit einem Vertreter der Behörde, Vorankündigung),
  § 7 (Begutachtung von Entwürfen): Befugnisse ohne Zahl und Frist.
* § 10 (Abgabenfreiheit) und § 11 Abs 1, 2, 4, 5, 6 (Inkrafttreten, Verfassungsbestimmung, Fassungen 2014, 2023 und 2024): ohne weitere Rechnung.
* § 8 Abs 6a Satz 2 (Neubestellung für den Rest) wird nur als Tatsache vermerkt: ihre Dauer folgt aus dem Datum der Bestellung.

## Geltungsbeginn

Inkrafttreten nach § 11 Abs 1: 1. Juli 2002. Die Amtszeit von fünf Jahren gilt in beiden Fassungen. Die Abberufung gilt seit 2. Februar 2023; das Modell nimmt dafür das Datum `stichtag` entgegen. Der Bericht gilt seit 2002 im Kern unverändert.

-/

-- Modultabelle: §§ 8, 9, 11 Gesetz über die Burgenländische Landesumweltanwaltschaft: Amtszeit, Abberufung, Bericht, Übergang | `paragraph3AnhaengigAnwendbar_nie_nein`

namespace AustrianLawLean.BgldLUAG

open AustrianLawLean.Grundlagen

/-- Der letzte Tag der Bestellung nach der Lesart (§ 8 Abs 3: „für die Dauer von fünf Jahren“): der Tag vor dem fünften Jahrestag der Bestellung. -/
def bestellungLetzterTag (bestellt : Datum) : Datum :=
  Datum.vortag (Datum.plusJahre bestellt 5)

/-- Ob der Landesumweltanwalt am Tag `am` im Amt ist (§ 8 Abs 3). `ja`: innerhalb der Amtszeit nach der Lesart. `offen`: am fünften Jahrestag
    selbst, den die Lesart nicht ausdrücklich zählt oder ausschließt. `nein`: davor nicht bestellt oder danach.
    @key 20000163/p8/abs3
    @nicht-modelliert 20000163/p8/abs1: Einrichtung beim Amt und Personal: Organisation, keine Frist.
    @nicht-modelliert 20000163/p8/abs2: Mittel der Landesregierung: keine Rechnung.
    @nicht-modelliert 20000163/p8/abs4: Fachliche Voraussetzungen der Bestellung: Eigenschaft, keine Frist.
    @nicht-modelliert 20000163/p8/abs5: Beurlaubung eines Landesbediensteten: ohne Frist.
    @nicht-modelliert 20000163/p8/abs6: Weisungsfreiheit (Verfassungsbestimmung): keine Frist.
    @nicht-modelliert 20000163/p8/abs7: Auswahl des sonstigen Personals: ohne Frist. -/
def amtszeitWertung (bestellt am : Datum) : Wertung.Wertung :=
  if Datum.lt am bestellt then .nein
  else if Datum.le am (bestellungLetzterTag bestellt) then .ja
  else if am = Datum.plusJahre bestellt 5 then .offen
  else .nein

/-- Beispiele: bestellt am 15. Jänner 2026. Am 14. Jänner 2031 im Amt, am 15. Jänner 2031 offen (Lesart), am 16. Jänner 2031 nicht mehr,
    am 14. Jänner 2026 vor der Bestellung nicht. -/
example : amtszeitWertung ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ = .ja ∧ amtszeitWertung ⟨2026, 1, 15⟩ ⟨2031, 1, 14⟩ = .ja ∧
    amtszeitWertung ⟨2026, 1, 15⟩ ⟨2031, 1, 15⟩ = .offen ∧ amtszeitWertung ⟨2026, 1, 15⟩ ⟨2031, 1, 16⟩ = .nein ∧
    amtszeitWertung ⟨2026, 1, 15⟩ ⟨2026, 1, 14⟩ = .nein := by
  decide

/-- Ob die Landesregierung abberufen kann (§ 8 Abs 6a): eine Befugnis („kann … abberufen, wenn“), keine Pflicht. Die drei Gründe Z 1 bis 3
    werden je als Wertung geführt; einer genügt. Vor der Fassung vom 2. Februar 2023 (`stichtag` davor) gibt der Text keine Befugnis her:
    `offen`, nie `nein`.
    @key 20000163/p8/abs6a -/
def abberufungMoeglich (stichtag : Datum) (eignungWeg voraussetzungenWeg pflichtverletzung : Wertung.Wertung) : Wertung.Wertung :=
  if Datum.lt stichtag ⟨2023, 2, 2⟩ then .offen
  else Wertung.Wertung.oder (Wertung.Wertung.oder eignungWeg voraussetzungenWeg) pflichtverletzung

/-- Beispiele: ein Grund liegt vor, ja; alle Gründe verneint, nein; vor 2023, offen. -/
example : abberufungMoeglich ⟨2026, 1, 1⟩ .nein .ja .nein = .ja ∧ abberufungMoeglich ⟨2026, 1, 1⟩ .nein .nein .nein = .nein ∧
    abberufungMoeglich ⟨2022, 6, 1⟩ .ja .ja .ja = .offen := by
  decide

/-- Spätester Tag des Tätigkeitsberichts (§ 9 Abs 1: „alle zwei Jahre“, „bis spätestens 31. Oktober des Folgejahres“), `letztesJahr` ist das
    letzte Jahr des Berichtszeitraums (Zweijahrestakt als Lesart). Fällt der 31. Oktober auf einen freien Tag oder ein Wochenende, ist die Verschiebung eine
    offene Lesart: das Ende liegt zwischen dem 31. Oktober und dem nächsten Werktag.
    @key 20000163/p9/abs1
    @nicht-modelliert 20000163/p9/abs2: Inhalt des Berichts (Ausgang der Verfahren, Ergebnis der Verfahren nach § 4): Angaben ohne Frist. -/
def berichtFristEnde (letztesJahr : Nat) : Fristende.Ende :=
  let rechnerisch := Datum.mk (letztesJahr + 1) 10 31
  Fristende.Ende.aus rechnerisch.toTag (Fristende.endeAvgOderArt5 rechnerisch).spaet

/-- Ob eine Frist von `beginn` bis `ende` den Zeitraum 22. März bis 30. April 2020 berührt (COVID-19-Gesetze). -/
def beruehrtFruehjahr2020 (beginn ende : Datum) : Bool :=
  Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende

/-- Ob der Bericht am Tag `tag` rechtzeitig ist (§ 9 Abs 1). Der Berichtszeitraum endet am 31. Dezember von `letztesJahr`; die Frist läuft
    von dort bis zum 31. Oktober des Folgejahres. Überschneidet sich diese Zeit mit dem 22. März bis 30. April 2020, ist das Ende `offen`;
    vor 2000 rechnet das Modell nicht. -/
def berichtRechtzeitig (letztesJahr : Nat) (tag : Datum) : Wertung.Wertung :=
  if Datum.lt tag ⟨2000, 1, 1⟩ || beruehrtFruehjahr2020 (Datum.mk letztesJahr 12 31) (Datum.mk (letztesJahr + 1) 10 31) then .offen
  else (berichtFristEnde letztesJahr).rechtzeitig tag.toTag

/-- Beispiel: Berichtszeitraum bis 2027, Frist 31. Oktober 2028 (ein Dienstag). Am 27. Oktober 2028 (Freitag) ist der Bericht rechtzeitig,
    am 3. November 2028 nicht mehr. -/
example : berichtRechtzeitig 2027 ⟨2028, 10, 27⟩ = .ja ∧ berichtRechtzeitig 2027 ⟨2028, 11, 3⟩ = .nein := by
  decide

/-- Der 31. Oktober 2027 ist ein Sonntag, der 1. November ein Feiertag. -/
example : berichtRechtzeitig 2026 ⟨2027, 10, 31⟩ = .ja ∧ berichtRechtzeitig 2026 ⟨2027, 11, 1⟩ = .offen ∧
    berichtRechtzeitig 2026 ⟨2027, 11, 2⟩ = .offen ∧ berichtRechtzeitig 2026 ⟨2027, 11, 3⟩ = .nein := by
  decide

/-- Ob § 3 auf ein anhängiges Verfahren anzuwenden ist (§ 11 Abs 3). Ja, wenn eine Verhandlung nach den Verwaltungsvorschriften
    durchzuführen ist und nach dem 1. September 2002 anberaumt wird. Sonst schweigt der Text: `offen`, nie `nein`. Dies ist nur die
    Anwendbarkeit der Vorschrift; ob eine Parteistellung besteht, entscheiden Anlage 1 und die Auswirkungen (§ 3 Abs 1), die hier nicht gerechnet werden. -/
def paragraph3AnhaengigAnwendbar (verhandlungPflicht : Bool) (anberaumt : Datum) : Wertung.Wertung :=
  if verhandlungPflicht && Datum.lt ⟨2002, 9, 1⟩ anberaumt then .ja else .offen

/-- Schweigen ist nicht „nein“: die Übergangsregel sagt nie `nein`. -/
theorem paragraph3AnhaengigAnwendbar_nie_nein (b : Bool) (d : Datum) : paragraph3AnhaengigAnwendbar b d ≠ .nein := by
  unfold paragraph3AnhaengigAnwendbar
  split <;> decide

/-- Beispiele: Verhandlung am 2. September 2002, ja; am 1. September 2002 selbst, offen; ohne Verhandlung, offen. -/
example : paragraph3AnhaengigAnwendbar true ⟨2002, 9, 2⟩ = .ja ∧ paragraph3AnhaengigAnwendbar true ⟨2002, 9, 1⟩ = .offen ∧
    paragraph3AnhaengigAnwendbar false ⟨2010, 1, 1⟩ = .offen := by
  decide

end AustrianLawLean.BgldLUAG

import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.SpaetestesEnde2020

/-!
# Akkreditierungsgesetz 2012: Begutachtungsfristen, Aussetzung, Entzug, Strafrahmen (§§ 9, 12, 13, 14, 15, 16, 18, 21)

Fassung: RIS, Bundesrecht, geltende Fassung am 30. Dezember 2026, Gesetzesnummer `20007798` (Abfrage 30. 12. 2026 über den
Index der Familie). Dokumentnummern: § 9 (`NOR40138515`, seit 21. 4. 2012), § 12 (`NOR40138518`, seit 21. 4. 2012), § 13
(`NOR40138519`, seit 21. 4. 2012), § 14 (`NOR40138520`, seit 21. 4. 2012), § 15 (`NOR40138521`, seit 21. 4. 2012), § 16
(`NOR40138522`, seit 21. 4. 2012), § 18 (`NOR40138524`, seit 21. 4. 2012), § 21 (`NOR40162512`, seit 13. 6. 2014; Absatz 1 in
der Fassung von 2012 (ältere Fassung, nicht im Stand geführt)).

Zitate (Wortlaut des Gesetzes):
* **§ 9 Abs 2:** „innerhalb von 8 Wochen, beginnend vom letzten Tag der Begutachtung, die erforderlichen Korrekturmaßnahmen zu setzen“.
* **§ 9 Abs 4:** „binnen 4 weiterer Wochen“.
* **§ 12 Abs 6:** „bis spätestens ersten März des Folgejahres“.
* **§ 13 Abs 2:** „für den Zeitraum von sechs Monaten“.
* **§ 14:** „Die Akkreditierung ist durch Bescheid zu entziehen, wenn“ (Z 1 bis 4) „und die Voraussetzungen für eine Aussetzung gemäß § 16 nicht vorliegen“.
* **§ 15:** „für sechs Monate ausgesetzt werden“.
* **§ 16 Abs 1:** „Die Aussetzung der Akkreditierung kann von Amtswegen für sechs Monate erfolgen, wenn“.
* **§ 18:** „mit einer Geldstrafe bis zu 10.000 Euro zu bestrafen“.
* **§ 21 Abs 1:** „tritt mit Ablauf des 20. April 2012 außer Kraft“.

## Geltungsbeginn

Das Gesetz gilt für Tage ab dem 21. April 2012 (§ 21 Abs 1 setzt das Akkreditierungsgesetz 1992 mit Ablauf des 20. April 2012 außer
Kraft). Die Funktionen mit einem `stichtag` geben für einen früheren Tag `none` aus oder sagen nichts; das Gesetz von 1992 ist nicht
modelliert.

## Annahmen

* **Zählweise der acht Wochen (§ 9 Abs 2):** Der Wortlaut „beginnend vom letzten Tag der Begutachtung“ zählt diesen Tag mit: das
  Ende ist der Tag +55 (Lesart A). Nach § 32 Abs 2 AVG und § 902 ABGB zählt der Ereignistag nicht mit: das Ende ist der Tag +56
  (Lesart B). Das Modell rechnet beide und sagt `offen` zwischen den beiden Enden, wenn sie verschieden fallen.
* **Hemmung durch COVID-19:** Die Hemmung der Fristen nach dem COVID-19-VwBG (22. 3. bis 30. 4. 2020) betrifft Fristen vor Behörden
  und Gerichten. Ob sie die Fristen des § 9 (gegenüber der Stelle und dem Sachverständigen) erfasst, ist nicht geprüft: Reicht eine Frist
  in diese Zeit, sagt `korrekturfristRechtzeitig` bis zum früheren Ende `ja`, danach `offen` bis zum spätestmöglichen Tag jeder
  Lesart (`Grundlagen.SpaetestesEnde2020`), dann `nein`; `nachfristEnde` reicht bis zu diesem Tag.
* **Verschiebung am freien Tag:** Die Frist ist vom Gesetz gesetzt (Art 1 Abs 1 lit a EuFrÜb). Es gilt Art 5 EuFrÜb, bei einem
  Ende am 24. Dezember oder Karfreitag die Lesart nach § 33 Abs 2 AVG; `endeAvgOderArt5` rechnet beide.
* **Beginn der vierwöchigen Nachfrist (§ 9 Abs 4):** Der Text sagt nicht, ob sie mit der Mitteilung des Sachverständigen oder erst
  nach dem Ende der Achtwochenfrist beginnt. Das Modell verlangt den Beginn als Eingabe (`beginn`); der Aufrufer nennt die Lesart.
* **Monate (§ 13 Abs 2, § 15, § 16 Abs 1):** Der Text zählt „sechs Monate“ ohne Angabe des Tages. Das Modell rechnet den Tag vor dem
  gleichnamigen Tag im siebten Monat (Lesart A) und den gleichnamigen Tag selbst (Lesart B); fehlt der Tag, gilt das Monatsende
  (Klemmregel von `Datum.plusMonate`). Dazwischen `offen`.
* **Entzug und Aussetzung (§ 14):** Der Schlussteil „und die Voraussetzungen für eine Aussetzung gemäß § 16 nicht vorliegen“ gilt
  für alle Z 1 bis 4. Das Modell macht daraus eine Bedingung, die jede der Z trägt.
* **Wertungen:** Die Tatbestandsmerkmale ‚wesentliche Akkreditierungsanforderungen‘ (§ 14 Z 1) und „wiederholt“ (§ 14 Z 4) stehen in den
  Eingaben vom Typ `Wertung` ohne Voreinstellung.
* **§ 14 Z 3 (‚während der Aussetzung ausgeübt‘):** Trägt der Schlussteil auch für Z 3, bliebe Z 3 nach einer Aussetzung fast leer. Liest man
  ihn nur für die übrigen Gründe, führt Z 3 immer zum Entzug. Das Modell sagt `offen`, wenn Z 3 erfüllt ist und Aussetzungsgründe vorliegen.

## Rechtsprechung

Keine Entscheidung zu den hier modellierten Paragraphen gefunden (Abfragen im RIS am 30. Dezember 2026 nach der Norm „AkkG 2012“ bei den
ordentlichen Gerichten, VwGH, VfGH und BVwG; bei OGH und VfGH zusätzlich nach dem Wort Akkreditierungsgesetz, dort nur die Fundstellen
des Wortes gesichtet). VwGH Ra 2023/04/0022 vom 10. 12. 2024 betrifft die vergaberechtliche Befugnis und keinen dieser Paragraphen.
Die Treffer zum Gesetz von 1992 sind nicht verwendet.

## Befunde

* **Im Beispiel ändert die Zählweise nichts (`akkg_korrekturfrist_wochenende`):** Beim Begutachtungsende am 5. 1. 2026 (Montag) fällt das Ende
  in beiden Lesarten auf Montag, 2. 3. 2026. Ein Ende, bei dem die Lesarten auseinanderfallen,
  ist `offen` (`akkg_korrekturfrist_offen`).
* **Der Schlussteil des § 14 nimmt dem Entzug den Fall, in dem eine Aussetzung nach § 16 vorliegt (`akkg_entzug_nur_ohne_aussetzung`):**
  Liegt eine Voraussetzung des § 16 vor, verlangt das Gesetz wegen Z 1, 2 und 4 keinen Entzug (`akkg_entzug_bei_aussetzungsgrund`);
  zu Z 3 siehe Annahmen. Ob dann ausgesetzt wird, sagt § 16 mit „kann“ (Ermessen, nicht
  gerechnet).

## Nicht modelliert

* § 1 bis § 8, § 10 und § 11, § 17, § 19, § 20 und § 22: Zuständigkeit, Akkreditierungsbeirat, Anforderungen an die Stellen, Gebühren
  (Pauschbeträge nach § 10 stehen in einer Verordnung, nicht im Gesetz), Überwachung, Versicherung, Aufbewahrung nach § 12 Abs 8 (ab
  wann die zehn Jahre laufen, sagt der Text nicht), Übergangsrecht § 20 Abs 3 (Frist 31. 12. 2014 abgelaufen).
* § 9 Abs 1 und Abs 5 bis 10 (Auswahl und Pflichten der Sachverständigen, Geheimhaltung, Befangenheit).
* § 12 Abs 1 bis 5 und 7 (Meldepflichten, Eignungsprüfungen, Zutritt, Versicherungssummen nach Verordnung).
* § 16 Abs 3 (Aufhebung der Aussetzung, sobald die Gründe wegfallen): ein Ereignis ohne Frist.
* § 17 (Einschränkung des Umfangs) ist nicht gerechnet.

@nicht-modelliert p9/abs1: Auswahl der Sachverständigen und Begutachtung nach Vorgaben; keine Rechenregel.
@nicht-modelliert p9/abs5: Pflicht des Sachverständigen zur Mitteilung von Nichtkonformitäten; keine Frist.
@nicht-modelliert p9/abs6: Geheimhaltung der Sachverständigen; keine Rechenregel.
@nicht-modelliert p9/abs7: Ablehnung bei fehlender Unbefangenheit; Wertung ohne Frist.
@nicht-modelliert p9/abs8: Begutachtung nach Vorgaben der Stelle.
@nicht-modelliert p9/abs9: Weiterbildung und Mitteilungspflicht der Sachverständigen.
@nicht-modelliert p9/abs10: Nachbesserung ohne Kostenersatz auf Verlangen; keine Frist.
@nicht-modelliert p12/abs1: Unterrichtung über signifikante Änderungen „unverzüglich“; kein Zeitraum in Tagen.
@nicht-modelliert p12/abs2: Teilnahme an Eignungsprüfungen auf eigene Kosten.
@nicht-modelliert p12/abs3: Dokumentenvorlage auf Anfrage.
@nicht-modelliert p12/abs4: Zutritt „ohne unnötigen Aufschub“; kein Zeitraum.
@nicht-modelliert p12/abs5: Beobachtung der Tätigkeit ermöglichen.
@nicht-modelliert p12/abs7: Versicherung; Mindesthöhe nach Verordnung.
@nicht-modelliert p12/abs8: Aufbewahrung zehn Jahre; Beginn des Laufs im Text nicht genannt.
@nicht-modelliert p16/abs3: Aufhebung der Aussetzung, wenn die Gründe wegfallen; ein Ereignis ohne Frist.
@nicht-modelliert p21/abs1: Außerkrafttreten des Gesetzes von 1992 am 20. 4. 2012; der Stichtag ist Eingabe der Strafobergrenze.
@nicht-modelliert p21/abs2: Außerkrafttreten der Kalibrierverordnung von 1994 am selben Tag; keine Rechenregel.
@nicht-modelliert p21/abs3: Fortgeltung der Gebühren-, Versicherungs- und Zeichenverordnungen; keine Frist.
@nicht-modelliert p21/abs4: Aufhebung von Teilen der Kalibrierdienstverordnung; keine Rechenregel.
@nicht-modelliert p13/abs1: Beendigung der Berechtigung (Entzug, Untergang, Zurücklegung); keine Frist.
@nicht-modelliert p9/abs3: Abschluss des Begutachtungsberichts nach Ablauf der Frist des Absatzes 2; die Frist selbst ist in `korrekturfristEnde` gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 12, 13, 14, 15, 16, 18, 21 Akkreditierungsgesetz 2012 (Begutachtungsfristen, Jahresbericht, Aussetzung, Entzug, Strafrahmen) | `akkg_korrekturfrist_wochenende`, `akkg_entzug_nur_ohne_aussetzung`, `akkg_strafe_tatbestaende`

namespace AustrianLawLean.AkkG.Akkreditierungsgesetz2012

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (endeAvgOderArt5 Ende)
open AustrianLawLean.Grundlagen.SpaetestesEnde2020 (beruehrt spaetestens)


/-- Das frühere und das spätere Ende zweier Lesarten, `offen` dazwischen, wenn sie verschieden fallen. -/
def zusammen (a b : Ende) : Ende :=
  Ende.aus (min a.frueh b.frueh) (max a.spaet b.spaet)

/-- **§ 9 Abs 2:** Das Ende der acht Wochen nach dem letzten Tag der Begutachtung, in beiden Zählweisen: Lesart A zählt den Tag
    mit (Tag +55), Lesart B nicht (Tag +56). Ein Ende am freien Tag rückt nach `endeAvgOderArt5`.
    @key p9/abs2 -/
def korrekturfristEnde (letzterTag : Datum) : Ende :=
  zusammen (endeAvgOderArt5 (Datum.plusTage letzterTag 55)) (endeAvgOderArt5 (Datum.plusTage letzterTag 56))

/-- **§ 9 Abs 2 (Wirkung):** Ob eine Korrekturmaßnahme am Tag `eingang` rechtzeitig vorgelegt wurde. Reicht die Frist in die Zeit
    vom 22. 3. bis 30. 4. 2020, ist ein Eingang nach dem früheren Ende `offen`, nach dem spätestmöglichen Tag `nein` (siehe Annahmen). -/
def korrekturfristRechtzeitig (letzterTag eingang : Datum) : Wertung :=
  if Datum.le ⟨2012, 4, 21⟩ letzterTag && Datum.le ⟨2000, 1, 1⟩ eingang then
    if Datum.le letzterTag ⟨2020, 4, 30⟩ && decide ((Datum.toTag ⟨2020, 3, 22⟩) ≤ (korrekturfristEnde letzterTag).spaet) then
      (if eingang.toTag ≤ (korrekturfristEnde letzterTag).frueh then ja
       else if Datum.le eingang (spaetestens letzterTag (·.plusTage 56)) then offen else nein)
    else (korrekturfristEnde letzterTag).rechtzeitig eingang.toTag
  else offen

/-- **§ 9 Abs 4:** Das Ende der vier Wochen ab `beginn` (Lesart des Aufrufers, siehe Annahmen), in beiden Zählweisen.
    Reicht die Frist in das Frühjahr 2020, reicht das späte Ende bis zum spätestmöglichen Tag (siehe Annahmen).
    @key p9/abs4 -/
def nachfristEnde (beginn : Datum) : Ende :=
  let e := zusammen (endeAvgOderArt5 (Datum.plusTage beginn 27)) (endeAvgOderArt5 (Datum.plusTage beginn 28))
  if beruehrt beginn (·.plusTage 28) then Ende.aus e.frueh (spaetestens beginn (·.plusTage 28)).toTag else e

/-- **§ 12 Abs 6:** Der Jahresbericht ist „bis spätestens ersten März des Folgejahres“ vorzulegen: das Ende ist der 1. März des
    folgenden Jahres, ein freier Tag rückt nach `endeAvgOderArt5`.
    @key p12/abs6 -/
def jahresberichtEnde (berichtsjahr : Nat) : Ende :=
  endeAvgOderArt5 ⟨berichtsjahr + 1, 3, 1⟩

/-- **§ 13 Abs 2, § 15, § 16 Abs 1:** Das Ende von „sechs Monaten“ ab `beginn` in den beiden Lesarten: der Tag vor dem
    gleichnamigen Tag im siebten Monat und der gleichnamige Tag selbst (Klemmregel für Monatsenden).
    Für § 15 rechnet das Modell nur die Dauer; Antrag, Sitzwechsel und Verhinderung sind Eingaben, die hier nicht geprüft werden.
    @key p13/abs2
    @key p15
    @key p16/abs1 -/
def sechsMonateEnde (beginn : Datum) : Ende :=
  Ende.offen (Datum.toTag (Datum.vortag (Datum.plusMonate beginn 6))) (Datum.toTag (Datum.plusMonate beginn 6))

/-- **§ 16 Abs 1 und 2:** Die Tatsachen, die eine Aussetzung der Akkreditierung tragen. Jedes Feld ist eine Wertung ohne
    Voreinstellung; `offen` heißt, dass der Sachverhalt nicht feststeht.
    @key p16/abs1
    @key p16/abs2 -/
structure AussetzungsLage where
  /-- § 16 Abs 1 Z 1: festgestellte Nichtkonformitäten nicht innerhalb der Fristen nach § 9 behoben. -/
  nichtBehoben : Wertung
  /-- § 16 Abs 1 Z 2: planmäßige Begutachtungen aus Verschulden der Stelle nicht zeitgerecht durchgeführt. -/
  begutachtungVerschuldet : Wertung
  /-- § 16 Abs 1 Z 3: mittels Bescheid gesetzte Fristen nicht eingehalten. -/
  bescheidfristVersaeumt : Wertung
  /-- § 16 Abs 2: teilweise Aussetzung, weil wesentliche Erfordernisse eines Teils entfallen und nicht innerhalb der Fristen behoben sind. -/
  teilweise : Wertung

/-- Ob eine Voraussetzung für eine Aussetzung nach § 16 vorliegt: eine der Z 1 bis 3 oder die teilweise Aussetzung. -/
def aussetzungVorliegt (l : AussetzungsLage) : Wertung :=
  oder (oder (oder l.nichtBehoben l.begutachtungVerschuldet) l.bescheidfristVersaeumt) l.teilweise

/-- Die Gründe des § 14 Z 1 bis 4 (Entzug durch Bescheid), je eine Wertung ohne Voreinstellung.
    @key p14 -/
structure EntzugsGrund where
  /-- § 14 Z 1: wesentliche Akkreditierungsanforderungen nicht erfüllt. -/
  wesentlichNichtErfuellt : Wertung
  /-- § 14 Z 2: den Pflichten oder behördlichen Anordnungen nach § 12 nicht nachgekommen. -/
  pflichtenNichtErfuellt : Wertung
  /-- § 14 Z 3: während der Aussetzung ausgeübt. -/
  waehrendAussetzung : Wertung
  /-- § 14 Z 4: Akkreditierungszeichen wiederholt missbräuchlich verwendet. -/
  zeichenMissbrauch : Wertung

/-- **§ 14 (Entzug ist zu verfügen):** Einer der Gründe Z 1 bis 4 liegt vor, und die Voraussetzungen für eine Aussetzung nach § 16
    liegen nicht vor (Schlussteil). Für Z 3 bei vorliegenden Aussetzungsgründen `offen` (zwei Lesarten, siehe Kopf). `aus` ist `aussetzungVorliegt`. Ein `offen` in einem der beiden Teile
    bleibt `offen`, außer ein Gegenstand ist sicher ausgeschlossen.
    @key p14 -/
def entzugVerfuegt (g : EntzugsGrund) (aus : Wertung) : Wertung :=
  oder (und (oder (oder g.wesentlichNichtErfuellt g.pflichtenNichtErfuellt) g.zeichenMissbrauch) (nicht aus))
    (und g.waehrendAussetzung (oder (nicht aus) offen))

/-- **§ 18 Z 1 bis 3:** Die Tatbestände, je eine Wertung ohne Voreinstellung.
    @key p18 -/
structure Tat where
  /-- Z 1: behördlichen Anordnungen nach § 12 nicht oder nur mit ungerechtfertigter Verzögerung nachgekommen. -/
  nachkommen : Wertung
  /-- Z 2: die akkreditierte Tätigkeit nicht den Vorschriften entsprechend ausgeübt. -/
  nichtEntsprechend : Wertung
  /-- Z 3: das Akkreditierungszeichen missbräuchlich verwendet. -/
  zeichenMissbrauch : Wertung

/-- **§ 18 (Verwaltungsübertretung):** Eine Verwaltungsübertretung liegt vor, wenn eine der Z 1 bis 3 erfüllt ist. Die Subsidiarität
    gegenüber gerichtlich strafbaren Tatbeständen ist nicht modelliert (allgemeine Regel des VStG, im Index nicht gelesen).
    @key p18 -/
def verwaltungsuebertretung (t : Tat) : Wertung :=
  oder (oder t.nachkommen t.nichtEntsprechend) t.zeichenMissbrauch

/-- **§ 18 (Strafrahmen, Stichtag):** Geldstrafe bis 10 000 Euro, in Cent. Vor dem 21. April 2012 sagt das Modell nichts
    (`none`). -/
def strafobergrenzeCent (stichtag : Datum) : Option Nat :=
  if Datum.le ⟨2012, 4, 21⟩ stichtag then some 1000000 else none

/-! ## Beispiele und Sätze -/

/-- **Frage (Lesart A gegen B):** Ein Begutachtungsende am Montag, 5. 1. 2026, lässt die acht Wochen am 2. 3. 2026 enden. -/
theorem akkg_korrekturfrist_wochenende : korrekturfristEnde ⟨2026, 1, 5⟩ = Ende.am (Datum.toTag ⟨2026, 3, 2⟩) := by decide

/-- **Beispiel für `offen`:** Ein Begutachtungsende am Donnerstag, 8. 1. 2026, ergibt Lesart A am 4. 3. und Lesart B am 5. 3. 2026. -/
theorem akkg_korrekturfrist_offen : korrekturfristEnde ⟨2026, 1, 8⟩ = Ende.offen (Datum.toTag ⟨2026, 3, 4⟩) (Datum.toTag ⟨2026, 3, 5⟩) := by decide

/-- Eine Korrekturmaßnahme am 3. 3. 2026 kommt nach dem 2. 3. zu spät; am 2. 3. ist sie rechtzeitig. -/
theorem akkg_korrekturfrist_rechtzeitig : korrekturfristRechtzeitig ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ = ja ∧ korrekturfristRechtzeitig ⟨2026, 1, 5⟩ ⟨2026, 3, 3⟩ = nein := by
  decide

/-- Frühjahr 2020: Nach einem Begutachtungsende am 3. 2. 2020 ist der 30. 3. 2020 rechtzeitig, der 15. 4. 2020 offen, nach dem 26. 6. 2020
    `nein`; endet die Frist vor dem 22. 3. 2020, bleibt es beim `nein`. -/
theorem akkg_korrekturfrist_fruehjahr_2020 : korrekturfristRechtzeitig ⟨2020, 2, 3⟩ ⟨2020, 3, 30⟩ = ja ∧
    korrekturfristRechtzeitig ⟨2020, 2, 3⟩ ⟨2020, 4, 15⟩ = offen ∧ korrekturfristRechtzeitig ⟨2020, 2, 3⟩ ⟨2020, 6, 26⟩ = offen ∧
    korrekturfristRechtzeitig ⟨2020, 2, 3⟩ ⟨2020, 6, 29⟩ = nein ∧ korrekturfristRechtzeitig ⟨2020, 1, 6⟩ ⟨2020, 3, 10⟩ = nein := by
  decide +kernel

/-- Der Jahresbericht für 2025 ist am 1. 3. 2026 (Sonntag) fällig und verschiebt sich auf Montag, 2. 3. 2026. -/
theorem akkg_jahresbericht_wochenende : jahresberichtEnde 2025 = Ende.am (Datum.toTag ⟨2026, 3, 2⟩) := by decide

/-- Sechs Monate ab dem 31. 8. 2026 enden nach Klemmregel am 28. 2. 2027 (Lesart B) oder am Tag davor (Lesart A). -/
theorem akkg_sechs_monate_offen : sechsMonateEnde ⟨2026, 8, 31⟩ = Ende.offen (Datum.toTag ⟨2027, 2, 27⟩) (Datum.toTag ⟨2027, 2, 28⟩) := by decide

/-- Nicht-Leerheit der Entzugsregel: Ein Grund, ohne Aussetzung, führt zum Entzug; mit Aussetzung nicht. -/
theorem akkg_entzug_nicht_nur_mit_grund : entzugVerfuegt ⟨ja, nein, nein, nein⟩ nein = ja ∧ entzugVerfuegt ⟨ja, nein, nein, nein⟩ ja = nein ∧
    entzugVerfuegt ⟨nein, nein, nein, nein⟩ nein = nein ∧ entzugVerfuegt ⟨offen, nein, nein, nein⟩ nein = offen := by
  decide

/-- Eine Aussetzung nach § 16 Abs 1 Z 2 verhindert den Entzug nach § 14 (Schlussteil). -/
theorem akkg_entzug_nur_ohne_aussetzung : entzugVerfuegt ⟨ja, nein, nein, nein⟩ (aussetzungVorliegt ⟨nein, ja, nein, nein⟩) = nein := by decide

/-- Liegt ein Aussetzungsgrund vor und ist Z 3 nicht erfüllt, führt kein Grund zum Entzug. -/
theorem akkg_entzug_bei_aussetzungsgrund (a b c : Wertung) : entzugVerfuegt ⟨a, b, nein, c⟩ ja = nein := by
  cases a <;> cases b <;> cases c <;> rfl

/-- Z 3 bei vorliegendem Aussetzungsgrund ist `offen`. -/
theorem akkg_entzug_z3_offen : entzugVerfuegt ⟨nein, nein, ja, nein⟩ ja = offen ∧ entzugVerfuegt ⟨nein, nein, ja, nein⟩ nein = ja := by
  decide

/-- Die Nachfrist ab Montag, 5. 1. 2026, endet in beiden Lesarten am Montag, 2. 2. 2026. -/
theorem akkg_nachfrist_beispiel : nachfristEnde ⟨2026, 1, 5⟩ = Ende.am (Datum.toTag ⟨2026, 2, 2⟩) := by decide

/-- Vier Wochen ab dem 9. 3. 2020: frühestens am 6. 4. (rechnerisch), spätestens am 29. 5. 2020 (Neubeginn am 1. Mai). -/
theorem akkg_nachfrist_fruehjahr_2020 :
    nachfristEnde ⟨2020, 3, 9⟩ = Ende.offen (Datum.toTag ⟨2020, 4, 6⟩) (Datum.toTag ⟨2020, 5, 29⟩) := by
  decide +kernel

/-- Ein Tatbestand der Z 1 bis 3 genügt, und keiner ist keine Verwaltungsübertretung. -/
theorem akkg_strafe_tatbestaende : verwaltungsuebertretung ⟨nein, nein, ja⟩ = ja ∧ verwaltungsuebertretung ⟨ja, nein, nein⟩ = ja ∧
    verwaltungsuebertretung ⟨nein, ja, nein⟩ = ja ∧ verwaltungsuebertretung ⟨nein, nein, nein⟩ = nein := by
  decide

/-- Die Strafobergrenze gilt nur ab dem Stichtag; davor sagt das Modell nichts. -/
theorem akkg_strafobergrenze_stichtag : strafobergrenzeCent ⟨2012, 4, 20⟩ = none ∧ strafobergrenzeCent ⟨2012, 4, 21⟩ = some 1000000 := by decide

-- Ränder der Fassung und der Eingaben.
example : korrekturfristRechtzeitig ⟨2012, 4, 21⟩ ⟨2000, 1, 1⟩ = .ja ∧ korrekturfristRechtzeitig ⟨2012, 4, 21⟩ ⟨2012, 4, 22⟩ = .ja ∧
    korrekturfristRechtzeitig ⟨2012, 4, 22⟩ ⟨2012, 4, 22⟩ = .ja ∧ korrekturfristRechtzeitig ⟨2012, 4, 20⟩ ⟨2012, 5, 1⟩ = .offen ∧
    korrekturfristRechtzeitig ⟨2012, 4, 21⟩ ⟨1999, 12, 31⟩ = .offen := by decide +kernel
-- Frühjahr 2020: letzter Begutachtungstag 30. April 2020 mit Fenster; Dezember 2019 ohne.
example : korrekturfristRechtzeitig ⟨2020, 4, 30⟩ ⟨2020, 6, 26⟩ = .offen ∧ korrekturfristRechtzeitig ⟨2020, 4, 30⟩ ⟨2020, 6, 27⟩ = .nein ∧
    korrekturfristRechtzeitig ⟨2019, 12, 1⟩ ⟨2020, 3, 1⟩ = .nein := by decide +kernel
-- Nachfrist: vier Wochen ab Beginn in beiden Zählweisen, im Frühjahr 2020 bis zum spätestmöglichen Tag.
example : nachfristEnde ⟨2027, 3, 1⟩ = .am 156047 ∧ nachfristEnde ⟨2027, 3, 5⟩ = .offen 156049 156050 ∧
    nachfristEnde ⟨2027, 3, 6⟩ = .offen 156050 156053 ∧ nachfristEnde ⟨2020, 2, 23⟩ = .offen 153484 153551 := by decide +kernel

end AustrianLawLean.AkkG.Akkreditierungsgesetz2012

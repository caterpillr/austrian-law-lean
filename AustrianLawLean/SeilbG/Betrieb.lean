import AustrianLawLean.SeilbG.Anlage
import AustrianLawLean.SeilbG.Konzession
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Überprüfungen, Betriebsleiter, Erlöschen der Genehmigung (SeilbG 2003)

Fassung: RIS, Gesamtfassung des Seilbahngesetzes 2003 (Gesetzesnummer 20002994), Stand 22. Dezember 2026.
Dokumentnummern: § 49 `NOR40209235`, § 51 `NOR40209236`, § 81 `NOR40209247`, § 84 `NOR40209250`, § 104 `NOR40209255`,
§ 110 `NOR40209257`, § 121 `NOR40228890`.
§ 3 SeilbÜV 2013 in der geltenden Fassung `NOR40176324` (ab 26. November 2015; Abs 1, 7 und 8 am 28. Dezember 2026
mit den hier zitierten Worten verglichen). Seilbahnüberprüfungs-Verordnung 2013 (SeilbÜV 2013), BGBl. II Nr. 375/2013
(§§ 2 und 7 in der kundgemachten Fassung, spätere Änderungen nicht geprüft), in Kraft ab 1. Jänner 2014.
CC BY 4.0, Quelle: Rechtsinformationssystem des Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 49 Abs 1:** „Das Seilbahnunternehmen hat seine Seilbahnen auf eigene Kosten in zumindest fünfjährigen Zeitabständen einer wiederkehrenden Überprüfung gemäß § 9 Abs. 1“
* **§ 49 Abs 2:** „Bei nicht öffentlichen Seilbahnen dürfen diese Überprüfungen auch durch fachkundige Personen in abwechselnder Reihenfolge mit den Seilbahnüberprüfungsstellen erfolgen.“
* **§ 51 Abs 1:** „Das Seilbahnunternehmen hat seine Seilbahnen auf eigene Kosten in zumindest fünfjährigen Zeitabständen einer Überprüfung im Hinblick auf Maßnahmen des vorbeugenden Brandschutzes“
* **§ 51 Abs 2:** „hat die erste derartige Überprüfung bis 1. November 2004 zu erfolgen, sofern nicht durch die Behörde einem begründeten Antrag um Verlängerung dieser Frist stattgegeben wird.“
* **§ 81 Abs 1:** „Für den Betriebsleiter ist mindestens ein Betriebsleiter-Stellvertreter je Seilbahn zu bestellen. Bei nicht öffentlichen Seilbahnen besteht keine Verpflichtung zur Bestellung eines Betriebsleiter-Stellvertreters.“
* **§ 84:** „Die regelmäßige Übernahme der Tätigkeit eines verantwortlichen Betriebsleiters oder eines Betriebsleiter-Stellvertreters durch den Vorstand oder Geschäftsführer des Seilbahnunternehmens ist unzulässig. Eine lediglich befristete Übernahme dieser Tätigkeit ist zulässig, sofern dieses Organ des Seilbahnunternehmens über das erforderliche Betriebsleiterpatent verfügt.“
* **§ 104 Abs 2:** „Das Seilbahnunternehmen ist verpflichtet, Unfälle und Störungen im Seilbahnbetrieb von Standseilbahnen, Pendelbahnen, Kabinenbahnen und Kombibahnen der Sicherheitsuntersuchungsstelle des Bundes zu melden.“
* **§ 110 Abs 2:** „Die Genehmigung gemäß Abs. 1 erlischt, wenn der Betrieb der nicht öffentlichen Seilbahn nicht binnen fünf Jahren nach erteilter Genehmigung aufgenommen oder durch mehr als fünf Jahre hindurch unterbrochen wird.“
* **§ 3 Abs 1 SeilbÜV 2013 (BGBl. II Nr. 375/2013):** ‚Die wiederkehrende Überprüfung von Seilbahnen hat in fünfjährigen Abständen zu erfolgen.‘
* **§ 3 Abs 7 SeilbÜV 2013:** ‚Die Frist für eine wiederkehrende Überprüfung kann ohne Wirkung auf die Frist für die nächste Überprüfung bis zu einem halben Jahr über- oder unterschritten werden.‘
* **§ 121 Abs 1:** „Der Ablauf der in den §§ 26 Z 2, 27 Z 2, 28 Abs. 1 und 3, 43 Abs. 2, 49 Abs. 1 und 51 Abs. 1 sowie in der Seilbahnüberprüfungs-Verordnung 2013, BGBl. II Nr. 375/2013, geregelten Fristen, welche nach dem 13. März 2020 ablaufen würden, wird bis zum 30. April 2020 gehemmt.“

## Geltungsbeginn

Modelliert ist der Text ab dem 1. Dezember 2018; die SeilbÜV 2013 gilt ab dem 1. Jänner 2014. Gelesene Unterschiede der früheren
Fassungen: § 49 (`NOR40046177`) verlangte bei nicht öffentlichen Seilbahnen die Überprüfung durch eine akkreditierte Stelle nur
alle zehn Jahre, dazwischen alle fünf Jahre durch fachkundige Personen; § 81 Abs 1 (`NOR40092166`) verlangte ein bis drei
Stellvertreter auch bei nicht öffentlichen Bahnen (`mindestbestellungenZum`). Die §§ 51, 84 und 110 Abs 2 sind, soweit hier
gerechnet, im Ergebnis gleich (§ 110 Abs 2 gelesen ab dem 14. November 2007). § 104 vor 2018 ist nicht gelesen.

## Rechtsprechung

VwGH 30. 6. 2015, 2013/03/0045 (ECLI:AT:VWGH:2015:2013030045.X00; Schleppliftanlagen, § 110 Abs 2): Ein nicht näher dargelegter bloßer ‚Probebetrieb‘ und
‚Einzelfahrten‘ konnten die Feststellung der Behörde, der Betrieb sei durch mehr als fünf Jahre unterbrochen gewesen, nicht in
Frage stellen. Ob einzelne Fahrten eine Unterbrechung beenden, sagt die Entscheidung damit nicht allgemein; das Modell nimmt den
Zeitraum der Unterbrechung als Eingabe. Normsuche zu § 81: keine Treffer. Zu den §§ 49, 51, 84 und 104 sowie zur SeilbÜV 2013
nicht gesucht (eine Volltextsuche ‚Seilbahn Überprüfung Frist‘ nach Rechtssätzen: keine Treffer).

## Befunde

* **Ein halbes Jahr Spielraum (`pruefstand_grenzen`):** Das Gesetz verlangt Abstände von höchstens fünf Jahren; die
  Verordnung nach § 49 Abs 4 lässt die Frist um bis zu ein halbes Jahr über- oder unterschreiten, mit beantragter Erstreckung um
  ein weiteres halbes Jahr, ohne dass sich die nächste Frist verschiebt. Danach ist der Betrieb einzustellen, wenn weder ein
  Bericht vorliegt noch ein Antrag rechtzeitig gestellt wurde.
* **Keine Meldepflicht für Unfälle auf Sesselbahnen (`unfallmeldung_systeme`):** § 104 Abs 2 nennt Standseil-, Pendel-, Kabinen-
  und Kombibahnen; Sesselbahnen, Sessellifte, Kombilifte und Schlepplifte nennt er nicht.

## Nicht modelliert

* Die Zeitabstände der ergänzenden Überprüfungen (§ 49 Abs 1 zweiter Halbsatz) und deren Inhalt: Verordnung nach § 49 Abs 4.
* Erleichterungen für nicht öffentliche Seilbahnen und Schlepplifte durch Verordnung nach § 111 (auch von den §§ 49, 49a, 51, 53,
  81, 82 und 84): nicht gelesen; die Funktionen rechnen die gesetzliche Grundregel.
* Die Übergangsfristen der SeilbÜV 2013 (§ 3 Abs 2 bis 5) und die Änderung des Fristbeginns (Abs 5); welchen Tag `beginn` trägt,
  gibt der Aufrufer an.
* Die Hauptuntersuchung nach der Betriebsvorschrift (§ 7, § 49 Abs 3).
* §§ 81 Abs 2 bis 4 (gemeinsamer Betriebsleiter, Untersagung, Abberufung), §§ 82, 83, 85 bis 89: Patent und Bestellung nach der
  Verordnung nach § 82 Abs 2 (siehe § 122 Abs 2 und Abs 4 Z 3).
* §§ 90, 91 (Einstellung, Schutzmaßnahmen), §§ 95 bis 103, 105 (Rechte und Pflichten ohne Zahl), §§ 106 bis 109 (Verhaltensregeln).
* Die Folge einer um mehr als ein halbes Jahr vorgezogenen Überprüfung für die nächste Frist.
* Welche Verlängerung die Behörde nach § 51 Abs 2 bewilligt, ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 SeilbÜV 2013, §§ 49, 51, 81 Abs 1, 84, 104 Abs 2, 110 Abs 2, 121 SeilbG | `pruefstand_grenzen`, `unfallmeldung_systeme`, `genehmigung_erloschen_grenzen`

namespace AustrianLawLean.SeilbG.Betrieb

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.SeilbG.Anlage
open AustrianLawLean.SeilbG.Konzession (terminRueckwaerts)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33 rechtzeitigMitOderOhneVerschiebung)

/-! ## Wiederkehrende Überprüfung (§§ 49 Abs 1, 121 SeilbG; § 3 SeilbÜV 2013) -/

/-- § 121 Abs 1 SeilbG: Liegt der Ablauf in der Zeit der Hemmung, also nach dem 13. März 2020 und spätestens am 30. April 2020?
Abs 3 erlaubte eine Verlängerung durch Verordnung bis längstens 31. Dezember 2021. Eine solche Verordnung ist im Bundesgesetzblatt
nicht gefunden (RIS, Suche am 28. Dezember 2026: Titel ‚Seilbahn*‘, 17 Treffer; Volltext zu COVID-19 und zur Hemmung); die
Funktionen rechnen daher mit dem 30. April 2020. -/
def gehemmt (ablauf : Datum) : Bool :=
  Datum.lt ⟨2020, 3, 13⟩ ablauf && Datum.le ablauf ⟨2020, 4, 30⟩

/-- Fälligkeit einer wiederkehrenden Überprüfung. -/
inductive Faelligkeit where
  /-- An diesem Tag (rechnerisch; ob er an freien Tagen rückt, sagt kein Text). -/
  | am (tag : Datum)
  /-- Die Frist wäre während der Hemmung nach § 121 Abs 1 SeilbG abgelaufen; das Modell rechnet ihr Ende nicht. -/
  | gehemmt
  deriving DecidableEq, Repr

/-- § 3 Abs 1 SeilbÜV 2013: Die Überprüfung hat in fünfjährigen Abständen zu erfolgen, gerechnet vom Tag der Betriebsbewilligung.
`beginn` ist dieser Tag (oder der nach § 3 Abs 2 bis 5 maßgebliche), `n` die Nummer der Überprüfung ab 1. § 121 Abs 1 SeilbG
hemmt den ‚Ablauf‘ von Fristen, die nach dem 13. März 2020 ablaufen würden, bis 30. April 2020. Lesart: Nur eine Frist, die in
dieser Zeit abgelaufen wäre, ist betroffen (Ablaufhemmung); eine später endende Frist bleibt, die Zeit der Hemmung wird ihr nicht
angehängt. Die späteren Fristen rechnet das Modell weiter ab `beginn` (Lesart: die Hemmung verschiebt das Raster nicht). -/
def faelligkeit (beginn : Datum) (n : Nat) : Faelligkeit :=
  let ende := beginn.plusJahre (5 * n)
  if Betrieb.gehemmt ende then .gehemmt else .am ende

/-- § 121 Abs 1 SeilbG: die Grenzen der Hemmung. Eine 2016 begonnene Frist endet 2021 und hat ein Datum. -/
theorem faelligkeit_offen_2020 :
    faelligkeit ⟨2015, 3, 13⟩ 1 = .am ⟨2020, 3, 13⟩ ∧ faelligkeit ⟨2015, 3, 14⟩ 1 = .gehemmt ∧
    faelligkeit ⟨2015, 4, 30⟩ 1 = .gehemmt ∧ faelligkeit ⟨2015, 5, 1⟩ 1 = .am ⟨2020, 5, 1⟩ ∧
    faelligkeit ⟨2016, 6, 1⟩ 1 = .am ⟨2021, 6, 1⟩ ∧ faelligkeit ⟨2021, 12, 31⟩ 1 = .am ⟨2026, 12, 31⟩ ∧
    faelligkeit ⟨2015, 3, 13⟩ 2 = .am ⟨2025, 3, 13⟩ := by decide +kernel

/-- Stand einer Überprüfung nach § 3 Abs 7 und 8 SeilbÜV 2013. -/
inductive Pruefstand where
  /-- Spätestens am Fälligkeitstag. -/
  | fristgerecht
  /-- § 3 Abs 7: bis zu einem halben Jahr nach der Fälligkeit, ohne Wirkung auf die nächste Frist. -/
  | imHalbenJahr
  /-- § 3 Abs 8: innerhalb der bewilligten Erstreckung, höchstens ein weiteres halbes Jahr. -/
  | mitErstreckung
  /-- Nach dem halben Jahr, Antrag rechtzeitig gestellt, keine Erstreckung bewilligt: Der Einstellungsbefehl des Abs 7 setzt das
  Fehlen eines rechtzeitigen Antrags voraus; was dann gilt, sagt der Text nicht. -/
  | antragOhneErstreckung
  /-- § 3 Abs 7 oder 8: Die Behörde hat den Betrieb einzustellen, bis ein Bericht den ordnungsgemäßen Zustand feststellt. -/
  | einstellung
  /-- Ein maßgebender Tag fällt auf einen freien Tag; ob er sich verschiebt, sagt kein Text. -/
  | offen
  /-- Fälligkeit vor dem 1. Jänner 2014 (die SeilbÜV 2013 galt noch nicht, § 7) oder Hemmung nach § 121 Abs 1. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- § 121 Abs 1 SeilbG, für die Fristen des § 3 Abs 7 und 8 SeilbÜV 2013: Liegt die Fälligkeit, der Antragstermin vier Wochen vor
dem Ende des halben Jahres, dieses Ende oder das Ende der längsten Erstreckung in der Zeit der Hemmung (`gehemmt`)? -/
def hemmungMoeglich (faellig : Datum) : Bool :=
  gehemmt faellig || gehemmt (Datum.ofTag ((faellig.plusMonate 6).toTag - 28)) || gehemmt (faellig.plusMonate 6) ||
    gehemmt (faellig.plusMonate 12)

/-- § 121 Abs 1 SeilbG: die Ränder je Frist. Antragstermin am 30. April 2020 (Fälligkeit 28. November 2019), Ende des halben
Jahres am 14. März 2020, Ende der Erstreckung am 14. März und am 30. April 2020; jeweils einen Tag daneben nicht. -/
theorem hemmung_raender :
    hemmungMoeglich ⟨2019, 11, 28⟩ = true ∧ hemmungMoeglich ⟨2019, 11, 29⟩ = false ∧
    hemmungMoeglich ⟨2019, 9, 14⟩ = true ∧ hemmungMoeglich ⟨2019, 9, 13⟩ = false ∧
    hemmungMoeglich ⟨2019, 3, 14⟩ = true ∧ hemmungMoeglich ⟨2019, 3, 13⟩ = false ∧
    hemmungMoeglich ⟨2019, 4, 30⟩ = true ∧ hemmungMoeglich ⟨2019, 5, 1⟩ = false := by decide +kernel

/-- § 3 Abs 7 SeilbÜV 2013: Der Antrag auf Verlängerung muss spätestens vier Wochen vor Ablauf des halben Jahres gestellt
sein. Rückwärts gerechnet; fällt der Termin auf einen freien Tag, ist zwischen dem Werktag davor und dem danach offen
(`SeilbG.Konzession.terminRueckwaerts`). Ob das halbe Jahr an einem freien Tag erst am nächsten Werktag endet, ist offen
(wie in `pruefstand`): Ein Antrag, der nur vom verschobenen Ende zurückgerechnet rechtzeitig ist, ist `offen`. Die SeilbÜV 2013
gilt ab dem 1. Jänner 2014 (§ 7); für frühere Fälligkeiten und bei Hemmung (`hemmungMoeglich`) `offen`. -/
def antragRechtzeitig (faellig antrag : Datum) : Wertung :=
  if Datum.lt faellig ⟨2014, 1, 1⟩ || hemmungMoeglich faellig then .offen
  else
    let ende := faellig.plusMonate 6
    let rechnen (e : Datum) : Wertung := (terminRueckwaerts (Datum.ofTag (e.toTag - 28))).rechtzeitig antrag.toTag
    match rechnen ende with
    | .ja => .ja
    | _ => match rechnen (fristendeAvg33 ende) with
      | .nein => .nein
      | _ => .offen

/-- § 3 Abs 6 bis 8 SeilbÜV 2013: `faellig` ist der Fälligkeitstag, `bericht` der Tag der Übergabe des Überprüfungsberichts
(Abs 6), `antrag` der Tag des Verlängerungsantrags, `erstreckungBis` das bewilligte Ende der Erstreckung (höchstens ein weiteres
halbes Jahr, Abs 8). Ob die Fristen an freien Tagen nach § 903 ABGB oder § 33 AVG auf den nächsten Werktag rücken, sagt die
Verordnung nicht (offene Lesart: beide Enden gerechnet). -/
def pruefstand (faellig bericht : Datum) (antrag erstreckungBis : Option Datum) : Pruefstand :=
  if Datum.lt faellig ⟨2014, 1, 1⟩ then .nichtModelliert
  else match rechtzeitigMitOderOhneVerschiebung faellig bericht with
  | .ja => .fristgerecht
  | .offen => .offen
  | .nein =>
    if hemmungMoeglich faellig then .nichtModelliert
    else match rechtzeitigMitOderOhneVerschiebung (faellig.plusMonate 6) bericht with
    | .ja => .imHalbenJahr
    | .offen => .offen
    | .nein =>
      match erstreckungBis with
      | some e =>
        let ende := if Datum.le e (faellig.plusMonate 12) then e else faellig.plusMonate 12
        match rechtzeitigMitOderOhneVerschiebung ende bericht with
        | .ja => .mitErstreckung
        | .offen => .offen
        | .nein => .einstellung
      | none =>
        match antrag with
        | some a =>
          match antragRechtzeitig faellig a with
          | .ja => .antragOhneErstreckung
          | .offen => .offen
          | .nein => .einstellung
        | none => .einstellung

/-- § 7 SeilbÜV 2013: Für Fälligkeiten vor dem 1. Jänner 2014 rechnet das Modell nicht. Fällig am 8. Juni 2027 endet das halbe
Jahr am Feiertag 8. Dezember; ein Antrag am 11. November ist nur vom verschobenen Ende her rechtzeitig. -/
theorem antrag_grenzen :
    antragRechtzeitig ⟨2013, 12, 31⟩ ⟨2013, 1, 1⟩ = .offen ∧ antragRechtzeitig ⟨2014, 1, 1⟩ ⟨2014, 1, 2⟩ = .ja ∧
    antragRechtzeitig ⟨2027, 6, 8⟩ ⟨2027, 11, 10⟩ = .ja ∧ antragRechtzeitig ⟨2027, 6, 8⟩ ⟨2027, 11, 11⟩ = .offen ∧
    antragRechtzeitig ⟨2027, 6, 8⟩ ⟨2027, 11, 12⟩ = .nein ∧
    pruefstand ⟨2013, 12, 31⟩ ⟨2015, 1, 1⟩ none none = .nichtModelliert ∧
    pruefstand ⟨2019, 3, 13⟩ ⟨2020, 6, 1⟩ none none = .einstellung ∧
    pruefstand ⟨2019, 3, 14⟩ ⟨2020, 6, 1⟩ none none = .nichtModelliert ∧
    pruefstand ⟨2020, 6, 2⟩ ⟨2020, 6, 2⟩ none none = .fristgerecht ∧
    pruefstand ⟨2021, 6, 1⟩ ⟨2023, 6, 1⟩ none none = .einstellung ∧
    pruefstand ⟨2020, 4, 1⟩ ⟨2020, 4, 2⟩ none none = .nichtModelliert ∧
    antragRechtzeitig ⟨2020, 6, 2⟩ ⟨2020, 6, 3⟩ = .ja ∧
    antragRechtzeitig ⟨2019, 11, 1⟩ ⟨2019, 11, 4⟩ = .offen := by decide +kernel

/-- § 3 Abs 7 und 8 SeilbÜV 2013: die Grenzen. Fällig am Freitag, 1. Juni 2029; das halbe Jahr endet am Samstag, 1. Dezember 2029,
vier Wochen davor ist Samstag, 3. November 2029. -/
theorem pruefstand_grenzen :
    pruefstand ⟨2029, 6, 1⟩ ⟨2029, 6, 1⟩ none none = .fristgerecht ∧
    pruefstand ⟨2029, 6, 1⟩ ⟨2029, 6, 4⟩ none none = .imHalbenJahr ∧
    pruefstand ⟨2029, 6, 1⟩ ⟨2029, 12, 1⟩ none none = .imHalbenJahr ∧
    pruefstand ⟨2029, 6, 1⟩ ⟨2029, 12, 3⟩ none none = .offen ∧
    pruefstand ⟨2029, 6, 1⟩ ⟨2029, 12, 4⟩ none none = .einstellung ∧
    pruefstand ⟨2029, 6, 1⟩ ⟨2029, 12, 4⟩ (some ⟨2029, 11, 2⟩) none = .antragOhneErstreckung ∧
    pruefstand ⟨2029, 6, 1⟩ ⟨2029, 12, 4⟩ (some ⟨2029, 11, 4⟩) none = .offen ∧
    pruefstand ⟨2029, 6, 1⟩ ⟨2029, 12, 4⟩ (some ⟨2029, 11, 6⟩) none = .einstellung ∧
    pruefstand ⟨2029, 6, 1⟩ ⟨2030, 3, 1⟩ none (some ⟨2030, 3, 1⟩) = .mitErstreckung ∧
    pruefstand ⟨2029, 6, 1⟩ ⟨2030, 3, 5⟩ none (some ⟨2030, 3, 1⟩) = .einstellung ∧
    pruefstand ⟨2029, 6, 1⟩ ⟨2030, 6, 4⟩ none (some ⟨2031, 1, 1⟩) = .einstellung := by decide +kernel

/-- Zahlenbeispiel zu § 3 Abs 7 SeilbÜV 2013 ‚ohne Wirkung auf die Frist für die nächste Überprüfung‘: Bei einer Über- oder
Unterschreitung bis zu einem halben Jahr bleibt es beim Raster der fünf Jahre; `faelligkeit` rechnet es ab dem Beginn. Was bei
einer noch früheren Prüfung gilt, ist nicht modelliert. -/
theorem naechste_frist_unveraendert :
    faelligkeit ⟨2024, 6, 1⟩ 1 = .am ⟨2029, 6, 1⟩ ∧ faelligkeit ⟨2024, 6, 1⟩ 2 = .am ⟨2034, 6, 1⟩ := by decide +kernel

/-- § 51 Abs 1: Die Brandschutzüberprüfung ist in zumindest fünfjährigen Abständen nötig; der Spielraum des § 3 Abs 7 SeilbÜV
2013 gilt für sie nicht (die Verordnung regelt die Überprüfung nach § 49). `letzte` ist der Tag der letzten Überprüfung;
eine Frist, die während der Hemmung nach § 121 Abs 1 abgelaufen wäre, bekommt kein Datum (siehe `faelligkeit`). -/
def brandschutzFaellig (letzte : Datum) : Faelligkeit := faelligkeit letzte 1

example : brandschutzFaellig ⟨2024, 6, 1⟩ = .am ⟨2029, 6, 1⟩ ∧ brandschutzFaellig ⟨2015, 4, 1⟩ = .gehemmt := by decide +kernel

/-- § 51 Abs 2: Erste Brandschutzüberprüfung bei am Inkrafttreten bestehenden Anlagen bis 1. November 2004, oder bis zu dem Tag,
bis zu dem die Behörde verlängert hat. -/
def ersteBrandschutzfrist (verlaengertBis : Option Datum) : Datum :=
  verlaengertBis.getD ⟨2004, 11, 1⟩

example : ersteBrandschutzfrist none = ⟨2004, 11, 1⟩ ∧ ersteBrandschutzfrist (some ⟨2005, 3, 1⟩) = ⟨2005, 3, 1⟩ := by decide

/-- § 49 Abs 2 und § 2 Abs 2 SeilbÜV 2013: Wer darf die wiederkehrende Überprüfung machen? Akkreditierte Stellen immer;
fachkundige Personen nur bei nicht öffentlichen Seilbahnen, erst nach der erstmaligen Durchführung und im Wechsel, also nicht
zweimal nacheinander. Die Hersteller bei Schleppliften mit niederer Seilführung sind nicht geführt. -/
def prueferZulaessig (a : Art) (v : Verkehr) (fachkundigePerson erstmalig letzteWarFachkundigePerson : Bool) : Bool :=
  if fachkundigePerson then nichtOeffentlich a v && !erstmalig && !letzteWarFachkundigePerson else true

/-- § 49 Abs 2: bei öffentlichen Bahnen nie eine fachkundige Person; bei nicht öffentlichen nie bei der ersten Überprüfung und
nur abwechselnd. -/
theorem pruefer_faelle :
    prueferZulaessig .pendelbahn .allgemein true false false = false ∧ prueferZulaessig .schlepplift .allgemein true false false = true ∧
    prueferZulaessig .schlepplift .allgemein true true false = false ∧ prueferZulaessig .schlepplift .allgemein true false true = false ∧
    prueferZulaessig .pendelbahn .allgemein false true true = true := by
  decide

/-! ## Betriebsleiter (§§ 81, 84) -/

/-- § 81 Abs 1: Wie viele Personen sind mindestens zu bestellen (verantwortlicher Betriebsleiter und Stellvertreter)? -/
def mindestbestellungen (a : Art) (v : Verkehr) : Nat :=
  if nichtOeffentlich a v then 1 else 2

/-- § 81 Abs 1: öffentliche Bahnen brauchen einen Stellvertreter, nicht öffentliche nicht. -/
theorem bestellung_faelle :
    mindestbestellungen .pendelbahn .allgemein = 2 ∧ mindestbestellungen .schlepplift .allgemein = 1 ∧
    mindestbestellungen .sesselbahn .werksverkehr = 1 := by decide

/-- § 84: Darf ein Vorstandsmitglied oder Geschäftsführer als Betriebsleiter tätig sein? `befristet`: nur vorübergehend. -/
def organAlsBetriebsleiter (befristet patent : Bool) : Bool := befristet && patent

/-- § 84: nur befristet und mit Patent. -/
theorem organ_faelle :
    organAlsBetriebsleiter true true = true ∧ organAlsBetriebsleiter false true = false ∧
    organAlsBetriebsleiter true false = false := by decide

/-! ## Unfälle (§ 104 Abs 2) -/

/-- § 104 Abs 2: Besteht die Meldepflicht an die Sicherheitsuntersuchungsstelle des Bundes? -/
def unfallmeldepflicht (a : Art) : Bool :=
  match a with
  | .standseilbahn | .pendelbahn | .kabinenbahn | .kombibahn => true
  | _ => false

/-- § 104 Abs 2: genau die vier genannten Systeme. -/
theorem unfallmeldung_systeme (a : Art) :
    unfallmeldepflicht a = true ↔ a = .standseilbahn ∨ a = .pendelbahn ∨ a = .kabinenbahn ∨ a = .kombibahn := by
  cases a <;> decide

example : unfallmeldepflicht .sesselbahn = false := by decide

/-! ## Erlöschen der Genehmigung nicht öffentlicher Seilbahnen (§ 110 Abs 2) -/

/-- § 110 Abs 2: Ist die Genehmigung erloschen, weil der Betrieb nicht binnen fünf Jahren nach ihrer Erteilung aufgenommen
wurde? `aufgenommen` ist der Tag der Betriebsaufnahme, `heute` der Tag der Frage. Fällt das Fristende auf einen freien Tag, ist
die Verschiebung eine offene Lesart. -/
def erloschenOhneBetrieb (erteilt : Datum) (aufgenommen : Option Datum) (heute : Datum) : Wertung :=
  (rechtzeitigMitOderOhneVerschiebung (erteilt.plusJahre 5) (aufgenommen.getD heute)).nicht

/-- § 110 Abs 2 zweiter Fall: eine Unterbrechung von mehr als fünf Jahren. `ende = none`: noch unterbrochen am Tag `heute`. -/
def erloschenDurchUnterbrechung (beginn : Datum) (ende : Option Datum) (heute : Datum) : Wertung :=
  (rechtzeitigMitOderOhneVerschiebung (beginn.plusJahre 5) (ende.getD heute)).nicht

/-- § 110 Abs 2: genau fünf Jahre schaden nicht, mehr schon; am Wochenende ist es offen (1. Juni 2035 ist ein Freitag,
1. Juni 2030 ein Samstag). -/
theorem genehmigung_erloschen_grenzen :
    erloschenOhneBetrieb ⟨2030, 6, 1⟩ (some ⟨2035, 6, 1⟩) ⟨2040, 1, 1⟩ = .nein ∧
    erloschenOhneBetrieb ⟨2030, 6, 1⟩ (some ⟨2035, 6, 5⟩) ⟨2040, 1, 1⟩ = .ja ∧
    erloschenOhneBetrieb ⟨2030, 6, 1⟩ none ⟨2035, 6, 1⟩ = .nein ∧ erloschenOhneBetrieb ⟨2030, 6, 1⟩ none ⟨2035, 6, 5⟩ = .ja ∧
    erloschenOhneBetrieb ⟨2025, 6, 1⟩ none ⟨2030, 6, 3⟩ = .offen ∧
    erloschenDurchUnterbrechung ⟨2030, 6, 1⟩ (some ⟨2035, 6, 1⟩) ⟨2040, 1, 1⟩ = .nein ∧
    erloschenDurchUnterbrechung ⟨2030, 6, 1⟩ (some ⟨2035, 6, 5⟩) ⟨2040, 1, 1⟩ = .ja ∧
    erloschenDurchUnterbrechung ⟨2030, 6, 1⟩ none ⟨2035, 6, 1⟩ = .nein ∧
    erloschenDurchUnterbrechung ⟨2030, 6, 1⟩ none ⟨2035, 6, 5⟩ = .ja := by decide +kernel

/-! ## Geltungsbeginn -/

/-- § 81 Abs 1 am Stichtag: vor dem 1. Dezember 2018 auch bei nicht öffentlichen Bahnen ein Stellvertreter (`NOR40092166`,
gelesen ist die Fassung ab 14. November 2007; davor `none`). -/
def mindestbestellungenZum (stichtag : Datum) (a : Art) (v : Verkehr) : Option Nat :=
  if geltend stichtag then some (mindestbestellungen a v)
  else if Datum.le ⟨2007, 11, 14⟩ stichtag then some 2
  else none

/-- § 81 Abs 1: beide Fassungen an ihren Grenzen. -/
theorem bestellung_geltung :
    mindestbestellungenZum ⟨2018, 11, 30⟩ .schlepplift .allgemein = some 2 ∧
    mindestbestellungenZum ⟨2018, 12, 1⟩ .schlepplift .allgemein = some 1 ∧
    mindestbestellungenZum ⟨2007, 11, 14⟩ .pendelbahn .allgemein = some 2 ∧
    mindestbestellungenZum ⟨2007, 11, 13⟩ .pendelbahn .allgemein = none := by decide +kernel

end AustrianLawLean.SeilbG.Betrieb

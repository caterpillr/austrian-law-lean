import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wohnhaussanierung in Wien (§§ 33 bis 59 WWFSG, II. Hauptstück)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 26. Dezember 2026, CC BY 4.0. Wiener Wohnbauförderungs- und
Wohnhaussanierungsgesetz (WWFSG; Gesetzesnummer 20000049) § 33 (`LWI40017130`, ab 1. Jänner 2025), § 34 (`LWI40016722`, ab
1. März 2024), § 35 (`LWI40017131`, ab 1. Jänner 2025), § 36 (`LWI40016724`), § 38 (`LWI40016726`), § 39 (`LWI40016727`), § 41
(`LWI40001216`), § 44 (`LWI40016728`), § 46 (`LWI40001221`), § 53 (`LWI40016687`), § 56 (`LWI40001232`), § 59 (`LWI40001235`).

Zitate:
* **§ 33 Abs 3 Z 1 WWFSG (Auszug):** „Gebäude, die zu mehr als der Hälfte im Eigentum des Bundes, eines Landes oder eines
  ausländischen Staates stehen, es sei denn, die Förderung wird vom Wohnungsinhaber beantragt“.
* **§ 34 Abs 1 Z 1 WWFSG (Auszug):** „ein Gebäude, dessen Gesamtnutzfläche nach der Sanierung mindestens zur Hälfte Wohnzwecken
  dient und in dem mindestens die Hälfte der Wohnungen der Voraussetzung gemäß Z 2 entspricht“.
* **§ 34 Abs 1 Z 2 WWFSG (Auszug):** „eine solche mit einer Nutzfläche von mindestens 22 Quadratmetern und von höchstens 150
  Quadratmetern“.
* **§ 34 Abs 1 Z 9 WWFSG (Auszug):** „15 Jahre noch nicht abgelaufen sind bzw. solange diese nicht zur Gänze zurückgezahlt
  wurden“.
* **§ 36 Z 1 lit a WWFSG (Auszug):** „deren Baubewilligung im Zeitpunkt der Antragstellung mindestens 20 Jahre zurückliegt“.
* **§ 38 WWFSG (Auszug):** „dürfen nur im Zusammenhang mit einer thermischen Sanierung der Gebäudehülle oder der Errichtung,
  Umgestaltung oder Nachrüstung gebäudetechnischer Systeme auf hocheffiziente alternative Energiesysteme gefördert werden.“
* **§ 39 Abs 1 WWFSG (Auszug):** „in 80 vH der für Erhaltungs- und Verbesserungsarbeiten voraussichtlich erzielbaren Einnahmen
  aus Hauptmietzinsen und Erhaltungs- und Verbesserungsbeiträgen gemäß MRG oder WGG der nächsten fünf Jahre keine Deckung
  finden.“
* **§ 39 Abs 2 WWFSG:** „Abs. 1 findet auf Maßnahmen gemäß § 37 Z 2 und Z 11 keine Anwendung.“
* **§ 44 Abs 2 WWFSG (Auszug):** „bei laufenden Zuschüssen nur für einen Zeitraum von mindestens zehn Jahren gewährt werden“,
  „innerhalb eines Jahres nach Baudurchführung die Verwendung der Eigenmittel nachzuweisen.“
* **§ 46 Abs 2 WWFSG (Auszug):** „jedoch nur auf nicht länger als drei Jahre vom Zeitpunkt der Geltendmachung des Anspruches aus
  der Bürgschaft zurückliegende Rückstände“.
* **§ 53 Abs 2 WWFSG (Auszug):** „Rechnungen dürfen, ausgenommen im Rahmen der Hauptmietzinsabrechnung, nur ein Datum bis sechs
  Monate vor Antragstellung aufweisen.“
* **§ 56 Abs 3 WWFSG (Auszug):** „die zweite sowie jeweils jede weitere vierte zur Sanierung beantragte bestandfreie Wohnung der
  Stadt Wien zur Vergabe zur Verfügung zu stellen hat“.
* **§ 59 Abs 1 WWFSG (Auszug):** „binnen zwölf Monaten nach Abschluß der Bauführung der Landesregierung die Endabrechnung zur
  Prüfung vorzulegen“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 33 Abs 3 Z 4 (fossile Heizkessel) und § 35 in dieser Fassung (mit Eigentümergemeinschaft) gelten ab 1. Jänner 2025; § 34, § 36,
§ 38, § 39, § 44 und § 53 ab 1. März 2024 (davor nannte § 39 Abs 1 zehn Jahre, bei Aufzügen und Komfortmaßnahmen fünf, und
Abs 2 einen Eigenanteil). Funktionen, deren Regel sich geändert hat, nehmen einen Tag und geben davor `none`. § 41, § 46, § 56 und
§ 59 lauten seit 2014 gleich. 

**Übergangsrecht:** LGBl. für Wien Nr. 9/2024 Art. II (in Kraft 1. März 2024) Abs 2: ‚Für alle zum Zeitpunkt des Inkrafttretens
bereits zugesicherten Förderungen im Sinne des § 56 WWFSG 1989 gelten die bisherigen gesetzlichen Bestimmungen.‘ (abweichend
davon nur § 69 Abs 2). Abs 3: Auf Ergänzungsförderungen zu Hauptzusicherungen vom 25. Juni 2013 bis 29. Februar 2024 gilt das
Recht zur Zeit der Hauptzusicherung. LGBl. Nr. 42/2024 Art. II Abs 2 (1. Jänner 2025) und LGBl. Nr. 44/2025 Art. II Abs 4
(1. Jänner 2026) lassen für bereits Zugesichertes ebenfalls das bisherige Recht gelten; nach LGBl. 44/2025 Art. II Abs 3 gilt
für anhängige, noch nicht genehmigte Ansuchen schon das neue Recht. Die Übergangsregeln des LGBl. Nr. 7/2024 betreffen nur die
Wohnbeihilfe. (Gelesen am 26. Dezember 2026 im Landesgesetzblatt.) Der Tag `zusicherung` ist deshalb der Tag der
Förderungszusicherung, ohne Zusicherung der Tag der Beurteilung, bei einer Ergänzungsförderung der Tag der Hauptzusicherung.
Was für früher Zugesichertes galt, sagt das Modul nicht (`none`).

## Rechtsprechung

Abgefragt (RIS, 26. Dezember 2026): Norm `Wohnbauförderungs- und WohnhaussanierungsG Wr 1989` §§ 33, 35, 36, 39, 59 bei Justiz und
VwGH; nur zu § 33 ein Treffer (VwGH Ro 2024/05/0009, zur Kurzzeitvermietung nach der Bauordnung, ohne Bezug zum Modell).

## Befunde

* **§ 39 deckt nur den ungedeckten Teil:** Kosten werden gefördert, soweit 80 vH der Einnahmen der nächsten fünf Jahre sie nicht
  decken; thermische Sanierung, Energiesysteme und Maßnahmen für Menschen mit Behinderung sind davon ausgenommen.
* **Jede zweite, dann jede vierte Wohnung:** Die Stadt Wien bekommt die 2., 6., 10. beantragte bestandfreie Wohnung, bei einer
  einzigen keine (`stadtWienWohnungen`).
* **Frist der Endabrechnung:** § 59 Abs 1 nennt als Folge der Versäumung die Ermittlung der Kosten durch einen Ziviltechniker auf
  Kosten des Förderungswerbers; ein Widerruf der Zusicherung nach § 56 Abs 4 ist nicht modelliert.

**Lesarten und Annahmen:** (1) Beträge in Cent, Flächen in Hundertstel Quadratmeter. (2) *Lesart:* Die 20 Jahre des § 36 sind am
20. Jahrestag erfüllt (ein bloßer Zeitablauf, ohne Verschiebung). (3) *Lesart:* Bei den Fristen mit Handlung (§ 44 Abs 2, § 59)
bleibt offen, ob sich das Ende nach § 903 ABGB oder § 33 AVG verschiebt. (4) *Lesart:* Die 15 Jahre
des § 34 Abs 1 Z 9 werden nach § 902 Abs 2 ABGB gerechnet; am Jahrestag läuft die Frist noch. (5) *Lesart:* Die in § 35 Z 1 und 2
Genannten dürfen auch bei Kleingartenwohnhäusern ansuchen (§ 33 Abs 1 zählt sie zu den Gebäuden); Z 5 gibt dem
Nutzungsberechtigten ein eigenes Recht daneben. (6) *Lesart:* Bei § 53 Abs 2 gilt eine Rechnung als jung
genug, wenn von ihr aus gerechnet sechs Monate den Antragstag erreichen; bei Monatsenden gehen Vor- und Rückwärtsrechnung
auseinander (`offen`).

## Nicht modelliert

* § 35a (seit 2026: Einkommensgrenze als Bedingung möglich), § 36 Schlusssatz (§ 5 Z 1 sinngemäß), § 37 Z 10 (Bedingung
  innerhalb von Wohnungen), § 41 Abs 1 bis 3 und 5, § 56 Abs 4, § 58 (Baubeginn), § 59 Abs 2 (nur befugte Unternehmer).
* § 33 Abs 1 und 2, § 34 Abs 1 Z 3 bis 8a, Abs 2 und 3, § 37 (Maßnahmenkatalog),
  § 40, § 42, § 43 (Kündigung sinngemäß § 13: `WWFSG.Darlehenskuendigung`), § 45, § 54 (Begünstigte: `WWFSG.Beguenstigte`), § 55, § 57.
* § 36 Z 1 lit b und c (Flächenwidmung, Wirtschaftlichkeit) und die Zustimmungen nach § 53 Abs 4.
* § 39 Abs 1 Satz 2 und 3 (bereits gebundene Einnahmen, Mindestansatz bei Wohnungseigentum: Der Zeitraum des Richtwerts ist nicht
  gesagt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33 bis 59 WWFSG (Wohnhaussanierung) | `deckung_monoton`, `stadt_wien_wohnungen`, `baubewilligung_zwanzig_jahre`

namespace AustrianLawLean.WWFSG.Sanierung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

def inkraft2015 : Datum := ⟨2015, 1, 1⟩
def inkraft2024 : Datum := ⟨2024, 3, 1⟩
def inkraft2025 : Datum := ⟨2025, 1, 1⟩

/-! ## Ausschlüsse (§ 33 Abs 3) -/

/-- Die Lage des Gebäudes, soweit § 33 Abs 3 sie nennt. -/
structure Ausschlusslage where
  /-- Mehr als die Hälfte gehört Bund, Land oder ausländischem Staat. -/
  oeffentlicheMehrheit : Bool
  /-- Die Förderung beantragt der Wohnungsinhaber. -/
  vomWohnungsinhaber : Bool
  /-- Z 2: im Eigentum oder in der Benützung eines fremden Staates, einer internationalen Organisation oder einer Person mit
      diplomatischen Vorrechten und zur Unterbringung diplomatischer Vertretungen oder zum Wohnen Exterritorialer verwendet. -/
  diplomatisch : Bool
  /-- Nach der Sanierung regelmäßig dem dringenden Wohnbedürfnis dienend. -/
  dringendesWohnbeduerfnis : Wertung
  /-- Es geht um einen eigenständigen fossilen Heizkessel. -/
  fossilerKessel : Bool
  deriving Repr

/-- § 33 Abs 3 Z 1 bis 4: Ist von der Förderung ausgeschlossen? `none` vor 2025 (Z 4 gibt es erst seither). -/
def ausgeschlossen (zusicherung : Datum) (l : Ausschlusslage) : Option Wertung :=
  if Datum.lt zusicherung inkraft2025 then none
  else some (Wertung.oder
    (Wertung.ofBool ((l.oeffentlicheMehrheit && !l.vomWohnungsinhaber) || l.diplomatisch || l.fossilerKessel))
    (Wertung.nicht l.dringendesWohnbeduerfnis))

/-- Gewöhnliches Gebäude ohne Ausschlussgrund. -/
def musterLage : Ausschlusslage := ⟨false, false, false, .ja, false⟩

example : ausgeschlossen ⟨2026, 1, 1⟩ musterLage = some .nein ∧
    ausgeschlossen ⟨2026, 1, 1⟩ { musterLage with oeffentlicheMehrheit := true } = some .ja ∧
    ausgeschlossen ⟨2026, 1, 1⟩ { musterLage with oeffentlicheMehrheit := true, vomWohnungsinhaber := true } = some .nein ∧
    ausgeschlossen ⟨2026, 1, 1⟩ { musterLage with diplomatisch := true } = some .ja ∧
    ausgeschlossen ⟨2026, 1, 1⟩ { musterLage with fossilerKessel := true } = some .ja ∧
    ausgeschlossen ⟨2026, 1, 1⟩ { musterLage with dringendesWohnbeduerfnis := .offen } = some .offen ∧
    ausgeschlossen ⟨2026, 1, 1⟩ { musterLage with dringendesWohnbeduerfnis := .nein } = some .ja ∧
    ausgeschlossen ⟨2024, 12, 31⟩ musterLage = none := by decide

/-! ## Wohnung und Wohnhaus (§ 34 Abs 1 Z 1, 2, 9) -/

/-- § 34 Abs 1 Z 2: Gehört die Nutzfläche (Hundertstel Quadratmeter) zu einer Wohnung im Sinn des II. Hauptstücks? 22 bis 150 m²;
    die Grenzen gelten nicht für thermisch-energetische Sanierung, Sicherheitsmaßnahmen (§ 37 Z 15) und Sonnenschutz.
    `none` bei Zusicherung vor März 2024. -/
def wohnungFlaeche (zusicherung : Datum) (flaeche : Nat) (ohneGrenze : Bool) : Option Bool :=
  if Datum.lt zusicherung inkraft2024 then none
  else some (ohneGrenze || (decide (2200 ≤ flaeche) && decide (flaeche ≤ 15000)))

example : wohnungFlaeche ⟨2026, 1, 1⟩ 2200 false = some true ∧ wohnungFlaeche ⟨2026, 1, 1⟩ 2199 false = some false ∧
    wohnungFlaeche ⟨2026, 1, 1⟩ 15000 false = some true ∧ wohnungFlaeche ⟨2026, 1, 1⟩ 15001 false = some false ∧
    wohnungFlaeche ⟨2026, 1, 1⟩ 30000 true = some true ∧ wohnungFlaeche ⟨2024, 2, 29⟩ 5000 false = none := by decide

/-- § 34 Abs 1 Z 1: Ist das Gebäude ein Wohnhaus? Nach der Sanierung mindestens die Hälfte der Gesamtnutzfläche zu Wohnzwecken und
    mindestens die Hälfte der Wohnungen nach Z 2. `none` bei Zusicherung vor März 2024 und bei unmöglichen Zahlen: keine Nutzfläche, keine
    Wohnung, mehr Wohnfläche als Gesamtfläche oder mehr Wohnungen nach Z 2 als Wohnungen. -/
def istWohnhaus (zusicherung : Datum) (wohnflaeche gesamtflaeche wohnungenNachZ2 wohnungen : Nat) : Option Bool :=
  if Datum.lt zusicherung inkraft2024 || gesamtflaeche == 0 || wohnungen == 0 || decide (gesamtflaeche < wohnflaeche) ||
      decide (wohnungen < wohnungenNachZ2) then none
  else some (decide (gesamtflaeche ≤ 2 * wohnflaeche) && decide (wohnungen ≤ 2 * wohnungenNachZ2))

example : istWohnhaus ⟨2026, 1, 1⟩ 50000 100000 5 10 = some true ∧ istWohnhaus ⟨2026, 1, 1⟩ 49999 100000 5 10 = some false ∧
    istWohnhaus ⟨2026, 1, 1⟩ 50000 100000 4 10 = some false ∧ istWohnhaus ⟨2024, 1, 1⟩ 1 1 1 1 = none ∧ istWohnhaus ⟨2026, 1, 1⟩ 0 0 0 0 = none := by decide
example : istWohnhaus ⟨2026, 1, 1⟩ 100001 100000 5 10 = none ∧ istWohnhaus ⟨2026, 1, 1⟩ 100000 100000 5 10 = some true ∧
    istWohnhaus ⟨2026, 1, 1⟩ 50000 100000 11 10 = none ∧ istWohnhaus ⟨2026, 1, 1⟩ 50000 100000 10 10 = some true ∧
    istWohnhaus ⟨2026, 1, 1⟩ 50000 100000 0 0 = none := by decide
example : istWohnhaus ⟨2024, 3, 1⟩ 1 1 1 1 = some true ∧ istWohnhaus ⟨2024, 2, 29⟩ 1 1 1 1 = none ∧ istWohnhaus ⟨2026, 1, 1⟩ 0 0 0 1 = none := by decide

/-- § 34 Abs 1 Z 9: Gilt die Wohnung am `tag` nach einem nichtrückzahlbaren Beitrag oder Baukostenzuschuss noch als gefördert (15
    Jahre ab `gewaehrt`; am Jahrestag laufen sie noch)? Die beiden Halbsätze gehen auseinander, wenn nur eines von Zeit und
    Rückzahlung zutrifft (`offen`). `zusicherung` ist der Tag, nach dem sich das anzuwendende Recht richtet; `none` vor März 2024. -/
def sanierungGefoerdert (zusicherung tag gewaehrt : Datum) (vollZurueck : Bool) : Option Wertung :=
  if Datum.lt zusicherung inkraft2024 then none
  else
    let abgelaufen := Datum.lt (Datum.plusJahre gewaehrt 15) tag
    some (if !abgelaufen && !vollZurueck then .ja else if abgelaufen && vollZurueck then .nein else .offen)

example : sanierungGefoerdert ⟨2024, 6, 2⟩ ⟨2039, 6, 2⟩ ⟨2024, 6, 2⟩ false = some .ja ∧
    sanierungGefoerdert ⟨2024, 6, 2⟩ ⟨2039, 6, 3⟩ ⟨2024, 6, 2⟩ false = some .offen ∧
    sanierungGefoerdert ⟨2024, 6, 2⟩ ⟨2039, 6, 3⟩ ⟨2024, 6, 2⟩ true = some .nein ∧
    sanierungGefoerdert ⟨2024, 6, 2⟩ ⟨2030, 6, 2⟩ ⟨2024, 6, 2⟩ true = some .offen ∧
    sanierungGefoerdert ⟨2020, 1, 1⟩ ⟨2030, 1, 1⟩ ⟨2020, 1, 1⟩ false = none := by decide

/-! ## Förderungswerber (§ 35) -/

/-- Ort der Sanierungsmaßnahme. -/
inductive Ort where
  /-- Z 1: an und in Gebäuden. -/
  | gebaeude
  /-- Z 2 bis 4: innerhalb einer Wohnung. -/
  | wohnung
  /-- Z 5: Kleingartenwohnhaus. -/
  | kleingarten
  deriving DecidableEq, Repr

/-- Wer ansucht. -/
inductive Antragsteller where
  /-- Liegenschaftseigentümer; `selbstBenuetzt`: Es geht um die von ihm selbst benützte Wohnung (Z 4). -/
  | liegenschaftseigentuemer (selbstBenuetzt : Bool)
  | bauberechtigter
  | eigentuemergemeinschaft (mehrheitsbeschlussGueltig : Bool)
  | verwalter
  /-- Z 3: Mieter oder Benützer einer Dienstwohnung. -/
  | mieter
  /-- Z 4: Wohnungseigentümer oder (Mit-)Eigentümer in der selbst benützten Wohnung. -/
  | wohnungseigentuemerSelbstbenuetzt
  | nutzungsberechtigterKleingarten (gibtAndereWohnungenAuf : Bool)
  | unternehmenEnergieWasser
  deriving Repr

/-- § 35: Kommt der Antragsteller für die Maßnahme in Frage? Innerhalb von Wohnungen dürfen die Personen der Z 2 nur bei
    Sockelsanierung, Energiesystem oder Schallschutzfenstern, der Eigentümer in der selbst benützten Wohnung nach Z 4 immer.
    Kleingartenwohnhäuser zählen für die Personen der Z 1 als Gebäude (Lesart 5). Z 6 (Unternehmen) ist ohne Ortsangabe.
    `none` vor 2025. -/
def werberZulaessig (zusicherung : Datum) (ort : Ort) (a : Antragsteller) (sockelOderEnergieOderSchallfenster : Bool) : Option Bool :=
  if Datum.lt zusicherung inkraft2025 then none
  else
    let z1z2 := ort == .gebaeude || ort == .kleingarten || (ort == .wohnung && sockelOderEnergieOderSchallfenster)
    some (match a with
    | .liegenschaftseigentuemer selbst => z1z2 || (ort == .wohnung && selbst)
    | .bauberechtigter | .verwalter => z1z2
    | .eigentuemergemeinschaft g => g && z1z2
    | .mieter | .wohnungseigentuemerSelbstbenuetzt => ort == .wohnung
    | .nutzungsberechtigterKleingarten g => g && ort == .kleingarten
    | .unternehmenEnergieWasser => true)

example : werberZulaessig ⟨2026, 1, 1⟩ .gebaeude (.liegenschaftseigentuemer false) false = some true ∧
    werberZulaessig ⟨2026, 1, 1⟩ .wohnung (.liegenschaftseigentuemer false) false = some false ∧
    werberZulaessig ⟨2026, 1, 1⟩ .wohnung (.liegenschaftseigentuemer true) false = some true ∧
    werberZulaessig ⟨2026, 1, 1⟩ .kleingarten (.liegenschaftseigentuemer false) false = some true ∧
    werberZulaessig ⟨2026, 1, 1⟩ .wohnung .bauberechtigter false = some false ∧
    werberZulaessig ⟨2026, 1, 1⟩ .wohnung .verwalter true = some true ∧
    werberZulaessig ⟨2026, 1, 1⟩ .gebaeude (.eigentuemergemeinschaft false) false = some false ∧
    werberZulaessig ⟨2026, 1, 1⟩ .gebaeude (.eigentuemergemeinschaft true) false = some true ∧
    werberZulaessig ⟨2026, 1, 1⟩ .wohnung .mieter false = some true ∧
    werberZulaessig ⟨2026, 1, 1⟩ .gebaeude .mieter true = some false ∧
    werberZulaessig ⟨2026, 1, 1⟩ .wohnung .wohnungseigentuemerSelbstbenuetzt false = some true ∧
    werberZulaessig ⟨2026, 1, 1⟩ .kleingarten (.nutzungsberechtigterKleingarten true) false = some true ∧
    werberZulaessig ⟨2026, 1, 1⟩ .kleingarten (.nutzungsberechtigterKleingarten false) false = some false ∧
    werberZulaessig ⟨2026, 1, 1⟩ .wohnung .unternehmenEnergieWasser false = some true ∧
    werberZulaessig ⟨2024, 12, 31⟩ .gebaeude (.liegenschaftseigentuemer false) false = none := by decide

/-! ## Alter des Gebäudes (§ 36 Z 1 lit a) und Umfang (§ 38) -/

/-- § 36 Z 1 lit a: Liegt die Baubewilligung am Antragstag mindestens 20 Jahre zurück, oder greift eine Ausnahme
    (Kleingartenwohnhaus, Energiesystem, Sonnenschutz, Maßnahmen für Menschen mit Behinderung)? `none` bei Zusicherung vor
    März 2024. -/
def altGenug (zusicherung bewilligt antrag : Datum) (ausnahme : Bool) : Option Bool :=
  if Datum.lt zusicherung inkraft2024 then none
  else some (ausnahme || Datum.le (Datum.plusJahre bewilligt 20) antrag)

theorem baubewilligung_zwanzig_jahre :
    altGenug ⟨2026, 9, 1⟩ ⟨2006, 5, 4⟩ ⟨2026, 5, 3⟩ false = some false ∧
    altGenug ⟨2026, 9, 1⟩ ⟨2006, 5, 4⟩ ⟨2026, 5, 4⟩ false = some true := by decide

example : altGenug ⟨2026, 9, 1⟩ ⟨2025, 1, 1⟩ ⟨2026, 5, 3⟩ true = some true ∧
    altGenug ⟨2024, 2, 29⟩ ⟨1990, 1, 1⟩ ⟨2024, 1, 2⟩ false = none := by decide

/-- § 38 Satz 2: Dürfen Maßnahmen an oder in Wohnhäusern mit geringem Verbesserungsanteil oder nur Erhaltung gefördert werden?
    ‚Nur im Zusammenhang‘ mit thermischer Sanierung oder Energiesystem ist eine notwendige Bedingung: ohne sie `nein`, mit ihr
    `offen` (kein Anspruch, die übrigen Voraussetzungen bleiben). Bei höherem Verbesserungsanteil sagt Satz 2 nichts (`none`);
    ebenso bei Zusicherung vor März 2024. -/
def geringeVerbesserungFoerderbar (zusicherung : Datum) (geringerAnteil thermischOderEnergie : Bool) : Option Wertung :=
  if Datum.lt zusicherung inkraft2024 || !geringerAnteil then none
  else some (if thermischOderEnergie then .offen else .nein)

example : geringeVerbesserungFoerderbar ⟨2026, 1, 1⟩ true false = some .nein ∧
    geringeVerbesserungFoerderbar ⟨2026, 1, 1⟩ true true = some .offen ∧
    geringeVerbesserungFoerderbar ⟨2026, 1, 1⟩ false false = none ∧
    geringeVerbesserungFoerderbar ⟨2024, 1, 1⟩ true true = none := by decide

/-! ## Deckung aus den Mietzinsen (§ 39) -/

/-- § 39 Abs 1 Satz 1, Abs 2: Förderbare Kosten in Cent: der Teil der Kosten (einschließlich der notwendigen
    Finanzierungskosten), den 80 vH der erwarteten Einnahmen der nächsten fünf Jahre nicht decken (80 vH abgerundet). Bei Maßnahmen nach § 37 Z 2 oder Z 11 (`ausgenommen`) gilt Abs 1 nicht. `none` bei Zusicherung vor März 2024. -/
def foerderbareKosten (zusicherung : Datum) (kosten einnahmenFuenfJahre : Nat) (ausgenommen : Bool) : Option Nat :=
  if Datum.lt zusicherung inkraft2024 then none
  else some (if ausgenommen then kosten else kosten - einnahmenFuenfJahre * 80 / 100)

/-- Mehr Einnahmen lassen nie mehr förderbare Kosten übrig. -/
theorem deckung_monoton (tag : Datum) (k e e' : Nat) (a : Bool) (n n' : Nat) (h : e ≤ e')
    (hn : foerderbareKosten tag k e a = some n) (hn' : foerderbareKosten tag k e' a = some n') : n' ≤ n := by
  unfold foerderbareKosten at hn hn'
  split at hn
  · simp at hn
  · rename_i ht
    simp [ht] at hn hn'
    subst hn
    subst hn'
    split <;> omega

example : foerderbareKosten ⟨2026, 1, 1⟩ 10000000 5000000 false = some 6000000 ∧
    foerderbareKosten ⟨2026, 1, 1⟩ 10000000 20000000 false = some 0 ∧
    foerderbareKosten ⟨2026, 1, 1⟩ 10000000 20000000 true = some 10000000 ∧
    foerderbareKosten ⟨2024, 1, 1⟩ 10000000 0 false = none := by decide
example : (5200000 : Nat) ≤ 6000000 :=
  deckung_monoton ⟨2026, 1, 1⟩ 10000000 5000000 6000000 false 6000000 5200000 (by omega) (by decide) (by decide)

/-! ## Zuschüsse, Bürgschaft, Rechnungen (§§ 44, 46, 53) -/

/-- § 44 Abs 2 Satz 1: Ein laufender nichtrückzahlbarer Zuschuss darf nur für mindestens zehn Jahre gewährt werden. `none` bei
    Zusicherung vor März 2024. -/
def laufzeitZulaessig (zusicherung : Datum) (jahre : Nat) : Option Bool :=
  if Datum.lt zusicherung inkraft2024 then none else some (decide (10 ≤ jahre))

example : laufzeitZulaessig ⟨2026, 1, 1⟩ 10 = some true ∧ laufzeitZulaessig ⟨2026, 1, 1⟩ 9 = some false ∧
    laufzeitZulaessig ⟨2024, 1, 1⟩ 10 = none := by decide

/-- § 44 Abs 2 Satz 3: Wurde die Verwendung der Eigenmittel binnen eines Jahres nach Baudurchführung nachgewiesen? `none` bei
    Zusicherung vor März 2024. -/
def eigenmittelNachweisRechtzeitig (zusicherung baudurchfuehrung nachweis : Datum) : Option Wertung :=
  if Datum.lt zusicherung inkraft2024 then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre baudurchfuehrung 1) nachweis)

/-- § 59 Abs 1: Wurde die Endabrechnung binnen zwölf Monaten nach Abschluss der Bauführung vorgelegt? `none` vor 2015. -/
def endabrechnungRechtzeitig (abschluss vorlage : Datum) : Option Wertung :=
  if Datum.lt vorlage inkraft2015 then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate abschluss 12) vorlage)

/-- § 59 Abs 1, Folge der Versäumung: Dürfen die Kosten durch einen Ziviltechniker auf Kosten des Förderungswerbers ermittelt
    werden (‚können‘)? Bei rechtzeitiger Vorlage nein; sonst Ermessen, also offen. -/
def ziviltechnikerErmittlung : Wertung → Wertung
  | .ja => .nein
  | _ => .offen

/-- Abschluss am 16. März 2025; letzter Tag 16. März 2026 (Montag). -/
example : endabrechnungRechtzeitig ⟨2025, 3, 16⟩ ⟨2026, 3, 16⟩ = some .ja ∧
    endabrechnungRechtzeitig ⟨2025, 3, 16⟩ ⟨2026, 3, 17⟩ = some .nein ∧
    eigenmittelNachweisRechtzeitig ⟨2024, 6, 1⟩ ⟨2025, 3, 15⟩ ⟨2026, 3, 16⟩ = some .offen ∧
    eigenmittelNachweisRechtzeitig ⟨2024, 6, 1⟩ ⟨2025, 3, 15⟩ ⟨2026, 3, 17⟩ = some .nein ∧
    eigenmittelNachweisRechtzeitig ⟨2023, 6, 1⟩ ⟨2025, 3, 15⟩ ⟨2026, 3, 17⟩ = none ∧
    endabrechnungRechtzeitig ⟨2013, 1, 1⟩ ⟨2014, 1, 2⟩ = none := by decide +kernel

example : ziviltechnikerErmittlung .ja = .nein ∧ ziviltechnikerErmittlung .nein = .offen ∧
    ziviltechnikerErmittlung .offen = .offen := by decide

/-- § 46 Abs 2: Deckt die Bürgschaft den Rückstand? Er darf, gerechnet vom Tag der Geltendmachung, nicht länger als drei Jahre
    zurückliegen (bis zum Jahrestag). *Lesart:* Die Grenze trifft nur Rückstände, nicht den Darlehensbetrag und die Kosten. *Lesart:* Die drei Jahre werden vorwärts
    vom Rückstandstag gerechnet; bei einem Rückstand vom 28. Februar vor einem Schaltjahr ergäbe Rückwärtsrechnen einen Tag mehr. `none` vor 2015. -/
def rueckstandGedeckt (rueckstand geltendmachung : Datum) : Option Bool :=
  if Datum.lt geltendmachung inkraft2015 then none
  else some (Datum.le geltendmachung (Datum.plusJahre rueckstand 3))

example : rueckstandGedeckt ⟨2023, 6, 1⟩ ⟨2026, 6, 1⟩ = some true ∧ rueckstandGedeckt ⟨2023, 6, 1⟩ ⟨2026, 6, 2⟩ = some false ∧
    rueckstandGedeckt ⟨2010, 1, 1⟩ ⟨2014, 1, 1⟩ = none := by decide

/-- § 53 Abs 2 Satz 2: Darf die Rechnung nach ihrem Datum beigelegt werden? Höchstens sechs Monate vor Antragstellung; für die
    Hauptmietzinsabrechnung gilt das nicht. Bei einem Monatsende gehen Vor- und Rückwärtsrechnung auseinander (`offen`). `none`
    bei Zusicherung vor März 2024. -/
def rechnungJungGenug (zusicherung rechnung antrag : Datum) (hauptmietzinsabrechnung : Bool) : Option Wertung :=
  if Datum.lt zusicherung inkraft2024 then none
  else some (
    if hauptmietzinsabrechnung || Datum.le antrag (Datum.plusMonate rechnung 6) then .ja
    else if (Datum.plusTage rechnung 1).tag = 1 ∧ Datum.lt antrag (Datum.plusMonate (Datum.plusTage rechnung 1) 6) then .offen
    else .nein)

theorem rechnung_sechs_monate :
    rechnungJungGenug ⟨2026, 9, 1⟩ ⟨2025, 9, 15⟩ ⟨2026, 3, 15⟩ false = some .ja ∧
    rechnungJungGenug ⟨2026, 9, 1⟩ ⟨2025, 9, 15⟩ ⟨2026, 3, 16⟩ false = some .nein ∧
    rechnungJungGenug ⟨2026, 9, 1⟩ ⟨2026, 2, 28⟩ ⟨2026, 8, 31⟩ false = some .offen ∧
    rechnungJungGenug ⟨2026, 9, 1⟩ ⟨2026, 2, 28⟩ ⟨2026, 9, 1⟩ false = some .nein ∧
    rechnungJungGenug ⟨2026, 9, 1⟩ ⟨2026, 2, 27⟩ ⟨2026, 8, 31⟩ false = some .nein ∧
    rechnungJungGenug ⟨2026, 9, 1⟩ ⟨2020, 1, 1⟩ ⟨2026, 8, 31⟩ true = some .ja := by decide +kernel

/-! ## Vergabe an die Stadt Wien (§ 56 Abs 3) und Veräußerungsverbot (§ 41) -/

/-- § 56 Abs 3: Wie viele der `n` zur Sanierung beantragten bestandfreien Wohnungen sind der Stadt Wien zur Vergabe zur Verfügung
    zu stellen? Die zweite und jede weitere vierte. -/
def stadtWienWohnungen (n : Nat) : Nat := if n < 2 then 0 else 1 + (n - 2) / 4

theorem stadt_wien_wohnungen (n : Nat) (h : 2 ≤ n) : stadtWienWohnungen (n + 4) = stadtWienWohnungen n + 1 := by
  unfold stadtWienWohnungen
  rw [ite_eq_right (by omega), ite_eq_right (by omega)]
  omega

example : stadtWienWohnungen 1 = 0 ∧ stadtWienWohnungen 2 = 1 ∧ stadtWienWohnungen 5 = 1 ∧ stadtWienWohnungen 6 = 2 ∧
    stadtWienWohnungen 10 = 3 := by decide
example : stadtWienWohnungen 6 = stadtWienWohnungen 2 + 1 := stadt_wien_wohnungen 2 (by omega)

/-- Art des Sanierungsvorhabens, soweit § 41 Abs 4 unterscheidet. -/
inductive Vorhaben where
  | sockel
  | total
  | block
  | andere
  deriving DecidableEq, Repr

/-- § 41 Abs 4: Ist ein Veräußerungsverbot einzuverleiben? Nur bei Förderung nach § 40 Abs 1 Z 1 bis 5 für Sockel-, Total- oder
    Blocksanierung. `none` vor 2015. -/
def veraeusserungsverbot (tag : Datum) (v : Vorhaben) (foerderungZ1bis5 : Bool) : Option Bool :=
  if Datum.lt tag inkraft2015 then none else some (foerderungZ1bis5 && v != .andere)

/-- § 41 Abs 4: Muss das Land der Veräußerung zustimmen? Ja, wenn Geld zurückgezahlt, noch nicht Ausbezahltes gekürzt oder
    eingestellt oder Beiträge geleistet werden. Sonst sagt der Absatz nichts (`offen`). -/
def zustimmungPflicht (zurueckgezahlt gekuerzt beitraegeGeleistet : Bool) : Wertung :=
  if zurueckgezahlt || gekuerzt || beitraegeGeleistet then .ja else .offen

example : veraeusserungsverbot ⟨2026, 1, 1⟩ .sockel true = some true ∧ veraeusserungsverbot ⟨2026, 1, 1⟩ .total true = some true ∧
    veraeusserungsverbot ⟨2026, 1, 1⟩ .block true = some true ∧ veraeusserungsverbot ⟨2026, 1, 1⟩ .andere true = some false ∧
    veraeusserungsverbot ⟨2026, 1, 1⟩ .sockel false = some false ∧ veraeusserungsverbot ⟨2014, 1, 1⟩ .sockel true = none := by
  decide

example : zustimmungPflicht true false false = .ja ∧ zustimmungPflicht false true false = .ja ∧
    zustimmungPflicht false false true = .ja ∧ zustimmungPflicht false false false = .offen := by decide

end AustrianLawLean.WWFSG.Sanierung

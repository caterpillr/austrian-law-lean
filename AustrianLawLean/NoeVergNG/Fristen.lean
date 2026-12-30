import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.LandesVergabe.Nachpruefung
import AustrianLawLean.LandesVergabe.Fristkern

/-!
# NÖ Vergabe-Nachprüfungsgesetz: Fristen, Entscheidungsfristen, Mutwillensstrafe

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Gesamtfassung in Kraft am 30. Dezember 2026 (abgefragt am 30. Dezember 2026, CC BY 4.0).
Gesetzesnummer 20000628. Dokumentnummern (`LNO…`): § 7 `LNO40042473`, § 12 `LNO40042495`, § 17 `LNO40042484`,
§ 19 `LNO40042486`, § 20 `LNO40042487`, § 21 `LNO40042488`. § 4 Abs 15 (AVG sinngemäß) `LNO40042498`.
Die Fristen des § 12 Abs 1 (zehn bzw. 15 Tage) und der Ausschreibung (§ 12 Abs 4) sind dieselben wie im gemeinsamen
Rahmen der Länder (`LandesVergabe.Nachpruefung`); die Tageszahlen des Abs 1 werden von dort verwendet.

## Modelliert

* § 12 Abs 1: Antrag auf Nachprüfung, zehn Tage bei elektronischer Übermittlung oder Bekanntmachung, 15 Tage bei der Post
  (`antragsEnde`, mit dem Beginn der Übermittlung als Eingabe).
* § 12 Abs 5: Feststellungsantrag, sechs Monate ab der Kenntnis vom Zuschlag oder Widerruf (`feststellungsEnde`).
* § 17 Abs 7: bis wann der Antrag eingebracht sein muss, damit die Abs 2 bis 6 (Nichtigerklärung des Vertrages,
  Aufhebung) gelten (`abs7Ende`, `abs7Rechtzeitig`). Die Geldbuße des Abs 9 Satz 2 knüpft an dieselben Antragsfristen,
  ist aber nicht gerechnet.
* § 19 Abs 2 bis 4 und § 21 Abs 10: Entscheidungsfristen und die Frist für den Gebührenersatz (`entscheidungGewahrt`,
  `gebuehrenersatzGewahrt`). Das Gesetz knüpft an diese Fristen keine ausdrückliche Rechtsfolge; ein Ergebnis ‚nein‘ heißt
  deshalb nur ‚nicht eingehalten‘.
* § 20: Mutwillensstrafe, höchstens ein Prozent des geschätzten Auftragswertes und höchstens 20.000 Euro
  (`mutwillenstrafeImRahmen`, in Cent, ohne Rundung).

## Geltungsbeginn

Die Fassung gilt, wie das RIS sie ausweist: §§ 7, 12, 17, 19, 20, 21 seit 9. Juli 2019 (LGBl. Nr. 54/2019). Der Wortlaut
der hier genutzten Absätze (§ 12 Abs 1, 4 und 5) stand schon in der früheren Fassung (9. Juli 2019
bis 30. April 2022) und ist dort wörtlich gleich; geändert hat sich § 12 Abs 2 (entfallen). Für Vorgänge vor dem 9. Juli
2019 liefern die Antragsfristen `none` und die Entscheidungsfristen `offen`, weil dort nicht geprüft ist, welche Fassung galt
(`mutwillenstrafeImRahmen` hat keine Datumsprüfung). Die Übergangsbestimmung § 23 Abs 1 und 2 lässt bereits eingeleitete Verfahren beim alten Recht;
die Fristfunktionen nehmen deshalb den Tag, an dem der jeweilige Vorgang begann (Beginn der Frist, Einlangen, Zuschlag),
nicht den Tag der Einleitung.

## Lesarten

* **Entscheidung = Absendung** (§ 19 Abs 3, 4, § 21 Abs 10): Nur § 19 Abs 2 nennt die Absendung als Maßstab. Für die achtwöchige
  Frist und die Frist des Gebührenersatzes wird das Gleiche gelesen (Lesart, sonst bliebe nur „zu entscheiden“ ohne Tag).
* **Zählweise der Monate** (§ 32 Abs 2 AVG über § 4 Abs 15): Die Frist endet am gleichen Tag des letzten Monats wie das
  Ereignis, fehlt dieser Tag, am letzten Tag des Monats (`Datum.plusMonate`). Der Tag des Ereignisses zählt nicht mit.
* **Verschiebung am freien Tag:** Antragsfristen rücken nach § 33 Abs 2 AVG (über § 4 Abs 15) auf den nächsten Werktag,
  wie im gemeinsamen Rahmen (`Fristende.endeAvgOderArt5`). Wo AVG und Art 5 EuFrÜb nicht auf denselben Tag führen, etwa am
  Karfreitag oder 24. Dezember, gibt das Modell `offen` zwischen den Enden. Ob sich auch die Entscheidungsfristen der §§ 19
  und 21 verschieben, lässt das Modell offen: zwischen dem rechnerischen und dem verschobenen Ende steht `offen`.
* **Ausdruck „ab dem auf die Zuschlagserteilung folgenden Tag“** (§ 17 Abs 7 Satz 1): Das Ereignis ist der Zuschlag,
  die Frist beginnt am folgenden Tag. Ob sie nach sechs Monaten ab dem Zuschlag oder erst einen Tag später endet (der
  folgende Tag als fristauslösendes Ereignis), lässt der Wortlaut offen. Das Modell führt beide Enden
  (`LandesVergabe.Fristkern.nachZuschlag`): Zuschlag 2. 3. 2026, am 3. 9. `offen`, ab dem 4. 9. verspätet.
* **Abweichung in § 17 Abs 7 Satz 2** („Abweichend vom ersten Satz“): Für einen im Vergabeverfahren verbliebenen Bieter
  (Antrag nach § 7 Abs 1 Z 1, 4 oder 5) und für einen Antragsteller, der kein verbliebener Bieter ist und Z 1 beantragt,
  tritt die Frist von 30 Tagen an die Stelle der Sechs-Monats-Frist. Das ist die Lesart, dass die Abweichung für
  diese Antragsarten die Sechs-Monats-Frist ersetzt, nicht neben ihr gilt. Offen bleibt, ob ein Antragsteller, der kein
  verbliebener Bieter ist und Z 4 oder 5 beantragt, nach Satz 2 gar nicht unter Abs 2 bis 6 fällt: Innerhalb der sechs
  Monate gibt `abs7Rechtzeitig` für ihn `offen`, danach `nein` (beide Lesarten). Der Schlussteil „eingebracht wurde“ gilt für
  beide Nummern.
* **Beginn der 30 Tage:** Bei verbliebenen Bietern der Tag der Übermittlung bzw. Bereitstellung der Mitteilung nach
  § 144 Abs 2 BVergG 2018 (Eingabe `mitteilung`); sonst der Tag der erstmaligen Verfügbarkeit der Bekanntgabe
  (Eingabe `bekanntgabe`). Der Tag selbst zählt nicht mit.

## Rechtsprechung

Seiten der Rechtsdatenbank, gelesen am 30. 12. 2026. Nach der Norm gesucht wurde nur zu § 12 (Lvwg, Vwgh, ohne Treffer),
sonst nach Worten (Lvwg, Vwgh, Vfgh, Justiz); die längeren Trefferlisten sind nicht durchgesehen.
* LVwG Niederösterreich, 2. 12. 2026, LVwG-VG-22/002-2026: zitiert § 12 Abs 1 und § 19 Abs 3 im Wortlaut des Gesetzes; der
  Wortlaut stimmt mit dem Gesamttext überein.
* LVwG Niederösterreich, 3. 2. 2025, LVwG-VG-21/001-2024: zitiert § 7 Abs 5 (Weiterführung als Feststellungsverfahren,
  sechs Wochen), nicht modelliert.
* LVwG Niederösterreich, 10. 11. 2026, LVwG-VG-11/001-2026, Rechtssatz: betrifft den Kostenersatz nach § 21; die Funktionen
  dieses Moduls berühren das nicht.
* LVwG Niederösterreich, 2. 9. 2026, LVwG-VG-7/002-2026: wendet unter anderem § 12 Abs 1 und § 19 Abs 3 an; zu den hier
  offenen Fragen sagt die Entscheidung nach einer Wortsuche im Volltext nichts.
* Zu § 17 Abs 7: Suche beim Lvwg am 30. Dezember 2026 nach Worten; in den 41 Treffern zu ‚Nichtigerklärung Vertrag 30 Tagen
  Niederösterreich Vergabe‘ nennt keine Entscheidung zum NÖ Gesetz den § 17 Abs 7. Zu § 19 Abs 2 und 4 keine Auslegung gefunden
  (nur die ersten Treffer gesichtet). Zu § 20 nur nach Worten beim LVwG (ohne Treffer). Die Lesarten oben sind solche des Modells.
* Zur Verschiebung eines Fristendes nach § 33 Abs 2 AVG bei Nachprüfungsanträgen: VwGH 10. 12. 2009, 2008/04/0140
  (ECLI:AT:VWGH:2009:2008040140.X01), zum steirischen Vergaberechtsschutz: der nächste Werktag, nicht der vorhergehende.

## Befunde

* Für einen verbliebenen Bieter endet die Frist des § 17 Abs 7 Satz 2 Z 1 nach 30 Tagen, für einen Antragsteller nach Satz 1
  erst nach sechs Monaten. Ein Antrag am 40. Tag wahrt die Frist des Satzes 1, nicht die des Satzes 2 (Beispiel unten).
* Die Entscheidungsfristen des § 19 nennen keine ausdrückliche Rechtsfolge. Das Modell sagt nur, ob die Erledigung rechtzeitig
  abgesendet wurde, und behauptet nichts über eine Folge.

## Nicht modelliert

* § 8 Abs 2 (Einwendungen binnen zehn Tagen ab der Verständigung, sonst geht die Parteistellung verloren) und § 15 Abs 4
  (Antrag auf mündliche Verhandlung).
* § 4 Abs 2 (Nachprüfung nur bis zur Zuschlagserteilung bzw. bis zum Widerruf): `antragsEnde` prüft diese Grenze nicht.
* § 11 Abs 2 (Feststellungsantrag unzulässig, etwa wenn der Verstoß in einer Nachprüfung hätte geltend gemacht werden
  können) und § 7 Abs 5 (Weiterführung eines anhängigen Nachprüfungsverfahrens, eigene Frist von sechs Wochen):
  `feststellungsEnde` sagt nur, wann die Frist des § 12 Abs 5 endet.
* § 17 Abs 7 Satz 2 ohne Mitteilung oder Bekanntgabe: Die Funktionen verlangen das Datum.
* § 12 Abs 2 (durch LGBl. Nr. 54/2019 entfallen), § 12 Abs 3 (Direktvergabe, zehn Tage ab Kenntnis): als Beginn der
  Antragsfrist eingebbar, nicht als eigene Funktion. § 12 Abs 6 (Einbringung bei der in der Ausschreibung angegebenen
  Vergabekontrollbehörde wahrt die Frist des Abs 4). § 5 (Verfahrenshilfe für den
  Feststellungsantrag, § 12 Abs 5 sinngemäß).
* § 12 Abs 4 (Ausschreibung, Verlängerung über 17 bzw. 22 Tage): gemeinsamer Baustein `LandesVergabe.Nachpruefung.ausschreibungsEnde`.
* § 6 Abs 2 (Verkürzung der Stillhaltezeit) und § 6 Abs 3 (keine aufschiebende Wirkung).
* § 20 gilt nur im Nachprüfungs- und im Verfahren über einstweilige Verfügungen (nicht im Feststellungsverfahren); die
  Funktion `mutwillenstrafeImRahmen` prüft nur die Höhe.
* § 7 Abs 2 bis 5, § 17 Abs 8 (freiwillige Bekanntmachung, zehn Tage bis zum Zuschlag als Ausnahme von Abs 2 bis 7),
  § 17 Abs 2 bis 6 selbst (Voraussetzungen der Nichtigerklärung, Ausnahmen) und Abs 9 (Geldbuße, Bemessung nach § 17 Abs 10).
* § 14 und § 21 Abs 3 bis 9 (Gebühren für einstweilige Verfügungen, Gebührenersatz im Einzelnen): Die Höhe der
  Pauschalgebühr legt die Landesregierung per Verordnung fest (§ 21 Abs 2); sie ist Eingabe, nicht gerechnet.
* § 16 und § 18 (Nichtigerklärung und Unwirksamerklärung des Widerrufs) und § 19 Abs 1 (Verfahrenshilfe, sofort).
* Covid-Fristen (COVID-19 Begleitgesetz Vergabe, März und April 2020): Das Ende einer gehemmten Frist wird nicht
  gerechnet. `antragsEnde` liefert `none`, wenn die Frist bis 5. April 2020 begonnen hat und in die Zeit ab 22. März fällt
  (`covidBetroffenAntrag`); `feststellungsEnde` und `abs7Ende` liefern `none` bei einem Beginn bis 30. April 2020
  (`covidBetroffen`); die Entscheidungsfristen geben dann nur `ja` (schon bis zum rechnerischen Ende entschieden) oder `offen`.

-/

-- Modultabelle: § 12 Abs 1 und 5, § 17 Abs 7, § 19 Abs 2 bis 4, § 20, § 21 Abs 10 NÖ Vergabe-Nachprüfungsgesetz: Antragsfristen, Abweichung der 30 Tage, Entscheidungsfristen, Mutwillensstrafe, Frist des Gebührenersatzes | `noe_abs7_bieter_kuerzer`, `noe_mutwillen_deckel`, `noe_feststellung_sechs_monate`

namespace AustrianLawLean.NoeVergNG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung (Zustellweg fristende antragsfristTage covidBetroffen covidBetroffenAntrag)

/-- Die Fassungen, die das Modell kennt (Geltungsbeginn im Kopf). Vor dem Tag liefern die Funktionen `none`. -/
def inkraft2019 (stichtag : Datum) : Bool := Datum.le ⟨2019, 7, 9⟩ stichtag

/-- Die Tageszahl (`Datum.toTag`) ist nur für Daten ab dem Jahr 2000 zählbar; jede Frist hier beginnt später (`inkraft2019`). -/
def zaehlbar (d : Datum) : Bool := Datum.le ⟨2000, 1, 1⟩ d

/-- § 12 Abs 1: Frist für den Antrag auf Nachprüfung, ab dem Tag der Übermittlung bzw. Bereitstellung (`beginn`). Zehn Tage
bei elektronischem Weg oder Bekanntmachung, 15 Tage auf dem Postweg (`Zustellweg`). `none`: nicht geprüft (vor dem 9. 7. 2019
oder in der COVID-Zeit). -/
def antragsEnde (beginn : Datum) (w : Zustellweg) : Option Fristende.Ende :=
  if !inkraft2019 beginn || covidBetroffenAntrag beginn (antragsfristTage w) then none
  else some (fristende beginn (antragsfristTage w))

/-- § 12 Abs 5 (Tageszählung: alle Daten liegen nach `inkraft2019`, also nach 2000; die Differenz der Tageszahlen ist dann richtig): Feststellungsantrag, sechs Monate ab dem Tag, an dem der Antragsteller vom Zuschlag bzw. Widerruf Kenntnis
erlangt hat oder erlangen hätte können (`kenntnis`). Der Tag im sechsten Monat wird wie im AVG gerechnet (`Datum.plusMonate`). -/
def feststellungsEnde (kenntnis : Datum) : Option Fristende.Ende :=
  let e := kenntnis.plusMonate 6
  if !zaehlbar kenntnis || !inkraft2019 kenntnis || covidBetroffen kenntnis (e.toTag - kenntnis.toTag) then none
  else some (Fristende.endeAvgOderArt5 e)

/-- Die Antragsarten des § 17 Abs 7. `bieterVerblieben`: Bieter im Vergabeverfahren, Antrag nach § 7 Abs 1 Z 1, 4 oder 5
(Satz 2 Z 1). `nichtBieterZ1`: kein verbliebener Bieter, Antrag nach § 7 Abs 1 Z 1 (Satz 2 Z 2). `sonst`: alle übrigen
Anträge nach § 7 Abs 1 Z 1, 4 oder 5, für die Satz 1 gilt (Sechs-Monats-Frist). -/
inductive Antragsart where
  | bieterVerblieben
  | nichtBieterZ1
  | sonst
  deriving DecidableEq, Repr

/-- § 17 Abs 7: Ende der Frist, bis zu der der Antrag eingebracht sein muss, damit die Abs 2 bis 6 gelten. Die Sechs-Monats-
Frist zählt ab dem Zuschlag (Satz 1); für die beiden anderen Antragsarten gelten 30 Tage ab Mitteilung bzw. Bekanntgabe
(Satz 2, Lesart „abweichend“, siehe Kopf). `none`: nicht geprüft (vor 2019 oder COVID-Zeit). -/
def abs7Ende (a : Antragsart) (zuschlag mitteilung bekanntgabe : Datum) : Option Fristende.Ende :=
  let dreissig (b : Datum) : Option Fristende.Ende :=
    if !inkraft2019 b || covidBetroffen b 30 then none
    else some (Fristende.endeAvgOderArt5 (b.plusTage 30))
  match a with
  | .bieterVerblieben => dreissig mitteilung
  | .nichtBieterZ1 => dreissig bekanntgabe
  | .sonst =>
    if !zaehlbar zuschlag || !inkraft2019 zuschlag then none
    else AustrianLawLean.LandesVergabe.Fristkern.nachZuschlag zuschlag

/-- Ob der Antrag die Frist des § 17 Abs 7 wahrt (`antragstag`; alle Daten liegen nach `inkraft2019`, nach 2000). `ja` heißt nur,
dass die Frist nicht entgegensteht; ob Abs 2 bis 6 im Übrigen gelten, ist nicht geprüft. `nein` nach dem Ende ist die notwendige
Bedingung „nur, wenn“ nicht erfüllt. Für `sonst` innerhalb der sechs Monate `offen` (Lesart im Kopf). `offen` auch, wo kein Ende feststeht (vor 2019, COVID-Zeit) oder wo der Fristablauf auf einen
freien Tag fällt, dessen Verschiebung das Modell nicht entscheidet. -/
def abs7Rechtzeitig (a : Antragsart) (zuschlag mitteilung bekanntgabe antragstag : Datum) : Wertung.Wertung :=
  if !zaehlbar antragstag then .offen else
  match abs7Ende a zuschlag mitteilung bekanntgabe with
  | none => .offen
  | some e =>
    match a, e.rechtzeitig antragstag.toTag with
    | .sonst, .ja => .offen
    | _, w => w

/-- Die Entscheidungsfristen des § 19: zehn Tage für die einstweilige Verfügung (Abs 2), fünfzehn Tage, wenn der Antrag zur
Verbesserung zurückgestellt werden musste (Abs 2 Satz 2; Lesart: gerechnet ab dem Einlangen des Antrags), acht Wochen für
Nichtigerklärung und Feststellung (Abs 3, 4). -/
inductive EntscheidungsFrist where
  | zehnTage
  | fuenfzehnTage
  | achtWochen
  deriving DecidableEq, Repr

def EntscheidungsFrist.tage : EntscheidungsFrist → Nat
  | .zehnTage => 10
  | .fuenfzehnTage => 15
  | .achtWochen => 56

/-- § 19 (Lesart: die Entscheidung gilt mit der Absendung; Abs 2 nennt sie so, Abs 3 und 4 nur „zu entscheiden“): „Die Frist ist gewahrt, wenn die Erledigung an alle Parteien nachweislich vor ihrem Ablauf abgesendet wurde“ (Abs 2).
Das Ergebnis ist nur die Auskunft, ob die Erledigung rechtzeitig abgesendet wurde; die Folge einer Verspätung regelt das
Gesetz nicht. -/
def entscheidungGewahrt (f : EntscheidungsFrist) (einlangen absendung : Datum) : Wertung.Wertung :=
  if !inkraft2019 einlangen then .offen
  else
    let w := Fristende.rechtzeitigMitOderOhneVerschiebung (einlangen.plusTage f.tage) absendung
    if covidBetroffen einlangen f.tage && w != .ja then .offen else w

/-- § 21 Abs 10: Über den Gebührenersatz ist „spätestens binnen drei Wochen ab jenem Zeitpunkt“ zu entscheiden, „ab dem feststeht,
dass ein Anspruch auf Gebührenersatz besteht“ (`feststehtAm`). Gleiche Auskunft wie `entscheidungGewahrt`. -/
def gebuehrenersatzGewahrt (feststehtAm entscheidung : Datum) : Wertung.Wertung :=
  if !inkraft2019 feststehtAm then .offen
  else
    let w := Fristende.rechtzeitigMitOderOhneVerschiebung (feststehtAm.plusTage 21) entscheidung
    if covidBetroffen feststehtAm 21 && w != .ja then .offen else w

/-- § 20 (nur im Nachprüfungs- und im Verfahren über einstweilige Verfügungen, nicht im Feststellungsverfahren): Die Mutwillensstrafe ist höchstens ein Prozent des geschätzten Auftragswertes und höchstens 20.000 Euro. Beträge in Cent,
ohne Rundung: `strafeCent * 100 ≤ auftragswertCent` heißt genau ‚höchstens ein Prozent‘. -/
def mutwillenstrafeImRahmen (auftragswertCent strafeCent : Nat) : Bool :=
  decide (strafeCent * 100 ≤ auftragswertCent) && decide (strafeCent ≤ 2000000)

/-- Beispiele für § 19 Abs 2: zehn Tage nach dem Einlangen am 2. Juni 2026 endet am 12. Juni 2026. -/
example : entscheidungGewahrt .zehnTage ⟨2026, 6, 2⟩ ⟨2026, 6, 12⟩ = .ja ∧ entscheidungGewahrt .zehnTage ⟨2026, 6, 2⟩ ⟨2026, 6, 13⟩ = .nein := by
  decide

/-- Beispiele für § 12 Abs 1: zehn Tage auf elektronischem Weg, 15 Tage auf der Post. Eine Frist, die am 25. März 2020 beginnt,
fällt in die Covid-Zeit (`none`); eine ab dem 6. April 2020 beginnende nicht. -/
example : antragsEnde ⟨2020, 3, 25⟩ .elektronischOderBekanntmachung = none ∧
    antragsEnde ⟨2020, 4, 6⟩ .elektronischOderBekanntmachung = some (.am (Datum.toTag ⟨2020, 4, 16⟩)) ∧
    antragsEnde ⟨2026, 6, 2⟩ .postOderAnders = some (.am (Datum.toTag ⟨2026, 6, 17⟩)) := by
  decide

/-- Beispiele für § 19 Abs 3 und § 21 Abs 10: acht Wochen (56 Tage) nach dem Einlangen am 2. März 2026 endet am 27. April 2026,
drei Wochen (21 Tage) nach dem Feststehen am 2. Juni 2026 am 23. Juni 2026; die Frist ist gewahrt, wenn am letzten Tag abgesendet. -/
example : entscheidungGewahrt .achtWochen ⟨2026, 3, 2⟩ ⟨2026, 4, 27⟩ = .ja ∧ entscheidungGewahrt .achtWochen ⟨2026, 3, 2⟩ ⟨2026, 4, 28⟩ = .nein ∧
    gebuehrenersatzGewahrt ⟨2026, 6, 2⟩ ⟨2026, 6, 23⟩ = .ja ∧ gebuehrenersatzGewahrt ⟨2026, 6, 2⟩ ⟨2026, 6, 24⟩ = .nein := by
  decide

/-- § 20 (Höchstgrenze, Entfaltung der Definition): Die Strafe ist nie höher als 20.000 Euro, auch bei einem sehr großen Auftragswert. -/
theorem noe_mutwillen_deckel (a s : Nat) (h : mutwillenstrafeImRahmen a s = true) : s ≤ 2000000 := by
  simp only [mutwillenstrafeImRahmen, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Beispiel zum Deckel: bei 300 Millionen Cent Auftragswert (3 Millionen Euro) wären ein Prozent 30.000 Euro, der Deckel
von 20.000 Euro gilt. Eine Strafe von 25.000 Euro ist deshalb unzulässig, 20.000 Euro zulässig. -/
example : mutwillenstrafeImRahmen 300000000 2500000 = false ∧ mutwillenstrafeImRahmen 300000000 2000000 = true := by
  decide

/-- § 17 Abs 7 Satz 2 Z 1, am Beispiel: Zuschlag und Mitteilung am 2. März 2026, Antrag am 40. Tag. Für den verbliebenen
Bieter ist er verspätet; die Sechs-Monats-Frist des Satzes 1 wäre noch offen, für `sonst` bleibt die Antwort `offen`. -/
theorem noe_abs7_bieter_kuerzer :
    abs7Rechtzeitig .bieterVerblieben ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 11⟩ = .nein ∧
    (abs7Ende .sonst ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩).map (fun e => e.rechtzeitig (Datum.toTag ⟨2026, 4, 11⟩)) = some .ja ∧
    abs7Rechtzeitig .sonst ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 11⟩ = .offen ∧
    abs7Rechtzeitig .sonst ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = .offen ∧
    abs7Rechtzeitig .sonst ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 9, 4⟩ = .nein := by
  decide

/-- COVID: Eine Feststellungsfrist, die am 10. April 2020 beginnt, wird nicht gerechnet, eine Entscheidungsfrist aus dem März
2020 ergibt nach dem rechnerischen Ende `offen`. -/
example : feststellungsEnde ⟨2020, 4, 10⟩ = none ∧
    entscheidungGewahrt .achtWochen ⟨2020, 3, 2⟩ ⟨2020, 5, 20⟩ = .offen ∧
    entscheidungGewahrt .achtWochen ⟨2020, 3, 2⟩ ⟨2020, 4, 20⟩ = .ja ∧
    gebuehrenersatzGewahrt ⟨2020, 3, 16⟩ ⟨2020, 5, 20⟩ = .offen := by
  decide

/-- COVID: Auch die Fristen des § 17 Abs 7 werden bei einem Beginn am 10. April 2020 nicht gerechnet. -/
example : abs7Ende .sonst ⟨2020, 4, 10⟩ ⟨2020, 4, 10⟩ ⟨2020, 4, 10⟩ = none ∧
    abs7Ende .bieterVerblieben ⟨2020, 4, 10⟩ ⟨2020, 4, 10⟩ ⟨2020, 4, 10⟩ = none := by
  decide

/-- Feststellungsantrag nach § 12 Abs 5 am Monatsende: Die Kenntnis am 31. August 2026 führt auf den 28. Februar 2027, einen
Sonntag. Die Frist rückt nach § 33 Abs 2 AVG (über § 4 Abs 15) auf den nächsten Werktag, den 1. März 2027: Ein Antrag am
1. März 2027 ist rechtzeitig, einer am 2. März 2027 nicht. -/
theorem noe_feststellung_sechs_monate :
    (feststellungsEnde ⟨2026, 8, 31⟩).map (fun e => e.rechtzeitig (Datum.toTag ⟨2027, 3, 1⟩)) = some .ja ∧
    (feststellungsEnde ⟨2026, 8, 31⟩).map (fun e => e.rechtzeitig (Datum.toTag ⟨2027, 3, 2⟩)) = some .nein := by
  decide

end AustrianLawLean.NoeVergNG.Fristen

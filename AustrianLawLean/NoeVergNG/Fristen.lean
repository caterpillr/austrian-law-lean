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
§ 8 `LNO40042474`, § 11 `LNO40042477`. Die Pauschalgebühren rechnet `NoeVergNG.Gebuehren`.
Die Fristen des § 12 Abs 1 (zehn bzw. 15 Tage) und der Ausschreibung (§ 12 Abs 4) sind dieselben wie im gemeinsamen
Rahmen der Länder (`LandesVergabe.Nachpruefung`); die Tageszahlen des Abs 1 werden von dort verwendet.

## Modelliert

* § 12 Abs 1: Antrag auf Nachprüfung, zehn Tage bei elektronischer Übermittlung oder Bekanntmachung, 15 Tage bei der Post
  (`antragsEnde`, mit dem Beginn der Übermittlung als Eingabe).
* § 12 Abs 5: Feststellungsantrag, sechs Monate ab der Kenntnis vom Zuschlag oder Widerruf (`feststellungsEnde`).
* § 7 Abs 5: Antrag auf Weiterführung eines anhängigen Nachprüfungsverfahrens als Feststellungsverfahren, sechs Wochen ab
  Kenntnis, längstens sechs Monate ab Zuschlag oder Widerruf; Zeiten vor VfGH oder VwGH zählen nicht mit
  (`weiterfuehrungsEnde`).
* § 8 Abs 2: Einwendungen der betroffenen Unternehmer binnen zehn Tagen ab Veröffentlichung oder Verständigung, spätestens
  in einer früheren mündlichen Verhandlung (`einwendungsEnde`).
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

* **§ 7 Abs 5, Höchstfrist:** Die sechs Monate ab Zuschlag oder Widerruf begrenzen die sechs Wochen. Endet diese Höchstfrist
  an einem freien Tag, bleibt offen, ob sie auf den nächsten Werktag rückt (zwischen beiden Tagen `offen`).
* **§ 7 Abs 5, Zeiten vor den Höchstgerichten:** Die Tage eines Verfahrens vor VfGH oder VwGH, die in die Frist fallen
  (Eingabe), verlängern beide Enden um diese Zahl.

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

* § 15 Abs 4 (Antrag auf mündliche Verhandlung).
* § 4 Abs 2 (Nachprüfung nur bis zur Zuschlagserteilung bzw. bis zum Widerruf): `antragsEnde` prüft diese Grenze nicht.
* § 11 Abs 2 (Feststellungsantrag unzulässig, etwa wenn der Verstoß in einer Nachprüfung hätte geltend gemacht werden
  können): `feststellungsEnde` sagt nur, wann die Frist des § 12 Abs 5 endet.
* § 17 Abs 7 Satz 2 ohne Mitteilung oder Bekanntgabe: Die Funktionen verlangen das Datum.
* § 12 Abs 2 (durch LGBl. Nr. 54/2019 entfallen), § 12 Abs 3 (Direktvergabe, zehn Tage ab Kenntnis): als Beginn der
  Antragsfrist eingebbar, nicht als eigene Funktion. § 12 Abs 6 (Einbringung bei der in der Ausschreibung angegebenen
  Vergabekontrollbehörde wahrt die Frist des Abs 4). § 5 (Verfahrenshilfe für den
  Feststellungsantrag, § 12 Abs 5 sinngemäß).
* § 12 Abs 4 (Ausschreibung, Verlängerung über 17 bzw. 22 Tage): gemeinsamer Baustein `LandesVergabe.Nachpruefung.ausschreibungsEnde`.
* § 6 Abs 2 (Verkürzung der Stillhaltezeit) und § 6 Abs 3 (keine aufschiebende Wirkung).
* § 20 gilt nur im Nachprüfungs- und im Verfahren über einstweilige Verfügungen (nicht im Feststellungsverfahren); die
  Funktion `mutwillenstrafeImRahmen` prüft nur die Höhe.
* § 7 Abs 2 bis 4, § 17 Abs 8 (freiwillige Bekanntmachung, zehn Tage bis zum Zuschlag als Ausnahme von Abs 2 bis 7),
  § 17 Abs 2 bis 6 selbst (Voraussetzungen der Nichtigerklärung, Ausnahmen) und Abs 9 (Geldbuße, Bemessung nach § 17 Abs 10).
* § 14 (einstweilige Verfügungen) und § 21 Abs 8 und 9 (Gebührenersatz im Einzelnen). Die Höhe der Pauschalgebühren
  nach § 21 Abs 1 bis 7 steht in `NoeVergNG.Gebuehren`.
* § 16 und § 18 (Nichtigerklärung und Unwirksamerklärung des Widerrufs) und § 19 Abs 1 (Verfahrenshilfe, sofort).
* Covid-Fristen (COVID-19 Begleitgesetz Vergabe, März und April 2020): Das Ende einer gehemmten Frist wird nicht
  gerechnet. `antragsEnde` liefert `none`, wenn die Frist bis 5. April 2020 begonnen hat und in die Zeit ab 22. März fällt
  (`covidBetroffenAntrag`); `feststellungsEnde` und `abs7Ende` liefern `none` bei einem Beginn bis 30. April 2020
  (`covidBetroffen`); die Entscheidungsfristen geben dann nur `ja` (schon bis zum rechnerischen Ende entschieden) oder `offen`.

## Stellen

@nicht-modelliert 20000628/p7/abs1: Antragsrecht und die fünf Feststellungsgegenstände; die Fristen dazu stehen in § 12 Abs 5 und § 17 Abs 7.
@nicht-modelliert 20000628/p7/abs2: Anträge des Auftraggebers auf Ausnahme von der Nichtigerklärung; Verfahrensrecht ohne Zahl oder Frist.
@nicht-modelliert 20000628/p7/abs3: Feststellungsantrag des Bieters zum Widerruf; Antragsrecht ohne Zahl oder Frist.
@nicht-modelliert 20000628/p7/abs4: Verbindung und Trennung mehrerer Feststellungsanträge durch das Gericht; Verfahrensermessen.
@key 20000628/p7/abs5
@nicht-modelliert 20000628/p8/abs1: Parteistellung im Nachprüfungsverfahren ohne Frist; die Parteistellung ist Tatsache des Verfahrens.
@key 20000628/p8/abs2/satz1-3
@nicht-modelliert 20000628/p8/abs3: Verlust der Parteistellung; Folge der in Abs 2 gerechneten Frist, ohne eigene Zahl.
@nicht-modelliert 20000628/p8/abs4: Parteien im Feststellungsverfahren und ihre Verständigung; ohne eigene Frist des Antragstellers.
@nicht-modelliert 20000628/p8/abs5: Parteien im Verfahren über einstweilige Verfügungen; Verfahrensrecht ohne Frist.
@key 20000628/p12/abs1
@nicht-modelliert 20000628/p12/abs2: Entfallen (LGBl. Nr. 54/2019).
@nicht-modelliert 20000628/p12/abs3: Direktvergabe: zehn Tage ab Kenntnis; der Beginn ist Eingabe von antragsEnde, eine eigene Funktion fehlt.
@nicht-modelliert 20000628/p12/abs4: Ausschreibungsunterlagen: gemeinsamer Baustein LandesVergabe.Nachpruefung.ausschreibungsEnde.
@key 20000628/p12/abs5
@nicht-modelliert 20000628/p12/abs6: Einbringung bei der in der Ausschreibung angegebenen Kontrollbehörde wahrt die Frist; Zuständigkeit, nicht die Frist.
@nicht-modelliert 20000628/p17/abs1: Voraussetzung einer Feststellung nach § 4 Abs 3 und 4; rechtliche Wertung ohne Zahl.
@nicht-modelliert 20000628/p17/abs2: Voraussetzungen der Nichtigerklärung im Oberschwellenbereich; Interessenabwägung, nicht gerechnet.
@nicht-modelliert 20000628/p17/abs3: Nichtigerklärung im Unterschwellenbereich; Interessenabwägung, nicht gerechnet.
@nicht-modelliert 20000628/p17/abs4: Folgen der Nichtrückstellbarkeit einer Leistung; Wertung ohne Zahl.
@nicht-modelliert 20000628/p17/abs5: Ausspruch über die Aufrechterhaltung; Interessenabwägung.
@nicht-modelliert 20000628/p17/abs6: Ausnahme von der Aufhebung im Unterschwellenbereich; Wertung.
@key 20000628/p17/abs7
@nicht-modelliert 20000628/p17/abs8: Ausnahme bei freiwilliger Bekanntmachung (zehn Tage bis zum Zuschlag); nicht modelliert, siehe „Nicht modelliert“.
@nicht-modelliert 20000628/p17/abs9: Geldbuße und Höchstsätze; nicht gerechnet, sie knüpft an die Fristen der Abs 7 und 2 bis 6.
@nicht-modelliert 20000628/p17/abs10: Bemessung der Geldbuße; Ermessen.
@nicht-modelliert 20000628/p19/abs1: Verfahrenshilfe „unverzüglich“; keine feste Frist.
@key 20000628/p19/abs2
@key 20000628/p19/abs3
@key 20000628/p19/abs4
@key 20000628/p20/t1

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

/-- § 7 Abs 5: Wird während eines Nachprüfungsverfahrens zugeschlagen oder widerrufen, ruht es, bis der Antragsteller die
Weiterführung als Feststellungsverfahren beantragt: binnen sechs Wochen ab Kenntnis (`kenntnis`), längstens binnen sechs
Monaten nach Zuschlag oder Widerruf (`zuschlag`). `hoechstgerichtTage`: Tage eines Verfahrens vor VfGH oder VwGH, die in die
Frist fallen und nicht einzurechnen sind. `none`: Kenntnis vor dem Zuschlag (unmöglich), vor 2019 oder COVID-Zeit.

@key 20000628/p7/abs5/satz2, 20000628/p7/abs5/satz3 -/
def weiterfuehrungsEnde (zuschlag kenntnis : Datum) (hoechstgerichtTage : Nat) : Option Fristende.Ende :=
  let monate := (zuschlag.plusMonate 6).plusTage hoechstgerichtTage
  if !zaehlbar zuschlag || !inkraft2019 zuschlag || Datum.lt kenntnis zuschlag ||
      covidBetroffen zuschlag (monate.toTag - zuschlag.toTag) then none
  else
    let e := Fristende.endeAvgOderArt5 ((kenntnis.plusTage 42).plusTage hoechstgerichtTage)
    some (Fristende.Ende.aus (min e.frueh monate.toTag) (min e.spaet (Fristende.fristendeAvg33 monate).toTag))

/-- § 8 Abs 2: Ende der Frist für begründete Einwendungen eines durch den Nachprüfungsantrag betroffenen Unternehmers, zehn
Tage ab Veröffentlichung des Eingangs oder Verständigung (`verstaendigt`); findet vorher eine mündliche Verhandlung statt
(`verhandlung`), spätestens dort. Wer die Frist versäumt, verliert die Parteistellung. `none`: vor 2019 oder COVID-Zeit.

@key 20000628/p8/abs2/satz2, 20000628/p8/abs2/satz3 -/
def einwendungsEnde (verstaendigt : Datum) (verhandlung : Option Datum) : Option Fristende.Ende :=
  if !inkraft2019 verstaendigt || covidBetroffen verstaendigt 10 then none
  else
    let e := fristende verstaendigt 10
    match verhandlung with
    | none => some e
    | some v =>
      if Datum.lt v verstaendigt then some e
      else some (Fristende.Ende.aus (min e.frueh v.toTag) (min e.spaet v.toTag))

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

/-- § 7 Abs 5: Die Höchstfrist schneidet die sechs Wochen ab. Zuschlag am 2. März 2026, Kenntnis am 20. August 2026: die sechs
Wochen liefen bis 1. Oktober, die sechs Monate enden schon am 2. September. -/
theorem noe_weiterfuehrung_hoechstfrist :
    (weiterfuehrungsEnde ⟨2026, 3, 2⟩ ⟨2026, 8, 20⟩ 0).map (fun e => (e.rechtzeitig (Datum.toTag ⟨2026, 9, 2⟩),
      e.rechtzeitig (Datum.toTag ⟨2026, 9, 3⟩))) = some (.ja, .nein) := by
  decide +kernel

/-- § 7 Abs 5: Kenntnis kurz nach dem Zuschlag, dann gelten die sechs Wochen (Ende 13. April 2026); Tage vor den
Höchstgerichten verlängern. Kenntnis vor dem Zuschlag ergibt kein Ergebnis. -/
example : weiterfuehrungsEnde ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ 0 = some (.am (Datum.toTag ⟨2026, 4, 13⟩)) ∧
    weiterfuehrungsEnde ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ 30 = some (.am (Datum.toTag ⟨2026, 5, 13⟩)) ∧
    weiterfuehrungsEnde ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ 0 = none ∧
    weiterfuehrungsEnde ⟨2019, 7, 8⟩ ⟨2019, 7, 9⟩ 0 = none ∧
    (weiterfuehrungsEnde ⟨2019, 7, 9⟩ ⟨2019, 7, 9⟩ 0).isSome = true ∧
    weiterfuehrungsEnde ⟨2020, 3, 2⟩ ⟨2020, 3, 2⟩ 0 = none := by
  decide +kernel

/-- § 7 Abs 5, Höchstfrist am freien Tag: Zuschlag am 26. März 2026, die sechs Monate enden rechnerisch am Samstag,
26. September. Ob sie auf Montag, 28. September, rücken, bleibt offen. -/
example : (weiterfuehrungsEnde ⟨2026, 3, 26⟩ ⟨2026, 9, 1⟩ 0).map (fun e =>
      (e.rechtzeitig (Datum.toTag ⟨2026, 9, 26⟩), e.rechtzeitig (Datum.toTag ⟨2026, 9, 28⟩),
        e.rechtzeitig (Datum.toTag ⟨2026, 9, 29⟩))) = some (.ja, .offen, .nein) := by
  decide +kernel

/-- § 8 Abs 2: Verständigung am 2. Juni 2026, zehn Tage bis 12. Juni; eine Verhandlung am 8. Juni zieht das Ende vor,
eine am 20. Juni nicht. -/
theorem noe_einwendungen_verhandlung :
    einwendungsEnde ⟨2026, 6, 2⟩ none = some (.am (Datum.toTag ⟨2026, 6, 12⟩)) ∧
    einwendungsEnde ⟨2026, 6, 2⟩ (some ⟨2026, 6, 8⟩) = some (.am (Datum.toTag ⟨2026, 6, 8⟩)) ∧
    einwendungsEnde ⟨2026, 6, 2⟩ (some ⟨2026, 6, 20⟩) = some (.am (Datum.toTag ⟨2026, 6, 12⟩)) ∧
    einwendungsEnde ⟨2026, 6, 2⟩ (some ⟨2026, 6, 1⟩) = some (.am (Datum.toTag ⟨2026, 6, 12⟩)) := by
  decide +kernel

/-- Vor dem 9. Juli 2019 und in der COVID-Zeit kein Ergebnis zu den Einwendungen. -/
example : einwendungsEnde ⟨2019, 7, 8⟩ none = none ∧ (einwendungsEnde ⟨2019, 7, 9⟩ none).isSome = true ∧
    einwendungsEnde ⟨2020, 3, 30⟩ none = none := by
  decide +kernel

/-! ### Grenzen der Stichtage -/

example : zaehlbar ⟨1999, 12, 31⟩ = false ∧ zaehlbar ⟨2000, 1, 1⟩ = true := by decide

example : antragsEnde ⟨2019, 7, 8⟩ .elektronischOderBekanntmachung = none ∧
    (antragsEnde ⟨2019, 7, 9⟩ .elektronischOderBekanntmachung).isSome = true ∧
    feststellungsEnde ⟨2019, 7, 8⟩ = none ∧ (feststellungsEnde ⟨2019, 8, 1⟩).isSome = true ∧
    abs7Ende .sonst ⟨2019, 7, 8⟩ ⟨2019, 7, 8⟩ ⟨2019, 7, 8⟩ = none ∧
    abs7Ende .bieterVerblieben ⟨2019, 7, 8⟩ ⟨2019, 7, 8⟩ ⟨2019, 7, 8⟩ = none := by
  decide +kernel

/-- Einwendungen: COVID-Grenze und Verhandlung am Tag der Verständigung. -/
example : einwendungsEnde ⟨2020, 3, 7⟩ none = none ∧ (einwendungsEnde ⟨2020, 3, 6⟩ none).isSome = true ∧
    einwendungsEnde ⟨2026, 6, 2⟩ (some ⟨2026, 6, 2⟩) = some (.am (Datum.toTag ⟨2026, 6, 2⟩)) := by
  decide +kernel

/-- Einwendungen mit unsicherem Ende (24. Dezember): die spätere Verhandlung ändert nichts an der Spanne. -/
example : (einwendungsEnde ⟨2026, 12, 14⟩ (some ⟨2026, 12, 31⟩)).map (fun e =>
      (e.rechtzeitig (Datum.toTag ⟨2026, 12, 24⟩), e.rechtzeitig (Datum.toTag ⟨2026, 12, 28⟩))) = some (.ja, .offen) := by
  decide +kernel

/-- § 17 Abs 7 Satz 2: 30 Tage ab Mitteilung bzw. Bekanntgabe, mit der COVID-Grenze. -/
example : abs7Ende .bieterVerblieben ⟨2020, 2, 16⟩ ⟨2020, 2, 16⟩ ⟨2020, 2, 16⟩ = none ∧
    (abs7Ende .bieterVerblieben ⟨2020, 2, 15⟩ ⟨2020, 2, 15⟩ ⟨2020, 2, 15⟩).isSome = true ∧
    abs7Rechtzeitig .bieterVerblieben ⟨2026, 6, 2⟩ ⟨2026, 6, 2⟩ ⟨2026, 6, 2⟩ ⟨2026, 7, 2⟩ = .ja ∧
    abs7Rechtzeitig .bieterVerblieben ⟨2026, 6, 2⟩ ⟨2026, 6, 2⟩ ⟨2026, 6, 2⟩ ⟨2026, 7, 3⟩ = .nein ∧
    abs7Rechtzeitig .bieterVerblieben ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 10⟩ = .nein ∧
    abs7Rechtzeitig .bieterVerblieben ⟨2020, 4, 10⟩ ⟨2020, 4, 10⟩ ⟨2020, 4, 10⟩ ⟨2020, 6, 1⟩ = .offen ∧
    abs7Rechtzeitig .bieterVerblieben ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨1999, 1, 1⟩ = .offen := by
  decide +kernel

/-- § 19 und § 21 Abs 10: vor 2019 keine Auskunft, fünfzehn Tage, COVID-Grenze des Gebührenersatzes. -/
example : entscheidungGewahrt .zehnTage ⟨2019, 7, 1⟩ ⟨2019, 7, 2⟩ = .offen ∧
    gebuehrenersatzGewahrt ⟨2019, 7, 1⟩ ⟨2019, 7, 2⟩ = .offen ∧
    entscheidungGewahrt .fuenfzehnTage ⟨2026, 6, 2⟩ ⟨2026, 6, 17⟩ = .ja ∧
    entscheidungGewahrt .fuenfzehnTage ⟨2026, 6, 2⟩ ⟨2026, 6, 18⟩ = .nein ∧
    gebuehrenersatzGewahrt ⟨2020, 2, 25⟩ ⟨2020, 5, 20⟩ = .offen ∧
    gebuehrenersatzGewahrt ⟨2020, 2, 24⟩ ⟨2020, 5, 20⟩ = .nein := by
  decide +kernel

/-- § 20: ein Prozent genau, ein Cent mehr nicht. -/
example : mutwillenstrafeImRahmen 10000 100 = true ∧ mutwillenstrafeImRahmen 10000 101 = false ∧
    mutwillenstrafeImRahmen 9999 100 = false := by decide

end AustrianLawLean.NoeVergNG.Fristen

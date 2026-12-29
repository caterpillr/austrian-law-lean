import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Publizistikförderungsgesetz 1984: Förderung der Bildungsarbeit der Parteien und der Publizistik (§§ 1 bis 5a, 7, 8, 10, 12 PubFG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer 10000784), CC BY 4.0. Dokumentnummern der zitierten
Bestimmungen: § 1 (`NOR40245723`), § 2 (`NOR40162272`), § 3 (`NOR40162275`), § 4 (`NOR12010873`), § 5 (`NOR12010874`),
§ 5a (`NOR40245725`), § 7 (`NOR40263217`), § 8 (`NOR40079563`), § 10 (`NOR40048071`), § 12 (`NOR40263218`).
Für frühere Jahre wird nur gerechnet, wo ein Stichtag im Modell steht (`anteilFuer` ab 2015, `abzugJahr` für 2014).

Zitate (Wortlaut der geltenden Fassung, gekürzt mit „[…]“):

* **§ 2 Abs 1 Satz 1 PubFG:** „Die Förderungsmittel bestehen aus einem Grundbetrag, einem Zusatzbetrag und einem Betrag für
  internationale politische Bildungsarbeit.“
* **§ 2 Abs 2 PubFG:** „Der Grundbetrag beträgt 46 vH, der Zusatzbetrag 24 vH und der Betrag für internationale politische
  Bildungsarbeit 30 vH der im Bundesfinanzgesetz vorgesehenen Mittel. Der Grundbetrag wird gleichmäßig auf die einzelnen
  Rechtsträger nach deren Anzahl verteilt. Der Zusatzbetrag und der Betrag für internationale politische Bildungsarbeit werden
  auf die einzelnen Rechtsträger entsprechend der Anzahl der Abgeordneten der den jeweiligen Rechtsträger gemäß § 1 Abs. 1 Z 3
  bezeichnenden politischen Partei verteilt.“
* **§ 2 Abs 3 PubFG:** „[…] Die Rechtsträger dürfen jedoch jährlich höchstens 5 vH der ihnen in diesem Jahr zugewendeten
  Förderungsmittel zur Bildung einer Rücklage verwenden, die dem Erwerb und der Erhaltung und Erneuerung des […]
  unbeweglichen Vermögens dient. Die Rechtsträger dürfen ferner jährlich höchstens 5 vH der ihnen in diesem Jahr zugewendeten
  Förderungsmittel zur Bildung einer Rücklage verwenden, die für Abfertigungen, freiwillige Pensionsleistungen und
  Einrichtungen zur Fortbildung der Dienstnehmer dient. Diese Rücklage darf ein Drittel der im betreffenden Jahr
  zugewendeten Förderungsmittel nicht übersteigen.“
* **§ 2 Abs 4 PubFG:** „Die für internationale politische Bildungsarbeit gewährten Förderungsmittel dürfen zu höchstens 15 vH
  für den daraus erwachsenden Verwaltungsaufwand verwendet werden. […] Projekte der internationalen politischen
  Bildungsarbeit mit Kosten von mehr als 10 vH der gesamten zusätzlichen Förderungsmittel für internationale politische
  Bildungsarbeit sind zuvor vom Beirat (§ 3 Abs. 2) auf Grund der von diesem in Ausführung zu § 1 selbst zu erstellenden
  Richtlinien zu begutachten.“
* **§ 2 Abs 5 PubFG:** „Der Grundbetrag ist bis zum 15. Februar, der Zusatzbetrag sowie die zusätzlichen Förderungsmittel für
  internationale politische Bildungsarbeit sind bis zum 1. Juli auszuzahlen.“
* **§ 3 Abs 1 PubFG:** „[…] Die Förderung darf jeweils nur für ein Finanzjahr bewilligt werden.“
* **§ 4 Abs 3 PubFG:** „[…] Das Recht, satzungswidrig oder gesetzwidrig verwendete Förderungsmittel zurückzuverlangen,
  verjährt in fünf Jahren. Die Verjährung beginnt mit Ablauf des Jahres, in dem eine Förderungsleistung gewährt worden ist.
  […]“ Verzinsung: „[…] mit 2 vH über der Bankrate vom Tag der Auszahlung an verzinst […]“.
* **§ 5a Abs 1 PubFG:** „Nach diesem Bundesgesetz geförderte Rechtsträger dürfen keine Spenden annehmen.“
* **§ 5a Abs 2 PubFG:** „Spende ist jede Zahlung, Sachleistung oder lebende Subvention (zur Verfügung gestelltes Personal), die
  natürlichen oder juristischen Personen dem Rechtsträger ohne entsprechende Gegenleistung gewähren.“
* **§ 5a Abs 3 Z 6 PubFG:** „Nicht als Spende anzusehen sind […] 6. Einzelzuwendungen und Sachleistungen im Einzelfall im Wert
  von bis zu € 150,-;“
* **§ 7 Abs 1 PubFG (Eingang):** „Förderungsmittel nach diesem Bundesgesetz können Verlegern periodischer Druckschriften gewährt
  werden, sofern diese Druckschriften 1. mindestens viermal jährlich und höchstens vierzigmal jährlich zum Verkauf erscheinen und
  nicht mehr als 50 vH der Auflage gratis abgeben; […] 5. für Vereins- oder Organisationsmitteilungen nicht mehr als 20 vH des
  redaktionellen Umfanges verwenden; […] 7. im Zeitpunkt der Einbringung eines Ansuchens auf Zuteilung von Förderungsmitteln
  mindestens seit einem Jahr regelmäßig erschienen sind […]“
* **§ 8 Abs 1 PubFG:** „Ansuchen um Zuteilung von Förderungsmitteln für periodische Druckschriften sind innerhalb der ersten
  drei Monate eines jeden Kalenderjahres bei dem im § 9 genannten Beirat einzubringen.“
* **§ 10 Abs 2 PubFG:** „Die Förderung beträgt mindestens 4 vT, höchstens jedoch 4 vH der im Bundesfinanzgesetz hiefür
  vorgesehenen Mittel.“ Und: „Sollte der Gesamtbetrag der nach Abs. 2 zu gewährenden Zuwendungen an die als förderungswürdig
  festgestellten Verleger die Höhe der vorgesehenen Mittel überschreiten, so sind die gemäß Abs. 2 zu gewährenden
  Förderungsbeträge anteilsmäßig zu kürzen.“ (§ 10 Abs 4)
* **§ 12 Abs 11 PubFG:** „Im Jahr 2014 ist § 2 Abs. 5 letzter Satz in der Fassung des 1. Stabilitätsgesetzes 2012, BGBl. I Nr.
  22/2012, mit der Maßgabe anzuwenden, dass die sich ergebende Gesamtsumme um 1 250 000 Euro zu reduzieren ist.“

Rechtsprechung: Abgefragt (Vwgh, Rechtssätze, 29. Dezember 2026) mit „PubFG 1972;“ (3 Treffer) und „PubFG 1984 Abschn2;“
(1 Treffer): Der einzige Treffer ist ein VwGH-Erkenntnis vom 31. Jänner 1974, 0064/74, zu einer früheren Fassung; er ist hier
nicht zitiert. Lvwg, Vfgh und Justiz ergaben keine Treffer. Entscheidungstexte (`--entscheidungstexte`) sind nicht abgefragt.
Zu § 2 Abs 2, § 4 Abs 3, § 7 und § 10 ist deshalb **nichts Einschlägiges gefunden**, nicht „keine Rechtsprechung“.

## Geltungsbeginn

Die Zahlen gelten für die Fassung von 2026. Die heutige Fassung von § 2 gilt seit 1. Jänner 2015 (RIS, `NOR40162272`);
`anteilFuer` gibt für davor `none` zurück. Ob § 2 Abs 2 (46, 24, 30 vH) in den früheren Fassungen gleich lautete, ist nicht
geprüft. Nur § 12 Abs 11 hat ein Jahr als Argument
(`abzugJahr`). Für § 4 Abs 3 zählt das Jahr der Gewährung, nicht das Jahr der Feststellung.

## Befunde

* `anteile_hoechstens_mittel`: Die drei Anteile des § 2 Abs 2 ergeben zusammen nie mehr als die Mittel. Beim Abrunden auf ganze
  Cent bleibt oft ein Rest; bei Vielfachen von 100 Cent geht die Summe genau auf (`anteile_gleich_bei_hundert`), bei 50 Cent
  ebenfalls (23 + 12 + 15).
* `ruecklage_grenzen`: Die jährliche Zuführung zu einer Rücklage ist höchstens 5 vH der Mittel des Jahres. Der Satz über das
  Drittel steht im Text beim Bestand der Abfertigungs-Rücklage; das Modell rechnet ihn als Bestand (Lesart).
* `rueckforderung_grenze`: Die Verjährungsfrist des § 4 Abs 3 endet mit dem 31. Dezember des fünften Jahres nach der Gewährung.
  Die Lesart, dass dieses Jahr noch erfasst ist, steht im Docstring. Unterbrechung und Hemmung nach § 209 BAO sind nicht
  eingegeben; das Ergebnis gilt ohne sie.
* `abzugJahr`: Der Abzug des § 12 Abs 11 kann eine Gesamtsumme unter null verlangen; das Modell gibt dann `none` zurück
  und nicht 0 („nicht angegeben“ ist nicht „nichts zu zahlen“).

## Nicht modelliert

* § 1 Abs 1 Z 1, Z 2, Z 4, Z 5 (Gemeinnützigkeit, Satzung, BAO §§ 34 bis 47, Wirtschaftsprüfer): Tatsachen ohne Rechenregel.
* § 1 Abs 1 Z 3 (Bezeichnung durch eine Partei mit mindestens fünf Abgeordneten): nur die Zahl wird geprüft, siehe
  `bezeichnungMoeglich`; der Antrag und die Feststellung nach § 3 Abs 1 bleiben Sache der Bundesregierung.
* § 2 Abs 3 Satz 1 in den Jahren 1973 bis 1978 und 2013 bis 2018 (Anschaffung von Liegenschaften, Übergangsregeln § 12 Abs 1 und 10).
* § 2 Abs 4 zweiter Satz (Rückfluss nicht verbrauchter Mittel) und der Verwaltungsaufwand im Einzelnen.
* § 2 Abs 5 Satz 1 und § 9 Abs 2: die Frist ist ein Fixtermin; ob ein Samstag, Sonntag oder Feiertag § 903 ABGB unterliegt, ist
  nicht geregelt und hier nicht geprüft (`grundbetragFaelligBis` prüft nur den Kalendertag).
* § 3 Abs 2 bis 5 (Beirat, Geschäftsordnung), § 4 Abs 1 (Bericht an den Rechnungshof), § 4 Abs 2 (gesonderte Verrechnung
  fremder Mittel), § 4 Abs 3 Satz 2 bis 4 (Rückforderung und Anhörung), § 5 (Zuständigkeit der Gerichte).
* § 5a Abs 3 Z 1 bis 5, 7 und 8 (Ausnahmen für Mitgliedsbeiträge, Klubmittel, Kooperationen): Tatsachen, als eine Eingabe
  `anderAusnahme` übernommen. § 5a Abs 4 (Rückerstattung innerhalb von vier Monaten): nicht gerechnet, es fehlt die
  Monatsrechnung.
* § 7 Abs 2 und 2a (Ausschluss wegen Aufrufen zum gewaltsamen Kampf, Gutachten der Beirats): als Wertung `ausschluss` übernommen.
* § 7 Abs 3 (Beteiligung von Gebietskörperschaften) ist als Tatsache übernommen; die Ausnahme für gesetzlich anerkannte Kirchen
  ist nicht modelliert.
* § 7 Abs 5 und 6 (Entfall nach rechtskräftiger Verurteilung, Rückforderung): nicht modelliert.
* Fassungen: § 12 Abs 16 datiert nur § 7 Abs 3 auf den 1. Juli 2024; § 7 Abs 1 und 2 sind für frühere Fassungen nicht geprüft. § 10 Abs 2 seit 1. Jänner 2004 und § 8 seit 2006 bzw. 2014
  (RIS-Dokumente `NOR40048071`, `NOR40079563`): die Funktionen `imRahmen` und `ansuchenFristgerecht` haben kein Datum; ihre Zahlen
  gelten für die Fassung 2026 und sind für frühere Jahre nicht geprüft.
* § 8 Abs 2 (Verteilung durch die KommAustria) und § 10 Abs 1 und 2 (Gutachten, Festsetzung im Einzelfall): die Höhe nach
  Umfang, Auflage und Lage ist eine Wertung; die Grenzen von § 10 Abs 2 sind geprüft (`imRahmen`).
* § 10 Abs 5 (Erhöhung bei überschüssigen Mitteln): Ermessen, nicht gerechnet.
* § 12 Abs 1 bis 10 (Übergangsregeln 1973 bis 2018) außer § 12 Abs 11.
* Spring 2020: Die Frist des § 8 Abs 1 (Ansuchen bis Ende März) liegt in der Hemmung der COVID-19-Gesetze (22. März bis 30. April 2020);
  `ansuchenFristgerecht` rechnet nur die Fassung 2026 und diese Hemmung nicht.
-/
-- Modultabelle: §§ 1 bis 5a, 7, 8, 10 und 12 Abs 11 PubFG | `anteile_hoechstens_mittel`, `ruecklage_grenzen`, `auszahlung_grenzen`, `rueckforderung_grenze`, `voraussetzungen`

namespace AustrianLawLean.PubFG.Foerderung

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Abschnitt I: Förderung der staatsbürgerlichen Bildungsarbeit der Parteien -/

/-- Vomhundertsatz `vh` von `mittel` (in Cent), abgerundet. Lesart: der Gesetzestext sagt nichts zum Runden. -/
def anteil (vh mittel : Nat) : Nat := mittel * vh / 100

/-- § 2 Abs 2: Grundbetrag 46 vH der Mittel. -/
def grundbetragAnteil (mittel : Nat) : Nat := anteil 46 mittel

/-- § 2 Abs 2: Zusatzbetrag 24 vH der Mittel. -/
def zusatzAnteil (mittel : Nat) : Nat := anteil 24 mittel

/-- § 2 Abs 2: Betrag für internationale politische Bildungsarbeit 30 vH der Mittel. -/
def internationalAnteil (mittel : Nat) : Nat := anteil 30 mittel

/-- Die heutige Fassung des § 2 Abs 2 gilt seit dem 1. Jänner 2015 (Stichtag als Kalenderjahr). Für frühere Jahre gibt es kein Ergebnis
(`none`), nicht die heutigen Zahlen. -/
def anteilFuer (stichtag vh mittel : Nat) : Option Nat :=
  if stichtag < 2015 then none else some (anteil vh mittel)

/-- Beispiel: 2014 gibt es kein Ergebnis; 2015 rechnet 46 vH von 100 Cent. -/
example : anteilFuer 2014 46 100 = none ∧ anteilFuer 2015 46 100 = some 46 := by decide

/-- § 2 Abs 2 (Grundbetrag): gleichmäßig nach der Anzahl der Rechtsträger; `none`, wenn es keinen gibt. -/
def grundbetragJeTraeger (mittel anzahl : Nat) : Option Nat :=
  if anzahl = 0 then none else some (grundbetragAnteil mittel / anzahl)

/-- § 2 Abs 2 (Zusatzbetrag): nach der Anzahl der Abgeordneten der bezeichnenden Partei an allen Abgeordneten, die so verteilt
werden; `none`, wenn die Gesamtzahl null ist. -/
def zusatzJeTraeger (mittel sitzeTraeger sitzeGesamt : Nat) : Option Nat :=
  if sitzeGesamt = 0 then none else some (zusatzAnteil mittel * sitzeTraeger / sitzeGesamt)

/-- § 1 Abs 1 Z 3: Der Rechtsträger muss von einer Partei mit mindestens fünf Abgeordneten (Klubstärke) bezeichnet sein. -/
def bezeichnungMoeglich (abgeordnete : Nat) : Bool := decide (5 ≤ abgeordnete)

/-- § 2 Abs 2 und 3: Die drei Anteile zusammen überschreiten die Mittel nie. -/
theorem anteile_hoechstens_mittel (m : Nat) :
    grundbetragAnteil m + zusatzAnteil m + internationalAnteil m ≤ m := by
  unfold grundbetragAnteil zusatzAnteil internationalAnteil anteil
  omega

/-- Bei einer Summe von Vielfachen von 100 Cent gehen die Anteile genau auf: Die Mittel werden voll verteilt. -/
theorem anteile_gleich_bei_hundert (k : Nat) :
    grundbetragAnteil (100 * k) + zusatzAnteil (100 * k) + internationalAnteil (100 * k) = 100 * k := by
  unfold grundbetragAnteil zusatzAnteil internationalAnteil anteil
  omega

/-- Beispiel: Mittel von 1 000 000 Euro (100 000 000 Cent). Grundbetrag 46 000 000 Cent (460 000 €), Zusatzbetrag 24 000 000,
Betrag international 30 000 000. Die Summe ist genau die Mittel. -/
example : grundbetragAnteil 100000000 = 46000000 ∧ zusatzAnteil 100000000 = 24000000 ∧
    internationalAnteil 100000000 = 30000000 := by decide

/-- Beispiel mit Rundung: bei 101 Cent bleibt von 46 + 24 + 30 vH ein Rest. Grundbetrag 46, Zusatz 24, international 30. -/
example : grundbetragAnteil 101 = 46 ∧ zusatzAnteil 101 = 24 ∧ internationalAnteil 101 = 30 := by decide

/-- Beispiel: Grundbetrag auf vier Rechtsträger verteilt, ohne Rest (46 000 000 : 4). Kein Rechtsträger: `none`. -/
example : grundbetragJeTraeger 100000000 4 = some 11500000 ∧ grundbetragJeTraeger 100000000 0 = none := by decide

/-- Beispiel: Zusatzbetrag, ein Rechtsträger für eine Partei mit 2 von insgesamt 8 Abgeordneten. -/
example : zusatzJeTraeger 100000000 2 8 = some 6000000 := by decide

/-- § 1 Abs 1 Z 3 (Klubstärke): genau fünf Abgeordnete reichen. Grenzwerte: vier genügt nicht, fünf genügt. -/
theorem klubstaerke_grenze : bezeichnungMoeglich 4 = false ∧ bezeichnungMoeglich 5 = true := by decide

/-! ## Rücklagen und Verwaltung (§ 2 Abs 3 und 4) -/

/-- § 2 Abs 3 Satz 2 und 4: Eine Rücklage für Vermögen oder Abfertigungen bleibt bei höchstens 5 vH der Mittel des Jahres. -/
def ruecklageHoechstens5 (zugewendet rl : Nat) : Bool := decide (rl * 100 ≤ zugewendet * 5)

/-- § 2 Abs 3 Satz 5: Die Rücklage für Abfertigungen (Bestand `bestand`) darf ein Drittel der im Jahr zugewendeten Mittel
`zugewendet` nicht übersteigen. Lesart: Bestand, nicht die Zuführung des Jahres. -/
def abfertigungsRuecklageHoechstens13 (zugewendet bestand : Nat) : Bool := decide (bestand * 3 ≤ zugewendet)

/-- Grenzwerte: 5 von 100 Cent geht noch, 6 nicht; ein Drittel von 300 Cent (100) geht noch, 101 nicht. -/
theorem ruecklage_grenzen :
    ruecklageHoechstens5 100 5 = true ∧ ruecklageHoechstens5 100 6 = false ∧
    abfertigungsRuecklageHoechstens13 300 100 = true ∧ abfertigungsRuecklageHoechstens13 300 101 = false := by
  decide

/-- § 2 Abs 4 Satz 1: Verwaltungsaufwand bis 15 vH der Mittel für internationale Bildungsarbeit. -/
def verwaltungHoechstens15 (intlMittel verwaltung : Nat) : Bool := decide (verwaltung * 100 ≤ intlMittel * 15)

/-- § 2 Abs 4 Satz 3: Projekte mit Kosten von mehr als 10 vH der zusätzlichen Mittel für internationale Bildungsarbeit
müssen vorher vom Beirat begutachtet werden. Bei genau 10 vH ist keine Begutachtung nötig. -/
def beiratBegutachtungNoetig (intlMittel projektKosten : Nat) : Bool := decide (projektKosten * 100 > intlMittel * 10)

/-- Grenzen: 15 vH von 1 000 Cent sind 150; 151 Cent Verwaltung sind zu viel. 10 vH von 1 000 sind 100: genau 100 braucht keine
Begutachtung, 101 schon. -/
theorem verwaltung_grenzen :
    verwaltungHoechstens15 1000 150 = true ∧ verwaltungHoechstens15 1000 151 = false ∧
    beiratBegutachtungNoetig 1000 100 = false ∧ beiratBegutachtungNoetig 1000 101 = true := by
  decide

/-! ## Auszahlung und Fristen (§ 2 Abs 5, § 12 Abs 11) -/

/-- § 2 Abs 5 Satz 1: Der Grundbetrag ist bis zum 15. Februar auszuzahlen (Kalendertag, als Monat und Tag). -/
def grundbetragFaelligBis (monat tag : Nat) : Bool := decide (monat < 2 ∨ (monat = 2 ∧ tag ≤ 15))

/-- § 2 Abs 5 Satz 1: Zusatzbetrag und Betrag für internationale Bildungsarbeit bis zum 1. Juli. -/
def zusatzFaelligBis (monat tag : Nat) : Bool := decide (monat < 7 ∨ (monat = 7 ∧ tag ≤ 1))

/-- Grenzen: 15. Februar noch fristgerecht, 16. Februar nicht; 1. Juli noch, 2. Juli nicht. -/
theorem auszahlung_grenzen :
    grundbetragFaelligBis 2 15 = true ∧ grundbetragFaelligBis 2 16 = false ∧
    zusatzFaelligBis 7 1 = true ∧ zusatzFaelligBis 7 2 = false := by
  decide

/-- § 12 Abs 11: Im Jahr 2014 wird die Gesamtsumme um 1 250 000 Euro (125 000 000 Cent) verringert. Ist die Summe kleiner,
gibt es kein Ergebnis (`none`), nicht 0. In anderen Jahren bleibt die Summe unverändert. -/
def abzugJahr (jahr summe : Nat) : Option Nat :=
  if jahr = 2014 then (if summe < 125000000 then none else some (summe - 125000000)) else some summe

/-- Beispiel: 2014 mit 200 000 000 Cent bleiben 75 000 000; 2015 bleibt alles; unter 1 250 000 Euro kein Ergebnis. -/
example : abzugJahr 2014 200000000 = some 75000000 ∧ abzugJahr 2015 200000000 = some 200000000 ∧
    abzugJahr 2014 100000000 = none := by decide

/-! ## Rückforderung und Spenden (§ 4 Abs 3, § 5a) -/

/-- § 4 Abs 3 Satz 5 und 6: Das Recht, Förderungsmittel zurückzuverlangen, verjährt in fünf Jahren; die Verjährung beginnt mit
Ablauf des Jahres der Gewährung. Lesart: Der Lauf endet mit dem Ablauf des 31. Dezembers des fünften Jahres nach dem
Gewährungsjahr (`plusJahre`), also ist das fünfte Jahr noch erfasst. Die Gegenlesart (nur bis zum Ablauf des vierten Jahres)
ist nicht gewählt. -/
def rueckforderungNochMoeglich (gewaehrtJahr : Nat) (heute : AustrianLawLean.Grundlagen.Datum) : Bool :=
  AustrianLawLean.Grundlagen.Datum.le heute
    ((AustrianLawLean.Grundlagen.Datum.mk gewaehrtJahr 12 31).plusJahre 5)

/-- § 4 Abs 3 Satz 4: Verzinsung 2 vH über der Bankrate. Eingabe in hundertstel Prozent (Bankrate 3,50 % = 350). -/
def rueckzahlungsZinssatz (bankrateHundertstel : Nat) : Nat := bankrateHundertstel + 200

/-- Beispiel: Bankrate 3,50 % ergibt 5,50 %. -/
example : rueckzahlungsZinssatz 350 = 550 := by decide

/-- Grenzen: nach einer Gewährung 2019 am 31. Dezember 2024 noch möglich, am 1. Januar 2025 nicht mehr. -/
theorem rueckforderung_grenze :
    rueckforderungNochMoeglich 2019 ⟨2024, 12, 31⟩ = true ∧ rueckforderungNochMoeglich 2019 ⟨2025, 1, 1⟩ = false := by
  decide

/-- Zuwendung an einen geförderten Rechtsträger: Wert in Cent, ob eine Gegenleistung fehlt (Tatsache) und ob
eine andere Ausnahme des § 5a Abs 3 greift (Z 1 bis 5, 7 und 8; Tatsache). -/
structure Zuwendung where
  wertCent : Nat
  ohneGegenleistung : Bool
  anderAusnahme : Bool

/-- § 5a Abs 2 und 3: eine Spende ist eine Zuwendung ohne Gegenleistung, die nicht unter eine Ausnahme fällt. Die Ausnahme
des § 5a Abs 3 Z 6 gilt für Einzelzuwendungen bis 150 Euro. Lesart: Die Grenze gilt je Einzelzuwendung; eine Summe mehrerer
Zuwendungen ist im Text nicht geregelt und wird hier nicht zusammengerechnet. -/
def istSpende (z : Zuwendung) : Bool :=
  z.ohneGegenleistung && !z.anderAusnahme && decide (15000 < z.wertCent)

/-- § 5a Abs 1: Ein geförderter Rechtsträger darf keine Spende annehmen. Für einen nicht geförderten schweigt der Text:
dann gibt es kein Ergebnis (`none`), nicht `true`. -/
def darfAnnehmen (gefoerdert : Bool) (z : Zuwendung) : Option Bool :=
  if gefoerdert then some (!istSpende z) else none

/-- Beispiel: 150 Euro (15 000 Cent) ohne Gegenleistung sind keine Spende, 150,01 Euro schon. -/
example : istSpende ⟨15000, true, false⟩ = false ∧ istSpende ⟨15001, true, false⟩ = true := by decide

/-- Beispiel: Eine Zuwendung von 1 000 Euro mit Gegenleistung ist keine Spende. Ohne Gegenleistung ist sie eine Spende: ein
geförderter Rechtsträger darf sie nicht annehmen; für einen nicht geförderten schweigt der Text (`none`). -/
example : istSpende ⟨100000, false, false⟩ = false ∧ darfAnnehmen true ⟨100000, true, false⟩ = some false ∧
    darfAnnehmen false ⟨100000, true, false⟩ = none := by decide

/-! ## Publizistikförderung: Voraussetzungen des § 7 und Ansuchen (§ 8 Abs 1) -/

/-- Tatsachen zu einer periodischen Druckschrift für § 7 Abs 1 und 3. Alle Zahlen sind natürliche Zahlen; Prozentwerte in vH. -/
structure Druckschrift where
  /-- § 7 Abs 1 Z 1: Anzahl der Erscheinungen im Jahr. -/
  erscheinungen : Nat
  /-- § 7 Abs 1 Z 1: Anteil der Gratisabgabe an der Auflage (vH). -/
  gratisVH : Nat
  /-- § 7 Abs 1 Z 5: Anteil der Vereins- oder Organisationsmitteilungen am redaktionellen Umfang (vH). -/
  vereinsVH : Nat
  /-- § 7 Abs 1 Z 7: volle Monate regelmäßigen Erscheinens bei Einbringung des Ansuchens. -/
  monateRegelmaessig : Nat
  /-- § 7 Abs 1 Z 2: in Österreich verlegt und hergestellt. -/
  inOesterreich : Bool
  /-- § 7 Abs 1 Z 2: wenigstens ein österreichischer Herausgeber. -/
  oesterreichischerHerausgeber : Bool
  /-- § 7 Abs 1 Z 4: nicht nur von lokalem Interesse, in mehr als einem Bundesland verbreitet. -/
  ueberBundesland : Bool
  /-- § 7 Abs 1 Z 6: Verpflichtungen nach §§ 25 und 43 Mediengesetz erfüllt. -/
  mediengesetz : Bool
  /-- § 7 Abs 3: Gebietskörperschaft oder juristische Person des öffentlichen Rechts (ohne Kirchen) ist beteiligt oder
  fungiert als Herausgeber oder Verleger. Tatsache; die Kirchen-Ausnahme ist nicht eingegeben. -/
  oeffentlichBeteiligt : Bool
  /-- § 7 Abs 4: Verpflichtung, Förderungsmittel nur für die Deckung der Aufwendungen zu verwenden. Tatsache. -/
  verpflichtung : Bool
  /-- § 7 Abs 1 Z 4: Verbreitung in mehr als einem Bundesland in einem zur Gesamtauflage angemessenen Umfang (Wertung). -/
  verbreitungWertung : AustrianLawLean.Grundlagen.Wertung.Wertung
  /-- § 7 Abs 1 Z 3: Fragen der Politik, Kultur oder Weltanschauung auf hohem Niveau, nicht nur für Fachpublikum. -/
  themaWertung : AustrianLawLean.Grundlagen.Wertung.Wertung
  /-- § 7 Abs 1 Z 8: die Förderung ist im Hinblick auf die wirtschaftliche Lage erforderlich. -/
  erforderlichWertung : AustrianLawLean.Grundlagen.Wertung.Wertung
  /-- § 7 Abs 2: Ausschlussgrund (Aufrufe, Befürwortung von Gewalt, Aufforderung zur Missachtung der Rechtsordnung). -/
  ausschlussWertung : AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ergebnis der Voraussetzungen. `ausgeschlossen` heißt: die Voraussetzungen fehlen (Tatsachen oder eine Wertung mit
`nein`); `offen` heißt: eine Wertung ist nicht entschieden. -/
inductive Ergebnis where
  | erfuellt
  | ausgeschlossen
  | offen
  deriving DecidableEq, Repr

/-- Die Zahlenbedingungen und Tatsachen des § 7 Abs 1 Z 1, 2, 4, 5, 6, 7 und § 7 Abs 3. -/
def tatsachenOk (d : Druckschrift) : Bool :=
  decide (4 ≤ d.erscheinungen) && decide (d.erscheinungen ≤ 40) && decide (d.gratisVH ≤ 50) &&
  decide (d.vereinsVH ≤ 20) && decide (12 ≤ d.monateRegelmaessig) && d.inOesterreich &&
  d.oesterreichischerHerausgeber && d.ueberBundesland && d.mediengesetz && !d.oeffentlichBeteiligt && d.verpflichtung

/-- § 7 Abs 1 und 2: Feststehende Tatsachen schlagen offene Wertungen. Fehlt eine Tatsache, ist das Ergebnis
`ausgeschlossen`, auch wenn eine Wertung offen ist. Sonst entscheidet die Kleene-Verknüpfung der drei Wertungen. -/
def voraussetzungen (d : Druckschrift) : Ergebnis :=
  if tatsachenOk d = false then Ergebnis.ausgeschlossen
  else match und d.themaWertung (und d.verbreitungWertung (und d.erforderlichWertung (nicht d.ausschlussWertung))) with
    | ja => Ergebnis.erfuellt
    | nein => Ergebnis.ausgeschlossen
    | offen => Ergebnis.offen

/-- Satz: Fehlt eine Tatsache, ist das Ergebnis ausgeschlossen, egal wie die Wertungen ausfallen. -/
theorem feststehend_schlaegt_offen (d : Druckschrift) (h : tatsachenOk d = false) :
    voraussetzungen d = Ergebnis.ausgeschlossen := by
  unfold voraussetzungen
  simp [h]

/-- § 8 Abs 1: Ansuchen innerhalb der ersten drei Monate eines Kalenderjahres (Monat 1 bis 3). -/
def ansuchenFristgerecht (monat : Nat) : Bool := decide (1 ≤ monat ∧ monat ≤ 3)

/-- Beispiel: eine Zeitschrift mit 24 Ausgaben im Jahr (§ 7 Abs 1 Z 1), 30 vH Gratis, 10 vH Vereinsmitteilungen, zwei Jahre
regelmäßig, alle Tatsachen erfüllt, Wertungen ja: erfüllt. -/
def beispielZeitung : Druckschrift :=
  { erscheinungen := 24, gratisVH := 30, vereinsVH := 10, monateRegelmaessig := 24, inOesterreich := true,
    oesterreichischerHerausgeber := true, ueberBundesland := true, mediengesetz := true,
    oeffentlichBeteiligt := false, verpflichtung := true, verbreitungWertung := ja, themaWertung := ja,
    erforderlichWertung := ja, ausschlussWertung := nein }

example : voraussetzungen beispielZeitung = Ergebnis.erfuellt := by decide

/-- Grenzen § 7 Abs 1 Z 1: 4 Erscheinungen noch zulässig, 3 nicht; 40 noch, 41 nicht. -/
theorem erscheinungen_grenzen :
    tatsachenOk { beispielZeitung with erscheinungen := 4 } = true ∧
    tatsachenOk { beispielZeitung with erscheinungen := 3 } = false ∧
    tatsachenOk { beispielZeitung with erscheinungen := 40 } = true ∧
    tatsachenOk { beispielZeitung with erscheinungen := 41 } = false := by decide

/-- Grenzen § 7 Abs 1 Z 1 (Gratis, 50 vH) und Z 5 (Vereinsmitteilungen, 20 vH) und Z 7 (zwölf Monate): jeweils der letzte
passende Wert und der erste nicht passende. -/
theorem gratis_verein_monate_grenzen :
    tatsachenOk { beispielZeitung with gratisVH := 50 } = true ∧ tatsachenOk { beispielZeitung with gratisVH := 51 } = false ∧
    tatsachenOk { beispielZeitung with vereinsVH := 20 } = true ∧ tatsachenOk { beispielZeitung with vereinsVH := 21 } = false ∧
    tatsachenOk { beispielZeitung with monateRegelmaessig := 12 } = true ∧
    tatsachenOk { beispielZeitung with monateRegelmaessig := 11 } = false := by decide

/-- Eine offene Wertung bei sonst erfüllten Tatsachen gibt `offen`, nicht `erfuellt`. -/
example : voraussetzungen { beispielZeitung with themaWertung := offen } = Ergebnis.offen := by decide

/-- Eine Wertung `nein` bei Z 8 ergibt `ausgeschlossen`, obwohl die Tatsachen stimmen. Ein Ausschluss nach Abs 2 (`ja`) ebenso. -/
example : voraussetzungen { beispielZeitung with erforderlichWertung := nein } = Ergebnis.ausgeschlossen ∧
    voraussetzungen { beispielZeitung with ausschlussWertung := ja } = Ergebnis.ausgeschlossen := by decide

/-! ## Höchstgrenze des Förderungsbetrags (§ 10 Abs 2 und 4) -/

/-- § 10 Abs 2: Der Förderungsbetrag liegt zwischen 4 vT (0,4 %) und 4 vH (4 %) der Mittel. Kreuzmultiplikation, ohne Rundung. -/
def imRahmen (mittel betrag : Nat) : Bool :=
  decide (mittel * 4 ≤ betrag * 1000) && decide (betrag * 100 ≤ mittel * 4)

/-- Grenzen bei 1 000 000 Cent: Mindestens 4 000 (0,4 %) und höchstens 40 000 (4 %). Eins darunter bzw. darüber nicht. -/
theorem imRahmen_grenzen :
    imRahmen 1000000 4000 = true ∧ imRahmen 1000000 3999 = false ∧
    imRahmen 1000000 40000 = true ∧ imRahmen 1000000 40001 = false := by
  decide

/-- § 10 Abs 4: Übersteigt der Gesamtbetrag die Mittel, wird jeder Betrag anteilig gekürzt (Lesart: abgerundet). Ist die
Summe nicht größer als die Mittel, bleibt der Betrag hier unverändert; die Erhöhung nach Abs 5 ist Ermessen und nicht
gerechnet. -/
def anteiligGekuerzt (betrag mittel gesamt : Nat) : Nat :=
  if mittel < gesamt then betrag * mittel / gesamt else betrag

/-- Beispiel: Gesamtbetrag 2 000 bei Mitteln von 1 000: jeder Betrag halbiert sich; ohne Überschreitung bleibt alles. -/
example : anteiligGekuerzt 1000 1000 2000 = 500 ∧ anteiligGekuerzt 1000 2000 2000 = 1000 := by decide

end AustrianLawLean.PubFG.Foerderung

import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GrundverkehrFrist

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

## Rechtsprechung

Abgefragt (Vwgh, Rechtssätze, 29. Dezember 2026) mit „PubFG 1972;“ (3 Treffer) und „PubFG 1984 Abschn2;“ (1 Treffer); Lvwg,
Vfgh und Justiz ohne Treffer; unter den einzelnen Paragraphen ist nicht gesucht.

* VwGH 11. 10. 2007, 2007/04/0185 (`ECLI:AT:VWGH:2007:2007040185.X02`, Entscheidung und Rechtssätze gelesen): Über die
  Förderung nach Abschnitt I entscheidet die Bundesregierung nicht im Rahmen der Hoheitsverwaltung; Streit über den Anspruch
  gehört nach § 5 vor die ordentlichen Gerichte, und jedem förderungswürdigen Rechtsträger kommt ein Rechtsanspruch zu (zur
  Fassung von 2006).
* Dasselbe Erkenntnis, `ECLI:AT:VWGH:2007:2007040185.X01`: Die Förderung der Zeitschriften nach Abschnitt II ist
  Privatwirtschaftsverwaltung (Hinweis auf VwGH 31. 1. 1974, 0064/74). § 33 Abs 2 AVG gilt dann für das Ansuchen nach § 8
  Abs 1 nicht ohne Weiteres; das Wochenende verschiebt das Ende auch nach Art 5 EuFrÜb (`ansuchenFristgerecht`), und ob die
  Fristenunterbrechung 2020 für dieses Ansuchen gilt, bleibt `offen`.

## Geltungsbeginn

Die Zahlen gelten für die Fassung von 2026. Die heutige Fassung von § 2 gilt seit 1. Jänner 2015 (RIS, `NOR40162272`);
`anteilFuer` gibt für davor `none` zurück, die Auszahlungstermine davor `offen`. Ob § 2 Abs 2 (46, 24, 30 vH) in den
früheren Fassungen gleich lautete, ist nicht geprüft. Das Spendenverbot des § 5a gilt seit 1. Jänner 2023 (§ 12 Abs 15);
`darfAnnehmen` gibt für frühere Tage `none`. § 7 Abs 3 lautet seit 1. Juli 2024 neu (§ 12 Abs 16); bis 30. Juni 2024
(`NOR40162277`, seit 1. Mai 2014) schloss er auch Druckschriften aus, die von einer Gebietskörperschaft eine andere
Förderung erhalten; Abs 1 und 2 lauteten gleich (`voraussetzungenFuer`; vor dem 1. Mai 2014 `offen`). § 8 Abs 1 wird ab
2007 gerechnet (Fassung `NOR40079563` seit 2006). § 12 Abs 11 hat ein Jahr als Argument (`abzugJahr`). Für § 4 Abs 3
zählt das Jahr der Gewährung, nicht das Jahr der Feststellung.

## Fristenden

Der Text sagt nichts zum Wochenende. Beim Ansuchen (§ 8 Abs 1) rückt ein letzter Tag am Samstag, Sonntag oder Feiertag auf
den nächsten Werktag (§ 33 Abs 2 AVG oder Art 5 EuFrÜb, beide verschieben; `Grundlagen.GrundverkehrFrist.antragsfrist`, das
auch die Fristunterbrechung des Frühjahrs 2020 als offene Lesart führt). Bei der Auszahlung, der Verjährung und der
Rückerstattung ist offen, ob das Ende rückt: bis zum rechnerischen Tag `ja`, nach dem nächsten Werktag `nein`, dazwischen
`offen`.

## Befunde

* `anteile_hoechstens_mittel`: Die drei Anteile des § 2 Abs 2 ergeben zusammen nie mehr als die Mittel. Beim Abrunden auf ganze
  Cent bleibt oft ein Rest; bei Vielfachen von 100 Cent geht die Summe genau auf (`anteile_gleich_bei_hundert`), bei 50 Cent
  ebenfalls (23 + 12 + 15).
* `ruecklage_grenzen`: Die jährliche Zuführung zu einer Rücklage ist höchstens 5 vH der Mittel des Jahres. Der Satz über das
  Drittel steht im Text beim Bestand der Abfertigungs-Rücklage; das Modell rechnet ihn als Bestand (Lesart).
* `rueckforderung_grenze_pubfg`: Die Verjährungsfrist des § 4 Abs 3 endet rechnerisch mit dem 31. Dezember des fünften Jahres nach der
  Gewährung; fällt dieser Tag auf ein Wochenende, ist bis zum nächsten Werktag `offen`.
  Die Lesart, dass dieses Jahr noch erfasst ist, steht im Docstring. Nach Ablauf steht ein Nein nur fest, wenn feststeht,
  dass keine Verlängerung, Unterbrechung oder Hemmung nach § 209 BAO vorliegt (Eingabe); sonst ist es offen.
* `abzugJahr`: Der Abzug des § 12 Abs 11 kann eine Gesamtsumme unter null verlangen; das Modell gibt dann `none` zurück
  und nicht 0 („nicht angegeben“ ist nicht „nichts zu zahlen“).

## Nicht modelliert

* § 1 Abs 1 Z 1, Z 2, Z 4, Z 5 (Gemeinnützigkeit, Satzung, BAO §§ 34 bis 47, Wirtschaftsprüfer): Tatsachen ohne Rechenregel.
* § 1 Abs 1 Z 3 (Bezeichnung durch eine Partei mit mindestens fünf Abgeordneten): nur die Zahl wird geprüft, siehe
  `bezeichnungMoeglich`; der Antrag und die Feststellung nach § 3 Abs 1 bleiben Sache der Bundesregierung.
* § 2 Abs 3 Satz 1 in den Jahren 1973 bis 1978 und 2013 bis 2018 (Anschaffung von Liegenschaften, Übergangsregeln § 12 Abs 1 und 10).
* § 2 Abs 4 Satz 2 (nicht verbrauchte Mittel für internationale Bildungsarbeit dürfen auch für staatsbürgerliche
  Bildungsarbeit verwendet werden) und der Verwaltungsaufwand im Einzelnen.
* § 3 Abs 2 bis 5 (Beirat, Geschäftsordnung), § 4 Abs 1 (Bericht an den Rechnungshof), § 4 Abs 2 (gesonderte Verrechnung
  fremder Mittel), § 4 Abs 3 Satz 2 bis 4 (Rückforderung und Anhörung), § 5 (Zuständigkeit der Gerichte).
* § 5a Abs 3 Z 1 bis 5, 7 und 8 (Ausnahmen für Mitgliedsbeiträge, Klubmittel, Kooperationen): Tatsachen, als eine Eingabe
  `anderAusnahme` übernommen. § 5a Abs 4 Satz 2 (Weiterleitung, wenn die Rückerstattung nicht möglich ist): nicht
  gerechnet; die Vier-Monats-Frist des Satzes 1 ist `rueckerstattungRechtzeitig`.
* § 7 Abs 2 und 2a (Ausschluss wegen Aufrufen zum gewaltsamen Kampf, Gutachten der Beirats): als Wertung `ausschluss` übernommen.
* § 7 Abs 3 (Beteiligung von Gebietskörperschaften) ist als Tatsache übernommen; die Ausnahme für gesetzlich anerkannte Kirchen
  ist nicht modelliert.
* § 7 Abs 5 ist als Eingabe `verurteilung` erfasst; Abs 6 (Rückforderung bei Entfall): nicht modelliert.
* Fassungen: `imRahmen` (§ 10 Abs 2, `NOR40048071`, seit 1. Jänner 2004) hat kein Datum und gilt für frühere Jahre nicht.
* § 8 Abs 2 (Verteilung durch die KommAustria) und § 10 Abs 1 und 2 (Gutachten, Festsetzung im Einzelfall): die Höhe nach
  Umfang, Auflage und Lage ist eine Wertung; die Grenzen von § 10 Abs 2 sind geprüft (`imRahmen`).
* § 10 Abs 5 (Erhöhung bei überschüssigen Mitteln): Ermessen, nicht gerechnet.
* § 12 Abs 1 bis 10 (Übergangsregeln 1973 bis 2018) außer § 12 Abs 11.
* Frühjahr 2020: Die Auszahlungstermine des § 2 Abs 5 sind Leistungspflichten des Bundes, keine Verfahrensfristen. Bei der
  Verjährung des § 4 Abs 3 ist die Hemmung nach § 2 1. COVID-19-JuBG eine offene Lesart (`rueckforderungNochMoeglich`).
* § 2 Abs 2: kein Betrag je Einrichtung für die internationale Bildungsarbeit. § 2 Abs 3 Satz 1 (keine Anlage in
  Liegenschaften) und § 4 Abs 1 (Förderung „nur dann“, wenn bis 31. März berichtet wird) sind nicht gerechnet. Zahlen in den
  Organisationsvorschriften (§§ 3 und 9) sind nicht gerechnet.

## Stellen ohne Rechenregel

@nicht-modelliert 10000784/p1/abs2: Gemeinnützigkeit und Satzung: Tatsachen
@nicht-modelliert 10000784/p1/abs3: Gemeinnützigkeit und Satzung: Tatsachen
@nicht-modelliert 10000784/p10/abs1: Höhe im Einzelfall: Wertung und Ermessen
@nicht-modelliert 10000784/p10/abs3: Höhe im Einzelfall: Wertung und Ermessen
@nicht-modelliert 10000784/p10/abs5: Höhe im Einzelfall: Wertung und Ermessen
@nicht-modelliert 10000784/p10/abs6: Höhe im Einzelfall: Wertung und Ermessen
@nicht-modelliert 10000784/p12/abs1: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 10000784/p12/abs2: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 10000784/p12/abs3: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 10000784/p12/abs4: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 10000784/p12/abs5: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 10000784/p12/abs6: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 10000784/p12/abs7: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 10000784/p12/abs8: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 10000784/p12/abs9: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 10000784/p12/abs10: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 10000784/p12/abs12: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 10000784/p12/abs13: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 10000784/p12/abs14: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 10000784/p12/abs15: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 10000784/p12/abs16: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 10000784/p2/abs1: Grundsatz der Förderung; gerechnet werden die Anteile und Grenzen
@nicht-modelliert 10000784/p3/abs1: Organisation und Zuständigkeit, keine Rechenregel
@nicht-modelliert 10000784/p3/abs2: Organisation und Zuständigkeit, keine Rechenregel
@nicht-modelliert 10000784/p3/abs3: Organisation und Zuständigkeit, keine Rechenregel
@nicht-modelliert 10000784/p3/abs4: Organisation und Zuständigkeit, keine Rechenregel
@nicht-modelliert 10000784/p3/abs5: Organisation und Zuständigkeit, keine Rechenregel
@nicht-modelliert 10000784/p4/abs1: Bericht und gesonderte Verrechnung
@nicht-modelliert 10000784/p4/abs2: Bericht und gesonderte Verrechnung
@nicht-modelliert 10000784/p5/t1: Zuständigkeit der Gerichte
@nicht-modelliert 10000784/p5a/abs3: Ausnahmen vom Spendenbegriff: als Eingabe übernommen
@nicht-modelliert 10000784/p7/abs2: Ausschluss und Beteiligung: als Eingaben übernommen oder Rückforderung
@nicht-modelliert 10000784/p7/abs2a: Ausschluss und Beteiligung: als Eingaben übernommen oder Rückforderung
@nicht-modelliert 10000784/p7/abs3: Ausschluss und Beteiligung: als Eingaben übernommen oder Rückforderung
@nicht-modelliert 10000784/p7/abs4: Ausschluss und Beteiligung: als Eingaben übernommen oder Rückforderung
@nicht-modelliert 10000784/p7/abs6: Ausschluss und Beteiligung: als Eingaben übernommen oder Rückforderung
@nicht-modelliert 10000784/p8/abs2: Verteilung durch die KommAustria
-/
-- Modultabelle: §§ 1 bis 5a, 7, 8, 10 und 12 Abs 11 PubFG | `anteile_hoechstens_mittel`, `ruecklage_grenzen`, `auszahlung_grenzen_pubfg`, `rueckforderung_grenze_pubfg`, `voraussetzungen`

namespace AustrianLawLean.PubFG.Foerderung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist)

/-! ## Abschnitt I: Förderung der staatsbürgerlichen Bildungsarbeit der Parteien -/

/-- Vomhundertsatz `vh` von `mittel` (in Cent), abgerundet. Lesart: der Gesetzestext sagt nichts zum Runden. -/
def anteil (vh mittel : Nat) : Nat := mittel * vh / 100

/-- § 2 Abs 2: Grundbetrag 46 vH der Mittel.
@key 10000784/p2/abs2/satz1 -/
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
werden; `none`, wenn die Gesamtzahl null ist oder der Rechtsträger mehr Sitze hätte als alle zusammen. -/
def zusatzJeTraeger (mittel sitzeTraeger sitzeGesamt : Nat) : Option Nat :=
  if sitzeTraeger < 5 ∨ sitzeGesamt < sitzeTraeger then none else some (zusatzAnteil mittel * sitzeTraeger / sitzeGesamt)

/-- § 1 Abs 1 Z 3: Der Rechtsträger muss von einer Partei mit mindestens fünf Abgeordneten (Klubstärke) bezeichnet sein.
@key 10000784/p1/abs1/z3 -/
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

/-- Beispiel: Zusatzbetrag, ein Rechtsträger für eine Partei mit 5 von insgesamt 8 Abgeordneten; unter fünf Abgeordneten (§ 1 Abs 1
Z 3, keine Bezeichnung möglich) und bei unmöglichen Zahlen `none`. -/
example : zusatzJeTraeger 100000000 5 8 = some 15000000 ∧ zusatzJeTraeger 100000000 4 8 = none ∧
    zusatzJeTraeger 100000000 9 8 = none := by decide

/-- § 1 Abs 1 Z 3 (Klubstärke): genau fünf Abgeordnete reichen. Grenzwerte: vier genügt nicht, fünf genügt. -/
theorem klubstaerke_grenze : bezeichnungMoeglich 4 = false ∧ bezeichnungMoeglich 5 = true := by decide

/-! ## Rücklagen und Verwaltung (§ 2 Abs 3 und 4) -/

/-- § 2 Abs 3 Satz 2 und 4: Eine Rücklage für Vermögen oder Abfertigungen bleibt bei höchstens 5 vH der Mittel des Jahres.
@key 10000784/p2/abs3/satz2 -/
def ruecklageHoechstens5 (zugewendet rl : Nat) : Bool := decide (rl * 100 ≤ zugewendet * 5)

/-- § 2 Abs 3 Satz 5: Die Rücklage für Abfertigungen (Bestand `bestand`) darf ein Drittel der im Jahr zugewendeten Mittel
`zugewendet` nicht übersteigen. Lesart: Bestand, nicht die Zuführung des Jahres.
@key 10000784/p2/abs3/satz3, 10000784/p2/abs3/satz4 -/
def abfertigungsRuecklageHoechstens13 (zugewendet bestand : Nat) : Bool := decide (bestand * 3 ≤ zugewendet)

/-- Grenzwerte: 5 von 100 Cent geht noch, 6 nicht; ein Drittel von 300 Cent (100) geht noch, 101 nicht. -/
theorem ruecklage_grenzen :
    ruecklageHoechstens5 100 5 = true ∧ ruecklageHoechstens5 100 6 = false ∧
    abfertigungsRuecklageHoechstens13 300 100 = true ∧ abfertigungsRuecklageHoechstens13 300 101 = false := by
  decide

/-- § 2 Abs 4 Satz 1: Verwaltungsaufwand bis 15 vH der Mittel für internationale Bildungsarbeit.
@key 10000784/p2/abs4/satz1 -/
def verwaltungHoechstens15 (intlMittel verwaltung : Nat) : Bool := decide (verwaltung * 100 ≤ intlMittel * 15)

/-- § 2 Abs 4 Satz 3: Projekte mit Kosten von mehr als 10 vH der **gesamten** zusätzlichen Mittel für internationale
Bildungsarbeit (`intlGesamt`, aller Rechtsträger zusammen) müssen vorher vom Beirat begutachtet werden. Bei genau 10 vH ist
keine Begutachtung nötig. -/
def beiratBegutachtungNoetig (intlGesamt projektKosten : Nat) : Bool := decide (projektKosten * 100 > intlGesamt * 10)

/-- Grenzen: 15 vH von 1 000 Cent sind 150; 151 Cent Verwaltung sind zu viel. 10 vH von 1 000 sind 100: genau 100 braucht keine
Begutachtung, 101 schon. -/
theorem verwaltung_grenzen :
    verwaltungHoechstens15 1000 150 = true ∧ verwaltungHoechstens15 1000 151 = false ∧
    beiratBegutachtungNoetig 1000 100 = false ∧ beiratBegutachtungNoetig 1000 101 = true := by
  decide

/-! ## Auszahlung und Fristen (§ 2 Abs 5, § 12 Abs 11) -/

/-- § 2 Abs 5 Satz 1: Ist der Grundbetrag des Jahres `jahr` am Tag `tag` rechtzeitig ausgezahlt (bis zum 15. Februar)?
Fällt der 15. Februar auf ein Wochenende, ist bis zum nächsten Werktag `offen`; vor 2015 (frühere Fassung) `offen`.
@key 10000784/p2/abs5 -/
def grundbetragRechtzeitig (jahr : Nat) (tag : Datum) : Wertung :=
  if jahr < 2015 then offen else rechtzeitigMitOderOhneVerschiebung ⟨jahr, 2, 15⟩ tag

/-- § 2 Abs 5 Satz 1: Zusatzbetrag und Betrag für internationale Bildungsarbeit bis zum 1. Juli, sonst wie oben. -/
def zusatzRechtzeitig (jahr : Nat) (tag : Datum) : Wertung :=
  if jahr < 2015 then offen else rechtzeitigMitOderOhneVerschiebung ⟨jahr, 7, 1⟩ tag

/-- Grenzen 2026: Der 15. Februar 2026 ist ein Sonntag (bis dahin `ja`, am Montag `offen`, ab Dienstag `nein`); der 1. Juli
2026 ist ein Mittwoch. -/
theorem auszahlung_grenzen_pubfg :
    grundbetragRechtzeitig 2026 ⟨2026, 2, 15⟩ = ja ∧ grundbetragRechtzeitig 2026 ⟨2026, 2, 16⟩ = offen ∧
    grundbetragRechtzeitig 2026 ⟨2026, 2, 17⟩ = nein ∧
    zusatzRechtzeitig 2026 ⟨2026, 7, 1⟩ = ja ∧ zusatzRechtzeitig 2026 ⟨2026, 7, 2⟩ = nein := by
  decide +kernel

/-- § 12 Abs 11: Im Jahr 2014 wird die Gesamtsumme um 1 250 000 Euro (125 000 000 Cent) verringert. Ist die Summe kleiner,
gibt es kein Ergebnis (`none`), nicht 0. In anderen Jahren bleibt die Summe unverändert.
@key 10000784/p12/abs11 -/
def abzugJahr (jahr summe : Nat) : Option Nat :=
  if jahr = 2014 then (if summe < 125000000 then none else some (summe - 125000000)) else some summe

/-- Beispiel: 2014 mit 200 000 000 Cent bleiben 75 000 000; 2015 bleibt alles; unter 1 250 000 Euro kein Ergebnis. -/
example : abzugJahr 2014 200000000 = some 75000000 ∧ abzugJahr 2015 200000000 = some 200000000 ∧
    abzugJahr 2014 100000000 = none := by decide

/-! ## Rückforderung und Spenden (§ 4 Abs 3, § 5a) -/

/-- § 4 Abs 3 Satz 5 und 6: Das Recht, Förderungsmittel zurückzuverlangen, verjährt in fünf Jahren; die Verjährung beginnt mit
Ablauf des Jahres der Gewährung. Lesart: Der Lauf endet rechnerisch mit dem 31. Dezember des fünften Jahres nach dem
Gewährungsjahr, also ist das fünfte Jahr noch erfasst (die Gegenlesart mit dem vierten Jahr ist nicht gewählt); auf einem
Wochenende ist bis zum nächsten Werktag `offen`. Frühjahr 2020 (§ 2 1. COVID-19-JuBG, Ansprüche vor Gericht, § 5 PubFG):
Reicht die Frist in den Zeitraum 22. März bis 30. April 2020 (Gewährung 2015 bis 2019), kommen nach der Lesart bis zu 40 Tage
dazu (bis 9. Februar des sechsten Jahres); ob die Hemmung diesen Anspruch trifft, ist nicht entschieden, daher dort `offen`
statt `nein`. Satz 7: Auf Unterbrechung und Hemmung ist § 209 BAO sinngemäß anzuwenden (nach außen erkennbare Amtshandlungen
verlängern die Frist). `keineVerlaengerung` ist `ja`, wenn feststeht, dass keine Verlängerung, Unterbrechung oder Hemmung
vorliegt; nur dann ist `nein` möglich, sonst `offen`. `none`: Rückforderung vor dem Jahr der Gewährung.
@key 10000784/p4/abs3/satz5, 10000784/p4/abs3/satz6 -/
def rueckforderungNochMoeglich (gewaehrtJahr : Nat) (heute : Datum) (keineVerlaengerung : Wertung) : Option Wertung :=
  if heute.jahr < gewaehrtJahr then none
  else
    let abgelaufen : Wertung := if keineVerlaengerung = ja then nein else offen
    let ohne := rechtzeitigMitOderOhneVerschiebung ⟨gewaehrtJahr + 5, 12, 31⟩ heute
    if ohne = ja then some ja
    else if 2015 ≤ gewaehrtJahr ∧ gewaehrtJahr ≤ 2019 then
      if rechtzeitigMitOderOhneVerschiebung ⟨gewaehrtJahr + 6, 2, 9⟩ heute = nein then some abgelaufen else some offen
    else if ohne = nein then some abgelaufen else some ohne

/-- § 4 Abs 3 Satz 4: Verzinsung 2 vH über der Bankrate. Eingabe in hundertstel Prozent (Bankrate 3,50 % = 350).
@key 10000784/p4/abs3/satz4 -/
def rueckzahlungsZinssatz (bankrateHundertstel : Nat) : Nat := bankrateHundertstel + 200

/-- Beispiel: Bankrate 3,50 % ergibt 5,50 %. -/
example : rueckzahlungsZinssatz 350 = 550 := by decide

/-- Grenzen: nach einer Gewährung 2019 am 31. Dezember 2024 noch möglich; wegen des Frühjahrs 2020 am 1. Jänner und am
10. Februar 2025 `offen`, am 11. Februar `nein`. Nach einer Gewährung 2014 (Ende vor dem Frühjahr 2020) am 1. Jänner 2020 `nein`.
Nach einer Gewährung 2023 endet die Frist rechnerisch am Sonntag, 31. Dezember 2028: am 2. Jänner 2029 `offen`, am 3. Jänner
`nein`. Vor dem Gewährungsjahr `none`. -/
theorem rueckforderung_grenze_pubfg :
    rueckforderungNochMoeglich 2019 ⟨2024, 12, 31⟩ .ja = some ja ∧ rueckforderungNochMoeglich 2019 ⟨2025, 1, 1⟩ .ja = some offen ∧
    rueckforderungNochMoeglich 2019 ⟨2025, 2, 10⟩ .ja = some offen ∧ rueckforderungNochMoeglich 2019 ⟨2025, 2, 11⟩ .ja = some nein ∧
    rueckforderungNochMoeglich 2014 ⟨2020, 1, 1⟩ .ja = some nein ∧
    rueckforderungNochMoeglich 2023 ⟨2029, 1, 2⟩ .ja = some offen ∧ rueckforderungNochMoeglich 2023 ⟨2029, 1, 3⟩ .ja = some nein ∧
    rueckforderungNochMoeglich 2023 ⟨2022, 6, 1⟩ .ja = none ∧
    rueckforderungNochMoeglich 2019 ⟨2025, 2, 11⟩ .offen = some offen ∧
    rueckforderungNochMoeglich 2014 ⟨2020, 1, 1⟩ .nein = some offen := by
  decide +kernel

/-- Zuwendung an einen geförderten Rechtsträger: Wert in Cent, ob eine Gegenleistung fehlt (Tatsache) und ob
eine andere Ausnahme des § 5a Abs 3 greift (Z 1 bis 5, 7 und 8; Tatsache). -/
structure Zuwendung where
  wertCent : Nat
  ohneGegenleistung : Bool
  anderAusnahme : Bool

/-- § 5a Abs 2 und 3: eine Spende ist eine Zuwendung ohne Gegenleistung, die nicht unter eine Ausnahme fällt. Die Ausnahme
des § 5a Abs 3 Z 6 gilt für Einzelzuwendungen bis 150 Euro. Lesart: Die Grenze gilt je Einzelzuwendung; eine Summe mehrerer
Zuwendungen ist im Text nicht geregelt und wird hier nicht zusammengerechnet.
@key 10000784/p5a/abs2 -/
def istSpende (z : Zuwendung) : Bool :=
  z.ohneGegenleistung && !z.anderAusnahme && decide (15000 < z.wertCent)

/-- § 5a Abs 1: Ein geförderter Rechtsträger darf keine Spende annehmen. Für einen nicht geförderten schweigt der Text:
dann gibt es kein Ergebnis (`none`), nicht `true`.
@key 10000784/p5a/abs1 -/
def darfAnnehmen (erhalten : Datum) (gefoerdert : Bool) (z : Zuwendung) : Option Bool :=
  if Datum.lt erhalten ⟨2023, 1, 1⟩ then none
  else if gefoerdert then some (!istSpende z) else none

/-- § 5a Abs 4 Satz 1: „Spenden sind spätestens vier Monate nach Erhalt dem Spender rückzuerstatten.“ Ist die Rückerstattung
am Tag `tag` rechtzeitig? Auf einem freien Tag offen bis zum nächsten Werktag (Lesart mit den freien Tagen des § 33 Abs 2
AVG, also auch 24. Dezember und Karfreitag). `none` vor dem 1. Jänner 2023 und für eine Rückerstattung vor dem Erhalt.
@key 10000784/p5a/abs4/satz1 -/
def rueckerstattungRechtzeitig (erhalten tag : Datum) : Option Wertung :=
  if Datum.lt erhalten ⟨2023, 1, 1⟩ || Datum.lt tag erhalten then none
  else some (rechtzeitigMitOderOhneVerschiebung (erhalten.plusMonate 4) tag)

/-- Grenzen: am 3. März 2026 erhalten, enden vier Monate am Freitag, 3. Juli 2026; am 4. März erhalten, am Samstag, 4. Juli
(bis Montag, 6. Juli, `offen`). -/
theorem rueckerstattung_grenze :
    rueckerstattungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 7, 3⟩ = some ja ∧
    rueckerstattungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 7, 4⟩ = some nein ∧
    rueckerstattungRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 7, 6⟩ = some offen ∧
    rueckerstattungRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 7, 7⟩ = some nein ∧
    rueckerstattungRechtzeitig ⟨2022, 3, 3⟩ ⟨2022, 4, 3⟩ = none ∧
    rueckerstattungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ = none := by
  decide +kernel

/-- Beispiel: 150 Euro (15 000 Cent) ohne Gegenleistung sind keine Spende, 150,01 Euro schon. -/
example : istSpende ⟨15000, true, false⟩ = false ∧ istSpende ⟨15001, true, false⟩ = true := by decide

/-- Beispiel: Eine Zuwendung von 1 000 Euro mit Gegenleistung ist keine Spende. Ohne Gegenleistung ist sie eine Spende: ein
geförderter Rechtsträger darf sie seit 2023 nicht annehmen; für einen nicht geförderten und für die Zeit davor `none`. -/
example : istSpende ⟨100000, false, false⟩ = false ∧ darfAnnehmen ⟨2026, 3, 3⟩ true ⟨100000, true, false⟩ = some false ∧
    darfAnnehmen ⟨2026, 3, 3⟩ false ⟨100000, true, false⟩ = none ∧
    darfAnnehmen ⟨2022, 12, 31⟩ true ⟨100000, true, false⟩ = none := by decide

/-! ## Publizistikförderung: Voraussetzungen des § 7 und Ansuchen (§ 8 Abs 1) -/

/-- Tatsachen zu einer periodischen Druckschrift für § 7 Abs 1 und 3. Alle Zahlen sind natürliche Zahlen; Prozentwerte in vH. -/
structure Druckschrift where
  /-- § 7 Abs 1 Z 1: Anzahl der Erscheinungen im Jahr. -/
  erscheinungen : Nat
  /-- § 7 Abs 1 Z 1: Anteil der Gratisabgabe an der Auflage (ganze vH, Bruchteile aufgerundet: 50,4 vH sind mehr als 50). -/
  gratisVH : Nat
  /-- § 7 Abs 1 Z 5: Anteil der Vereins- oder Organisationsmitteilungen am redaktionellen Umfang (ganze vH, aufgerundet). -/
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
  /-- § 7 Abs 3 Z 2 in der Fassung bis 30. Juni 2024: Die Druckschrift erhält von einer Gebietskörperschaft eine andere
  Förderung. Für Stichtage ab 1. Juli 2024 ohne Wirkung. -/
  andereGebietsfoerderung : Bool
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
  /-- § 7 Abs 5: rechtskräftige Verurteilung wegen einer Tat nach § 283 StGB oder dem Verbotsgesetz, verwirklicht in der
  Druckschrift, im Kalenderjahr, für das gefördert werden soll. -/
  verurteilung : AustrianLawLean.Grundlagen.Wertung.Wertung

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

/-- § 7 Abs 1, 2 und 5 (eine rechtskräftige Verurteilung lässt die Förderungswürdigkeit für das Jahr entfallen):
Feststehende Tatsachen schlagen offene Wertungen. Fehlt eine Tatsache, ist das Ergebnis
`ausgeschlossen`, auch wenn eine Wertung offen ist. Sonst entscheidet die Kleene-Verknüpfung der fünf Wertungen.
@key 10000784/p7/abs1, 10000784/p7/abs5 -/
def voraussetzungen (d : Druckschrift) : Ergebnis :=
  if tatsachenOk d = false then Ergebnis.ausgeschlossen
  else match und d.themaWertung (und d.verbreitungWertung (und d.erforderlichWertung
      (und (nicht d.ausschlussWertung) (nicht d.verurteilung)))) with
    | ja => Ergebnis.erfuellt
    | nein => Ergebnis.ausgeschlossen
    | offen => Ergebnis.offen

/-- Satz: Fehlt eine Tatsache, ist das Ergebnis ausgeschlossen, egal wie die Wertungen ausfallen. -/
theorem feststehend_schlaegt_offen_pubfg (d : Druckschrift) (h : tatsachenOk d = false) :
    voraussetzungen d = Ergebnis.ausgeschlossen := by
  unfold voraussetzungen
  simp [h]

/-- Die Voraussetzungen zum Stichtag `stichtag` (Tag der Gewährung, Lesart): ab 1. Juli 2024 die heutige Fassung; vom
1. Mai 2014 bis 30. Juni 2024 schloss auch eine andere Förderung einer Gebietskörperschaft aus; davor `offen`. -/
def voraussetzungenFuer (stichtag : Datum) (d : Druckschrift) : Ergebnis :=
  if Datum.lt stichtag ⟨2014, 5, 1⟩ then Ergebnis.offen
  else if Datum.lt stichtag ⟨2024, 7, 1⟩ && d.andereGebietsfoerderung then Ergebnis.ausgeschlossen
  else voraussetzungen d

/-- § 8 Abs 1: Ansuchen innerhalb der ersten drei Monate eines Kalenderjahres (Monat 1 bis 3).
@key 10000784/p8/abs1/satz1 -/
def ansuchenFristgerecht (jahr : Nat) (tag : Datum) : Wertung :=
  if jahr < 2007 then offen
  else if Datum.lt tag ⟨jahr, 1, 1⟩ then nein
  else antragsfrist ⟨jahr, 1, 1⟩ ⟨jahr, 3, 31⟩ tag

/-- Grenzen: 2026 ist der 31. März ein Dienstag. 2024 war er ein Sonntag und der 1. April Ostermontag: bis 2. April `ja`,
am 3. April `nein`. 2020 liegt das Ende im Frühjahr mit unterbrochenen Fristen (`offen`). Ein Ansuchen vom Vorjahr gilt nicht. -/
theorem ansuchen_grenzen :
    ansuchenFristgerecht 2026 ⟨2026, 3, 31⟩ = ja ∧ ansuchenFristgerecht 2026 ⟨2026, 4, 1⟩ = nein ∧
    ansuchenFristgerecht 2024 ⟨2024, 4, 2⟩ = ja ∧ ansuchenFristgerecht 2024 ⟨2024, 4, 3⟩ = nein ∧
    ansuchenFristgerecht 2020 ⟨2020, 4, 15⟩ = offen ∧ ansuchenFristgerecht 2026 ⟨2025, 12, 31⟩ = nein := by
  decide +kernel

/-- Beispiel: eine Zeitschrift mit 24 Ausgaben im Jahr (§ 7 Abs 1 Z 1), 30 vH Gratis, 10 vH Vereinsmitteilungen, zwei Jahre
regelmäßig, alle Tatsachen erfüllt, Wertungen ja: erfüllt. -/
def beispielZeitung : Druckschrift :=
  { erscheinungen := 24, gratisVH := 30, vereinsVH := 10, monateRegelmaessig := 24, inOesterreich := true,
    oesterreichischerHerausgeber := true, ueberBundesland := true, mediengesetz := true,
    oeffentlichBeteiligt := false, andereGebietsfoerderung := false, verpflichtung := true, verbreitungWertung := ja, themaWertung := ja,
    erforderlichWertung := ja, ausschlussWertung := nein, verurteilung := nein }

/-- Rechtskräftige Verurteilung: die Zeitschrift ist im Jahr der Verurteilung nicht förderwürdig; unbekannt ist offen. -/
example : voraussetzungen { beispielZeitung with verurteilung := ja } = Ergebnis.ausgeschlossen ∧
    voraussetzungen { beispielZeitung with verurteilung := offen } = Ergebnis.offen := by decide

example : voraussetzungen beispielZeitung = Ergebnis.erfuellt := by decide

/-- Dieselbe Zeitschrift mit einer anderen Förderung eines Landes: bis 30. Juni 2024 ausgeschlossen, ab 1. Juli erfüllt. -/
example : voraussetzungenFuer ⟨2024, 6, 30⟩ { beispielZeitung with andereGebietsfoerderung := true } = Ergebnis.ausgeschlossen ∧
    voraussetzungenFuer ⟨2024, 7, 1⟩ { beispielZeitung with andereGebietsfoerderung := true } = Ergebnis.erfuellt ∧
    voraussetzungenFuer ⟨2014, 4, 30⟩ beispielZeitung = Ergebnis.offen := by decide +kernel

/-- Grenzen § 7 Abs 1 Z 1: 4 Erscheinungen noch zulässig, 3 nicht; 40 noch, 41 nicht. -/
theorem erscheinungen_grenzen_pubfg :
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

/-- § 10 Abs 2 (der Betrag vor Kürzung nach Abs 4 und Erhöhung nach Abs 5, § 10 Abs 1): Der Förderungsbetrag liegt zwischen 4 vT (0,4 %) und 4 vH (4 %) der Mittel. Kreuzmultiplikation, ohne Rundung.
@key 10000784/p10/abs2/satz1 -/
def imRahmen (mittel betrag : Nat) : Bool :=
  decide (mittel * 4 ≤ betrag * 1000) && decide (betrag * 100 ≤ mittel * 4)

/-- Grenzen bei 1 000 000 Cent: Mindestens 4 000 (0,4 %) und höchstens 40 000 (4 %). Eins darunter bzw. darüber nicht. -/
theorem imRahmen_grenzen :
    imRahmen 1000000 4000 = true ∧ imRahmen 1000000 3999 = false ∧
    imRahmen 1000000 40000 = true ∧ imRahmen 1000000 40001 = false := by
  decide

/-- § 10 Abs 4: Übersteigt der Gesamtbetrag die Mittel, wird jeder Betrag anteilig gekürzt (Lesart: abgerundet). Ist die
Summe nicht größer als die Mittel, bleibt der Betrag hier unverändert; die Erhöhung nach Abs 5 ist Ermessen und nicht
gerechnet.
@key 10000784/p10/abs4 -/
def anteiligGekuerzt (betrag mittel gesamt : Nat) : Nat :=
  if mittel < gesamt then betrag * mittel / gesamt else betrag

/-- Beispiel: Gesamtbetrag 2 000 bei Mitteln von 1 000: jeder Betrag halbiert sich; ohne Überschreitung bleibt alles. -/
example : anteiligGekuerzt 1000 1000 2000 = 500 ∧ anteiligGekuerzt 1000 2000 2000 = 1000 := by decide

/-- Jahre, deren Frist durch das Frühjahr 2020 lief (2015 bis 2019), und die Jahre daneben: 2014 und 2020 ohne Verlängerung. -/
theorem rueckforderung_jahre_pubfg :
    rueckforderungNochMoeglich 2015 ⟨2020, 12, 31⟩ .ja = some ja ∧ rueckforderungNochMoeglich 2015 ⟨2021, 2, 9⟩ .ja = some offen ∧
    rueckforderungNochMoeglich 2015 ⟨2021, 2, 10⟩ .ja = some nein ∧
    rueckforderungNochMoeglich 2014 ⟨2019, 12, 31⟩ .ja = some ja ∧
    rueckforderungNochMoeglich 2020 ⟨2025, 12, 31⟩ .ja = some ja ∧ rueckforderungNochMoeglich 2020 ⟨2026, 1, 2⟩ .ja = some nein := by decide +kernel

end AustrianLawLean.PubFG.Foerderung

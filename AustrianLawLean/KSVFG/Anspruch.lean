import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ASVG.Pflichtversicherung

/-!
# Künstler-Sozialversicherungsfonds: Anspruch auf Beitragszuschuss (§§ 17, 19 KSVFG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Künstler-Sozialversicherungsfondsgesetz
(K-SVFG), BGBl. I Nr. 131/2000, Gesetzesnummer 20001060. Dokumentnummern: § 2 `NOR40168048`, § 17
`NOR40255001` (ab 1. 1. 2024), § 19 `NOR40168062` (ab 14. 1. 2015), § 20 `NOR40220746`, § 21 `NOR40220747`.
§ 23 `NOR40168065` (ab 14. 1. 2015), § 30 `NOR40271054`. Frühere Fassungen zum Vergleich gelesen: § 19 `NOR40097165`, § 23 `NOR40097169` und `NOR40151966`, § 1 der
Verordnung `NOR40145285`. Vergleichsfassung: § 5 ASVG in der Fassung vom 1. 1. 2016 (`NOR40177275`, historisch) und heute (`NOR40264322`).

Zitate:
* **§ 17 Abs 1 K-SVFG:** „Voraussetzung für die Leistung von Beitragszuschüssen sind: 1. Antrag der Künstlerin/des
  Künstlers; 2. Ausübung einer selbständigen Tätigkeit gemäß § 2, für die gemäß § 20 Abs. 1 der Anspruch auf
  Beitragszuschuss dem Grunde nach festgestellt wurde, und Vorliegen von Einkünften oder Einnahmen aus dieser
  Tätigkeit im Kalenderjahr in der Höhe des für dieses Kalenderjahr geltenden Zwölffachen des Betrages gemäß § 5
  Abs. 2 Z 2 ASVG; 3. Vorliegen der Pflichtversicherung in der Pensionsversicherung gemäß § 2 Abs. 1 Z 4 GSVG auf
  Grund der Tätigkeit gemäß § 2 Abs. 1; 4. die gesamten Einkünfte der Künstlerin/des Künstlers überschreiten im
  Kalenderjahr nicht das 65-fache des für dieses Kalenderjahr geltenden Betrages gemäß § 5 Abs. 2 Z 2 ASVG.“
* **§ 17 Abs 5 K-SVFG:** „In die Mindesteinkünfte oder Mindesteinnahmen gemäß Abs. 1 Z 2 sind einzurechnen: 1. die
  Einkünfte aus unselbständiger künstlerischer Tätigkeit im Sinne des Abs. 1 Z 2, sofern aufgrund dieser Tätigkeit
  keine Beitragszeiten in der gesetzlichen Pensionsversicherung erworben werden oder diese Einkünfte nicht der
  gesetzlichen Pensionsversicherung unterliegen; 2. Stipendien und Preise gemäß § 3 Abs. 3 des
  Kunstförderungsgesetzes, BGBl. Nr. 146/1988, sofern sie als Einkommensersatz für die Künstlerin/den Künstler
  dienen; 3. Einnahmen aus selbständigen künstlerischen Nebentätigkeiten (z. B. Vorbereitungstätigkeiten sowie
  Tätigkeiten, die dazu dienen, künstlerisches Schaffen weiter zu tragen, zu verbreiten oder zugänglich zu machen)
  im Kunstbereich, für den gemäß § 20 Abs. 1 der Anspruch auf Beitragszuschuss dem Grunde nach festgestellt wurde,
  bis zur Hälfte des Betrages gemäß Abs. 1 Z 2.“
* **§ 17 Abs 6 K-SVFG:** „In Kalenderjahren, in denen für ein Kind der Künstlerin/des Künstlers Anspruch auf
  Familienbeihilfe nach dem Familienlastenausgleichsgesetz 1967, BGBl. Nr. 376, besteht, erhöht sich die Obergrenze
  für die Einkünfte gemäß Abs. 1 Z 4 um das Sechsfache des jeweils geltenden Betrages gemäß § 5 Abs. 2 Z 2 ASVG für
  jedes anspruchsbegründende Kind.“
* **§ 17 Abs 7 K-SVFG:** „Die Voraussetzung gemäß Abs. 1 Z 2 wird auch erfüllt, wenn – beginnend mit dem
  Kalenderjahr, für das erstmals der Zuschuss gebührte – im Durchschnitt in drei aufeinanderfolgenden
  Kalenderjahren die Mindesteinkünfte (Mindesteinnahmen) erreicht wurden. Nach Ablauf eines solchen dreijährigen
  Durchrechnungszeitraumes beginnt mit nächstfolgendem Kalenderjahr, in dem der Zuschuss gebührt, der neue
  dreijährige Durchrechnungszeitraum.“
* **§ 17 Abs 8 K-SVFG:** „In den ersten fünf Kalenderjahren, in denen die Mindesteinkünfte (Mindesteinnahmen) gemäß
  Abs. 1 Z 2 in Verbindung mit Abs. 5 und 7 nicht erreicht wurden, entfällt die Anspruchsvoraussetzung der
  Mindesteinkünfte (Mindesteinnahmen). Zusätzlich entfällt diese Anspruchsvoraussetzung für die Kalenderjahre 2020,
  2021 und 2022.“
* **§ 17 Abs 9 K-SVFG:** „Wird die selbständige künstlerische Tätigkeit während des Kalenderjahres begonnen oder
  beendet, reduziert sich die Untergrenze der Einkünfte (Einnahmen) entsprechend.“
* **§ 19 Abs 1 K-SVFG:** „Der Anspruch auf Beitragszuschuss besteht bei Vorliegen der Voraussetzungen auch für in
  der Vergangenheit liegende Zeiträume, die in den vier, dem Kalenderjahr der Antragstellung gemäß § 17 Abs. 1 Z 1
  vorangegangenen Kalenderjahren, liegen. Dies gilt jedoch nicht für vor dem 1. Jänner 2001 liegende Zeiträume.“
* **§ 19 Abs 2 K-SVFG:** „Wird das Bestehen der Pflichtversicherung in der gesetzlichen Pensionsversicherung nach dem
  GSVG für in der Vergangenheit liegende Zeiträume festgestellt, so besteht bei Vorliegen der Voraussetzungen auch
  für diese Zeiträume ein Anspruch auf Beitragszuschuss. Voraussetzung hiefür ist, dass die/der Betroffene innerhalb
  von sechs Monaten nach rechtskräftiger Feststellung der Pflichtversicherung einen entsprechenden Antrag auf
  Beitragszuschuss stellt. Weiters darf die Annahme des Nichtbestehens einer Pflichtversicherung nicht darauf
  zurückzuführen sein, dass die/der Betroffene gesetzliche Meldepflichten verletzt oder unwahre oder unvollständige
  Angaben über ihre/seine Einkünfte (Einnahmen) gemacht hat. Abs. 1 letzter Satz ist anzuwenden.“
* **§ 30 Abs 8 K-SVFG (Sätze 1 und 2):** „§ 17 in der Fassung des Bundesgesetzes BGBl. I Nr. 15/2015 tritt mit 1. Jänner 2014 in Kraft und gilt für die Kalenderjahre
  ab 2014. Abweichend davon gilt § 17 Abs. 8 in dieser Fassung für Zeiträume vor dem 1. Jänner 2014, in denen die Mindesteinkünfte gemäß § 17 Abs. 1 Z 2
  in der Fassung zum 31. Dezember 2013 nicht erreicht und die hiefür erhaltenen Zuschüsse dem Fonds noch nicht zurückgezahlt wurden, wobei § 23 Abs. 4
  Z 2 in der Fassung zum 31. Dezember 2013 auf diese Fälle anzuwenden ist.“
* **§ 23 Abs 7 K-SVFG:** „Der Rückforderungsanspruch verjährt innerhalb von fünf Jahren ab dessen Feststellung durch den Fonds. Die Verjährung ist
  gehemmt, solange ein Verfahren vor dem Bundesverwaltungsgericht oder den Gerichtshöfen des öffentlichen Rechtes über das Bestehen der
  Rückzahlungsverpflichtung anhängig ist.“
* **§ 20 Abs 1 K-SVFG (Satz 1):** „Über das Vorliegen der Voraussetzungen gemäß § 2 Abs. 1 stellt der Fonds mit
  Bescheid das Bestehen des Anspruchs auf Beitragszuschuss dem Grunde nach fest.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen im RIS am 13. 12. 2026 in den Rechtssätzen (VwGH `K-SVFG §17`, `KSVFG`, voller Titel; Justiz und VfGH `KSVFG`):
0 Treffer. Entscheidungstexte des BVwG zu Bescheiden des Fonds gibt es (eine Volltextsuche findet Treffer, auch zu den §§ 17,
19 und 23); sie sind nicht ausgewertet. Zur Art der Sechsmonatsfrist des § 19 Abs 2 (23. 12. 2026): `"KSVFG §19"` beim BVwG und `"K-SVFG §19"` beim VwGH 0 Treffer;
Volltextsuche beim BVwG (Beitragszuschuss, sechs Monate, Pflichtversicherung) drei Treffer, die Stelle W266 2284175-1 (5. 3. 2025) gibt die Bestimmung nur wieder; nichts zum Postlauf. Das Modell
stützt sich daher nur auf den Gesetzestext; jede Rechenregel, die der Wortlaut nicht selbst ordnet, steht unten als Lesart.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt. Zu einem mutmaßlichen Fehler im Text siehe `## Befunde`
(Verweis auf § 5 Abs 2 Z 2 ASVG).

## Befunde

* **Der Verweis „§ 5 Abs. 2 Z 2 ASVG“ geht im geltenden Text ins Leere.** § 17 Abs 1 Z 2 und Z 4 und Abs 6
  verweisen auf „Betrages gemäß § 5 Abs. 2 Z 2 ASVG“. Die Fassung des § 5 ASVG vom 1. 1. 2016 (`NOR40177275`) hatte in
  Abs 2 noch die Ziffern 1 (befristete Beschäftigung, Tagesgrenze) und 2 („für mindestens einen Kalendermonat oder auf
  unbestimmte Zeit vereinbart ist und im Kalendermonat kein höheres Entgelt als 415,72 € gebührt“). Die heutige Fassung
  (`NOR40264322`) hat in Abs 2 keine Ziffern mehr: „Ein Beschäftigungsverhältnis gilt als geringfügig, wenn daraus im
  Kalendermonat kein höheres Entgelt als 425,70 € (Anm. 1) gebührt.“ Das Modell liest den Verweis als den Monatsbetrag
  der Geringfügigkeitsgrenze (Lesart, in der Sache die frühere Ziffer 2, 2026: 551,10 Euro,
  `ASVG.Pflichtversicherung.grenze2026`); den Wortlaut ändert es nicht.
* **Beide Grenzen hängen an einem Betrag (`untergrenze_obergrenze`, ausgewiesen):** Das Zwölffache der Geringfügigkeitsgrenze ist die
  Untergrenze (2026: 6 613,20 Euro), das 65-fache die Obergrenze der gesamten Einkünfte (2026: 35 821,50 Euro, je Kind
  plus das Sechsfache, 3 306,60 Euro).
* **Eine Nebentätigkeit allein erreicht die Untergrenze eines vollen Kalenderjahres nie (`nebentaetigkeit_allein_volljahr`):** Sie zählt nur bis zur Hälfte
  der Untergrenze (Abs 5 Z 3). Bei sechs oder weniger Monaten Tätigkeit genügt sie (`nebentaetigkeit_allein_halbjahr`), wenn man „des Betrages gemäß Abs. 1 Z 2“
  als den unverkürzten Jahresbetrag liest (**Lesart**, Annahme 4). Unabhängig davon können Durchrechnung und Entfall (Abs 7, 8) die Voraussetzung erfüllen.
* **Grenzen beidseitig:** Die Untergrenze ist mit 6 613,20 Euro erreicht, mit 6 613,19 Euro nicht (`mindest_genau_ksvfg`); die
  Obergrenze ist mit 35 821,50 Euro eingehalten, mit 35 821,51 Euro überschritten (`ober_genau`); mit einem Kind liegt sie
  3 306,60 Euro höher (`ober_kinder_genau`).
* **Drei Jahre im Durchschnitt (`durchschnitt_dreijahr_beispiel`):** Ein Jahr unter der Untergrenze ist unschädlich, wenn
  der Durchschnitt der drei Jahre die Untergrenze erreicht (Abs 7).

**Annahmen:** (1) Beträge in Cent. (2) Die Geringfügigkeitsgrenze des Kalenderjahres ist Parameter; Beispiele rechnen mit
2026 (551,10 Euro, `ASVG.Pflichtversicherung.grenze2026`). (3) Ob die Tätigkeit „künstlerisch“ ist (§ 2 Abs 1) und der
Anspruch dem Grunde nach besteht, entscheidet der Fonds mit Bescheid (§ 20 Abs 1): Das Modell nimmt den Bescheid als
Tatsache (`festgestellt`) und entscheidet die Künstlereigenschaft nicht. (4) Lesart zu Abs 9: „entsprechend“ (Abs 9)
heißt ein Zwölftel der Untergrenze je Kalendermonat der Tätigkeit (ganze Monate; das Gesetz nennt die Berechnung nicht). Der Deckel für Nebentätigkeiten (Abs 5 Z 3)
bleibt die Hälfte des unverkürzten Jahresbetrags.
(5) Lesart zu Abs 7: Durchschnitt heißt Summe der anrechenbaren Beträge dreier Jahre gegen das Dreifache der Untergrenze (mit
demselben Betrag `g` für alle drei Jahre, obwohl er jährlich aufgewertet wird);
unterjährige Jahre im Durchrechnungszeitraum sind nicht modelliert. (6) § 19 Abs 1 spricht nur von den vier vorangegangenen Kalenderjahren;
zum Kalenderjahr der Antragstellung und zu späteren Jahren sagt er nichts (`rueckwirkungNachAbs1` = `none`; der Anspruch folgt dort aus § 17).
(7) Ob die Sechsmonatsfrist des § 19 Abs 2 materiell-rechtlich oder verfahrensrechtlich ist, sagt der Text nicht, und eine Entscheidung wurde nicht gefunden
(Lesart offen): Wer rechtzeitig zur Post gibt und erst nach dem Ende einlangt, bekommt `offen` (bei einer verfahrensrechtlichen Frist zählte der Postlauf nach
§ 33 Abs 3 AVG, der nach § 20 Abs 1 K-SVFG anzuwendende AVG, nicht); ob ein Ende an einem freien Tag verschoben wird, ist ebenso offen: bis zum rechnerischen
Ende rechtzeitig, bis zum verschobenen (Art 5 EuFrÜb, § 33 Abs 2 AVG) offen, danach verspätet. (8) **Geltungsbeginn** (`regime`): Gerechnet wird ab 1. 1. 2014
(§ 17 nach § 30 Abs 8), davor keine Antwort; frühere Fassungen werden nicht gerechnet. Die Verjährung des § 23 Abs 7 in ihrer Fassung ab 14. 1. 2015
(`NOR40168065`; davor zählte die Frist ab dem Entstehen, `NOR40097169`, `NOR40151966`; ein Übergang dazu wurde nicht gefunden). Die Bausteine
(`untergrenzeErreicht`, `obergrenzeEingehalten`, `entfaelltAbs8`, `durchschnittErreicht`) rechnen die Regel des § 17 in der geltenden Fassung; ob sie für das
Jahr gilt, prüfen `maengel` und `anspruch`. (9) Die Hemmung des § 23 Abs 7 wird als Zahl der Tage anhängiger Verfahren eingegeben (nur Tage, die nach der
Feststellung und vor dem Ablauf liegen); das Ende ist der rechnerische fünfte Jahrestag der Feststellung zuzüglich dieser Tage, freie Tage wie in (7).

## Nicht modelliert

* **§ 30 Abs 8 Sätze 2 und 3** (§ 17 Abs 8 für nicht zurückgezahlte Zeiträume vor 2014 und deren Anrechnung auf die fünf Jahre): Wer die Jahre zählt
  (`frueherNichtErreicht`), muss sie mitzählen. **§ 19 Abs 3** (Erlöschen des Anspruchs) ist nicht modelliert; das Feld `festgestellt` sagt darüber nichts.
* Die Künstlereigenschaft selbst (§ 2 Abs 1), das Verfahren (§ 20, Gutachten der Kurien), Organe und Finanzierung des Fonds
  (§§ 3 bis 16), Mitwirkung der Sozialversicherungsträger und Abgabenbehörden (§§ 24, 25), Beihilfen in Notfällen (§ 25a ff.,
  Ermessen), Strafbestimmungen und Schlussbestimmungen.
* Der Entfall der Mindesteinkünfte nach Abs 8: Das Modell nimmt die Zahl der früheren Jahre ohne Erreichen als Eingabe; ob die
  Jahre 2020 bis 2022 in diese fünf Jahre einzurechnen sind, sagt § 21 Abs 5 Satz 2 nur für den Nachweis; das Modell zählt
  sie nicht selbst.
* Die Nachweispflicht nach fünf Kalenderjahren (§ 21 Abs 5), die Melde- und Mitwirkungspflichten (§ 22).
* Ob die Einkünfte „gesamte Einkünfte“ im Sinne des § 2 Abs 3 EStG 1988 sind, wie sie zu ermitteln und wann nachzuweisen sind;
  das Modell nimmt den Betrag als Eingabe.
* Die Zuschusshöhe: `KSVFG.Zuschuss`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 19, 23 Abs 7 und 30 K-SVFG | `mindest_genau_ksvfg`, `ober_genau`, `nebentaetigkeit_allein_volljahr`, `rueckwirkung_abs2_grenzen`, `verjaehrung_grenzen_ksvfg`

namespace AustrianLawLean.KSVFG.Anspruch

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Tag tagNr)

/-- Die Geringfügigkeitsgrenze 2026 in Cent (551,10 Euro): der Betrag, auf den § 17 Abs 1 Z 2 und Z 4 K-SVFG mit
    „§ 5 Abs. 2 Z 2 ASVG“ verweist (Lesart des Verweises, siehe `## Befunde`). -/
def geringfuegigkeit2026 : Nat := ASVG.Pflichtversicherung.grenze2026

/-- Die Regeln, die an einem Tag gelten: der Jahresbetrag des Zuschusses (Cent) und ob die Verjährung des § 23 Abs 7 ab der Feststellung läuft. -/
structure Regime where
  /-- § 18 Abs 1 mit § 1 der Verordnung BGBl. II Nr. 446/2012: 1 722 Euro bis 2017, 1 896 Euro ab 2018. -/
  jahresbetrag : Nat
  /-- § 23 Abs 7 in der Fassung ab 14. 1. 2015: fünf Jahre ab der Feststellung durch den Fonds. -/
  verjaehrungAbFeststellung : Bool
  deriving DecidableEq, Repr

/-- **Welche Regeln gelten am Tag `t`?** (§ 30 Abs 8 K-SVFG, § 2 der Verordnung BGBl. II Nr. 446/2012, § 23 `NOR40168065`). Vor dem 1. 1. 2014: `none`,
    das Modell gibt dafür keine Antwort. Ein Kalenderjahr wird mit seinem 1. Jänner gefragt. -/
def regime (t : Tag) : Option Regime :=
  if t < tagNr 2014 1 1 then none
  else some ⟨if t < tagNr 2018 1 1 then 172200 else 189600, decide (tagNr 2015 1 14 ≤ t)⟩

/-- Grenztage beidseitig: vor 2014 keine Antwort, 2014 bis 2017 1 722 Euro, ab 2018 1 896 Euro; die Verjährung ab Feststellung seit dem 14. 1. 2015. -/
theorem ksvfg_regime_grenzen :
    regime (tagNr 2013 12 31) = none ∧ regime (tagNr 2014 1 1) = some ⟨172200, false⟩ ∧
    regime (tagNr 2015 1 13) = some ⟨172200, false⟩ ∧ regime (tagNr 2015 1 14) = some ⟨172200, true⟩ ∧
    regime (tagNr 2017 12 31) = some ⟨172200, true⟩ ∧ regime (tagNr 2018 1 1) = some ⟨189600, true⟩ := by
  decide

/-- Die Regeln eines Kalenderjahres. -/
def regimeJahr (jahr : Nat) : Option Regime := regime (tagNr jahr 1 1)

/-- § 17 Abs 1 Z 2: Untergrenze der Einkünfte oder Einnahmen aus der künstlerischen Tätigkeit im Kalenderjahr, das
    Zwölffache des Betrags `g` („in der Höhe des für dieses Kalenderjahr geltenden Zwölffachen“). -/
def untergrenze (g : Nat) : Nat := 12 * g

/-- § 17 Abs 1 Z 2 mit Abs 9: Untergrenze bei Beginn oder Ende der Tätigkeit im Lauf des Kalenderjahres
    (Lesart: ein Zwölftel der Untergrenze je Kalendermonat der Tätigkeit, `monate` ganze Monate). -/
def untergrenzeMonate (g monate : Nat) : Nat := g * min monate 12

/-- § 17 Abs 1 Z 4 mit Abs 6: Obergrenze der gesamten Einkünfte, das 65-fache des Betrags `g`, für jedes Kind mit
    Anspruch auf Familienbeihilfe im Kalenderjahr um das Sechsfache erhöht. -/
def obergrenze (g kinder : Nat) : Nat := (65 + 6 * kinder) * g

/-- Die Tatsachen eines Kalenderjahres für die Anspruchsprüfung nach § 17 Abs 1 (alle Beträge in Cent, alle Felder
    ohne Voreinstellung). -/
structure Jahr where
  /-- Abs 1 Z 1: Die Künstlerin oder der Künstler hat einen Antrag gestellt (für dieses Kalenderjahr). -/
  antrag : Bool
  /-- Abs 1 Z 2 Halbsatz 1: Der Anspruch dem Grunde nach ist für die Tätigkeit mit Bescheid festgestellt (§ 20 Abs 1). -/
  festgestellt : Bool
  /-- Abs 1 Z 3: Pflichtversicherung in der Pensionsversicherung nach § 2 Abs 1 Z 4 GSVG auf Grund der Tätigkeit. -/
  pflichtversichertPv : Bool
  /-- Abs 1 Z 2: Einkünfte oder Einnahmen aus der selbständigen künstlerischen Tätigkeit im Kalenderjahr. -/
  kuenstlerisch : Nat
  /-- Abs 5 Z 1: Einkünfte aus unselbständiger künstlerischer Tätigkeit ohne Pensionsversicherung. -/
  unselbstaendigOhnePv : Nat
  /-- Abs 5 Z 2: Stipendien und Preise nach § 3 Abs 3 Kunstförderungsgesetz, die als Einkommensersatz dienen. -/
  stipendien : Nat
  /-- Abs 5 Z 3: Einnahmen aus selbständigen künstlerischen Nebentätigkeiten im festgestellten Kunstbereich. -/
  nebentaetigkeit : Nat
  /-- Abs 1 Z 4: die gesamten Einkünfte (§ 2 Abs 3 EStG 1988) im Kalenderjahr; ein Verlust ist negativ. -/
  gesamteinkuenfte : Int
  /-- Abs 6: Zahl der Kinder mit Anspruch auf Familienbeihilfe im Kalenderjahr. -/
  kinder : Nat
  /-- Abs 9: Zahl der Kalendermonate des Jahres, in denen die Tätigkeit ausgeübt wird (12 für ein volles Jahr). -/
  monate : Nat
  /-- Abs 7: das Kalenderjahr, für das geprüft wird. -/
  kalenderjahr : Nat
  /-- Abs 7: die anrechenbaren Beträge der drei Jahre eines Durchrechnungszeitraums, `none`: es gibt keinen (Annahme 5). -/
  durchrechnung : Option (Nat × Nat × Nat)
  /-- Abs 8 Satz 1: Zahl der früheren Kalenderjahre, in denen die Mindesteinkünfte nicht erreicht wurden. -/
  frueherNichtErreicht : Nat

/-- § 17 Abs 5: die auf die Mindesteinkünfte anrechenbaren Beträge: künstlerische Einkünfte, unselbständige Einkünfte
    ohne Pensionsversicherung (Z 1), Stipendien und Preise (Z 2) und Nebentätigkeiten höchstens bis zur Hälfte der
    Untergrenze (Z 3: „bis zur Hälfte des Betrages gemäß Abs. 1 Z 2“). -/
def anrechenbar (g : Nat) (j : Jahr) : Nat :=
  j.kuenstlerisch + j.unselbstaendigOhnePv + j.stipendien + min j.nebentaetigkeit (untergrenze g / 2)

/-- § 17 Abs 1 Z 2 mit Abs 5 und 9: Die anrechenbaren Einkünfte oder Einnahmen erreichen die (anteilige) Untergrenze. -/
def untergrenzeErreicht (g : Nat) (j : Jahr) : Bool :=
  decide (untergrenzeMonate g j.monate ≤ anrechenbar g j)

/-- § 17 Abs 7 (Lesart, siehe Annahme 5): Die anrechenbaren Beträge dreier aufeinanderfolgender Kalenderjahre erreichen im
    Durchschnitt die Untergrenze, das heißt ihre Summe das Dreifache. -/
def durchschnittErreicht (g a b c : Nat) : Bool :=
  decide (3 * untergrenze g ≤ a + b + c)

/-- § 17 Abs 8 Satz 1 und 2: Die Mindesteinkünfte entfallen in den ersten fünf Kalenderjahren, in denen sie nicht
    erreicht wurden (`frueherNichtErreicht`: Zahl der früheren solchen Jahre ohne 2020 bis 2022, für die Satz 2 „zusätzlich“ gilt; vom
    Aufrufer gezählt), und in den
    Kalenderjahren 2020, 2021 und 2022. -/
def entfaelltAbs8 (kalenderjahr frueherNichtErreicht : Nat) : Bool :=
  decide (frueherNichtErreicht < 5) || (decide (2020 ≤ kalenderjahr) && decide (kalenderjahr ≤ 2022))

/-- § 17 Abs 7 auf die Eingabe: Der Durchschnitt des Durchrechnungszeitraums erreicht die Mindesteinkünfte. -/
def durchrechnungErfuellt (g : Nat) (j : Jahr) : Bool :=
  match j.durchrechnung with
  | some (a, b, c) => durchschnittErreicht g a b c
  | none => false

/-- § 17 Abs 1 Z 2 mit Abs 7 und 8: Die Voraussetzung der Mindesteinkünfte ist erfüllt, wenn die (anteilige) Untergrenze
    erreicht ist, der Durchschnitt über drei Jahre sie erreicht oder die Voraussetzung nach Abs 8 entfällt. -/
def mindestErfuellt (g : Nat) (j : Jahr) : Bool :=
  untergrenzeErreicht g j || durchrechnungErfuellt g j || entfaelltAbs8 j.kalenderjahr j.frueherNichtErreicht

/-- § 17 Abs 1 Z 4 mit Abs 6: Die gesamten Einkünfte überschreiten die Obergrenze nicht (Z 4: „überschreiten nicht“;
    genau das 65-fache ist also noch zulässig). -/
def obergrenzeEingehalten (g : Nat) (j : Jahr) : Bool :=
  decide (j.gesamteinkuenfte ≤ (obergrenze g j.kinder : Int))

/-- Gründe, aus denen die Anspruchsvoraussetzungen des § 17 Abs 1 für ein Kalenderjahr fehlen. -/
inductive Mangel where
  /-- Z 1: kein Antrag. -/
  | keinAntrag
  /-- Z 2 Halbsatz 1: kein Bescheid nach § 20 Abs 1 über den Anspruch dem Grunde nach. -/
  | nichtFestgestellt
  /-- Z 2 Halbsatz 2: in diesem Kalenderjahr wird die Tätigkeit nicht ausgeübt (`monate` = 0). -/
  | keineTaetigkeit
  /-- Z 3: keine Pflichtversicherung in der Pensionsversicherung nach § 2 Abs 1 Z 4 GSVG. -/
  | keinePflichtversicherung
  /-- Z 2 Halbsatz 2 mit Abs 5, 7, 8, 9: die Mindesteinkünfte sind nicht erreicht. -/
  | mindesteinkuenfteFehlen
  /-- Z 4 mit Abs 6: die gesamten Einkünfte überschreiten die Obergrenze. -/
  | obergrenzeUeberschritten
  deriving DecidableEq, Repr

/-- Die Prüfung der Z 1 bis 4 in der geltenden Fassung, ohne den Geltungsbeginn (Baustein von `maengel`). -/
def maengelRoh (g : Nat) (j : Jahr) : List Mangel :=
  (if j.antrag then [] else [Mangel.keinAntrag]) ++
  (if j.festgestellt then [] else [Mangel.nichtFestgestellt]) ++
  (if j.monate = 0 then [Mangel.keineTaetigkeit] else []) ++
  (if j.pflichtversichertPv then [] else [Mangel.keinePflichtversicherung]) ++
  (if mindestErfuellt g j then [] else [Mangel.mindesteinkuenfteFehlen]) ++
  (if obergrenzeEingehalten g j then [] else [Mangel.obergrenzeUeberschritten])

/-- Alle fehlenden Voraussetzungen des § 17 Abs 1 Z 1 bis 4 für ein Kalenderjahr (leer: alle erfüllt); `none` vor 2014 (`regime`). -/
def maengel (g : Nat) (j : Jahr) : Option (List Mangel) :=
  (regimeJahr j.kalenderjahr).map fun _ => maengelRoh g j

/-- Der Beitragszuschuss ist für das Kalenderjahr dem Grunde nach zu leisten, wenn keine Voraussetzung des § 17 Abs 1
    fehlt; `none` vor 2014. -/
def anspruch (g : Nat) (j : Jahr) : Option Bool :=
  (maengel g j).map List.isEmpty

/-- Vor 2014 gibt es keine Antwort, was auch die Tatsachen sind. -/
theorem vor_2014_keine_antwort (g : Nat) (j : Jahr) (h : j.kalenderjahr = 2013) : anspruch g j = none ∧ maengel g j = none := by
  have hr : regimeJahr 2013 = none := by decide
  simp [anspruch, maengel, h, hr]

/-- Der Anspruch besteht genau dann, wenn alle Voraussetzungen erfüllt sind (Z 1, Z 2 mit Abs 5, 7, 8, 9, Z 3, Z 4 mit
    Abs 6); ausgewiesen, folgt aus den Definitionen. -/
theorem anspruch_gdw_ksvfg (g : Nat) (j : Jahr) (r : Regime) (hr : regimeJahr j.kalenderjahr = some r) :
    anspruch g j = some true ↔
      (j.antrag = true ∧ j.festgestellt = true ∧ j.monate ≠ 0 ∧ j.pflichtversichertPv = true ∧
        mindestErfuellt g j = true ∧ obergrenzeEingehalten g j = true) := by
  simp only [anspruch, maengel, hr, Option.map_some, Option.some.injEq]
  unfold maengelRoh
  by_cases hm : j.monate = 0 <;>
  cases j.antrag <;> cases j.festgestellt <;> cases j.pflichtversichertPv <;>
    cases mindestErfuellt g j <;> cases obergrenzeEingehalten g j <;> simp [hm]

/-- Untergrenze und Obergrenze als Vielfache desselben Betrags: Zwölffaches und 65-faches der Geringfügigkeitsgrenze
    (2026: 6 613,20 und 35 821,50 Euro), mit zwei Kindern 42 434,70 Euro. -/
theorem untergrenze_obergrenze :
    untergrenze geringfuegigkeit2026 = 661320 ∧ obergrenze geringfuegigkeit2026 0 = 3582150 ∧
    obergrenze geringfuegigkeit2026 2 = 4243470 := by
  decide

/-- Jedes Kind mit Familienbeihilfe hebt die Obergrenze um genau das Sechsfache von `g` (Abs 6). -/
theorem obergrenze_kind (g k : Nat) : obergrenze g (k + 1) = obergrenze g k + 6 * g := by
  unfold obergrenze
  have h : 65 + 6 * (k + 1) = (65 + 6 * k) + 6 := by omega
  rw [h, Nat.add_mul]

/-- Mehr Kinder senken die Obergrenze nie. -/
theorem obergrenze_mono (g : Nat) {k k' : Nat} (h : k ≤ k') : obergrenze g k ≤ obergrenze g k' := by
  unfold obergrenze
  exact Nat.mul_le_mul_right g (by omega)

/-- Obergrenze mit Beispieldaten 2026, beide Seiten (Z 4, 65-faches des Betrags): Bei genau 35 821,50 Euro
    ist sie eingehalten, bei 35 821,51 Euro überschritten. -/
theorem ober_genau (j : Jahr) (h : j.kinder = 0) :
    (j.gesamteinkuenfte = 3582150 → obergrenzeEingehalten geringfuegigkeit2026 j = true) ∧
    (j.gesamteinkuenfte = 3582151 → obergrenzeEingehalten geringfuegigkeit2026 j = false) := by
  unfold obergrenzeEingehalten obergrenze
  rw [h]
  constructor <;> intro hg <;> rw [hg] <;> decide

/-- Mit einem Kind liegt die Obergrenze 3 306,60 Euro höher: genau 39 128,10 Euro sind noch zulässig, ein Cent mehr nicht. -/
theorem ober_kinder_genau (j : Jahr) (h : j.kinder = 1) :
    (j.gesamteinkuenfte = 3912810 → obergrenzeEingehalten geringfuegigkeit2026 j = true) ∧
    (j.gesamteinkuenfte = 3912811 → obergrenzeEingehalten geringfuegigkeit2026 j = false) := by
  unfold obergrenzeEingehalten obergrenze
  rw [h]
  constructor <;> intro hg <;> rw [hg] <;> decide

/-- Eine Nebentätigkeit zählt nur bis zur Hälfte der Untergrenze: Mehr Einnahmen aus Nebentätigkeit als diese Hälfte ändern
    die anrechenbaren Beträge nicht (Abs 5 Z 3). -/
theorem nebentaetigkeit_gedeckelt (g : Nat) (j j' : Jahr) (h1 : untergrenze g / 2 ≤ j.nebentaetigkeit)
    (h2 : untergrenze g / 2 ≤ j'.nebentaetigkeit) (hk : j.kuenstlerisch = j'.kuenstlerisch)
    (hu : j.unselbstaendigOhnePv = j'.unselbstaendigOhnePv) (hs : j.stipendien = j'.stipendien) :
    anrechenbar g j = anrechenbar g j' := by
  unfold anrechenbar
  rw [hk, hu, hs, Nat.min_eq_right h1, Nat.min_eq_right h2]

/-- Eine Nebentätigkeit allein erreicht in einem vollen Kalenderjahr die Untergrenze nie: Ohne sonstige anrechenbare
    Beträge ist sie bei jeder Höhe der Nebeneinnahmen unerreicht (Abs 5 Z 3, solange `g > 0`). Durchrechnung und Entfall
    (Abs 7, 8) bleiben davon unberührt. -/
theorem nebentaetigkeit_allein_volljahr (g : Nat) (hg : 0 < g) (j : Jahr) (hk : j.kuenstlerisch = 0)
    (hu : j.unselbstaendigOhnePv = 0) (hs : j.stipendien = 0) (hm : j.monate = 12) :
    untergrenzeErreicht g j = false := by
  unfold untergrenzeErreicht anrechenbar untergrenzeMonate untergrenze
  rw [hk, hu, hs, hm]
  simp only [Nat.zero_add]
  have h1 : min j.nebentaetigkeit (12 * g / 2) ≤ 12 * g / 2 := Nat.min_le_right _ _
  simp only [decide_eq_false_iff_not, Nat.not_le]
  have h3 : min 12 12 = 12 := by decide
  rw [h3]
  omega

/-- Gegenstück: Bei höchstens sechs Monaten Tätigkeit genügt die Nebentätigkeit allein, wenn sie die Hälfte des
    Jahresbetrags erreicht (Lesart, Annahme 4). -/
theorem nebentaetigkeit_allein_halbjahr (g : Nat) (j : Jahr) (hm : j.monate ≤ 6)
    (hn : untergrenze g / 2 ≤ j.nebentaetigkeit) :
    untergrenzeErreicht g j = true := by
  unfold untergrenzeErreicht anrechenbar untergrenzeMonate
  rw [Nat.min_eq_right hn]
  have h1 : g * min j.monate 12 ≤ g * 6 := Nat.mul_le_mul_left g (by omega)
  have h2 : untergrenze g / 2 = g * 6 := by unfold untergrenze; omega
  simp only [decide_eq_true_eq]
  omega

/-- Mehr künstlerische Einkünfte machen die Untergrenze nie unerreicht (Monotonie). -/
theorem untergrenze_mono (g : Nat) (j j' : Jahr) (hm : j.monate = j'.monate)
    (hk : j.kuenstlerisch ≤ j'.kuenstlerisch) (hu : j.unselbstaendigOhnePv = j'.unselbstaendigOhnePv)
    (hs : j.stipendien = j'.stipendien) (hn : j.nebentaetigkeit = j'.nebentaetigkeit)
    (h : untergrenzeErreicht g j = true) : untergrenzeErreicht g j' = true := by
  unfold untergrenzeErreicht anrechenbar at *
  rw [← hm, ← hu, ← hs, ← hn]
  simp only [decide_eq_true_eq] at *
  omega

/-- Ein Jahr mit Beispieldaten für 2026: ganzes Jahr, Antrag, Bescheid und Pflichtversicherung vorhanden, künstlerische
    Einnahmen 7 000 Euro, gesamte Einkünfte 20 000 Euro, kein Kind, kein Durchrechnungszeitraum, schon fünf frühere Jahre ohne
    Mindesteinkünfte (also kein Entfall nach Abs 8). -/
def beispiel : Jahr :=
  { antrag := true, festgestellt := true, pflichtversichertPv := true, kuenstlerisch := 700000,
    unselbstaendigOhnePv := 0, stipendien := 0, nebentaetigkeit := 0, gesamteinkuenfte := 2000000,
    kinder := 0, monate := 12, kalenderjahr := 2026, durchrechnung := none, frueherNichtErreicht := 5 }

/-- Das Beispieljahr erfüllt alle Voraussetzungen (Nicht-Leerheit von `anspruch_gdw_ksvfg`). -/
theorem beispiel_anspruch_ksvfg : anspruch geringfuegigkeit2026 beispiel = some true := by decide

/-- Untergrenze beidseitig an einem vollen Jahr 2026 (Z 2: „in der Höhe des … Zwölffachen“): Mit genau 6 613,20 Euro erreicht,
    mit 6 613,19 Euro nicht erreicht (ohne Durchrechnung und Entfall der Voraussetzung). -/
theorem mindest_genau_ksvfg :
    maengel geringfuegigkeit2026 { beispiel with kuenstlerisch := 661320 } = some [] ∧
    maengel geringfuegigkeit2026 { beispiel with kuenstlerisch := 661319 } = some [Mangel.mindesteinkuenfteFehlen] := by
  decide

/-- Jeder Ausgang der Prüfung wird erreicht: fehlender Antrag, fehlender Bescheid, keine Tätigkeit, fehlende Pflichtversicherung,
    fehlende Mindesteinkünfte (hier zugleich ohne Nebentätigkeit), überschrittene Obergrenze. -/
theorem jeder_mangel :
    maengel geringfuegigkeit2026 { beispiel with antrag := false } = some [Mangel.keinAntrag] ∧
    maengel geringfuegigkeit2026 { beispiel with festgestellt := false } = some [Mangel.nichtFestgestellt] ∧
    maengel geringfuegigkeit2026 { beispiel with pflichtversichertPv := false } = some [Mangel.keinePflichtversicherung] ∧
    maengel geringfuegigkeit2026 { beispiel with kuenstlerisch := 0 } = some [Mangel.mindesteinkuenfteFehlen] ∧
    maengel geringfuegigkeit2026 { beispiel with monate := 0 } = some [Mangel.keineTaetigkeit] ∧
    maengel geringfuegigkeit2026 { beispiel with gesamteinkuenfte := 3582151 } = some [Mangel.obergrenzeUeberschritten] := by
  decide

/-- Die Nebentätigkeit zählt bis zur Hälfte der Untergrenze (3 306,60 Euro): Mit 4 000 Euro Nebeneinnahmen und 3 306,60
    Euro künstlerischen Einnahmen ist die Untergrenze genau erreicht (die Nebeneinnahmen zählen mit 3 306,60 Euro),
    mit einem Cent weniger künstlerischer Einnahmen nicht. -/
theorem nebentaetigkeit_beispiel :
    untergrenzeErreicht geringfuegigkeit2026 { beispiel with kuenstlerisch := 330660, nebentaetigkeit := 400000 } = true ∧
    untergrenzeErreicht geringfuegigkeit2026 { beispiel with kuenstlerisch := 330659, nebentaetigkeit := 400000 } = false := by
  decide

/-- Abs 6, beide Seiten: 36 000 Euro gesamte Einkünfte überschreiten die Obergrenze ohne Kind (35 821,50 Euro), mit einem
    Kind mit Familienbeihilfe nicht (39 128,10 Euro). -/
theorem ober_kind_beispiel :
    obergrenzeEingehalten geringfuegigkeit2026 { beispiel with gesamteinkuenfte := 3600000, kinder := 0 } = false ∧
    obergrenzeEingehalten geringfuegigkeit2026 { beispiel with gesamteinkuenfte := 3600000, kinder := 1 } = true := by
  decide

/-- Abs 7: Ein Durchrechnungszeitraum mit 4 000, 8 000 und 12 000 Euro (Summe 24 000 Euro, Durchschnitt 8 000 Euro) erreicht
    das Dreifache der Untergrenze (19 839,60 Euro); mit 6 000 Euro im dritten Jahr (Summe 18 000 Euro) nicht. Scharf: dreimal
    6 613,20 Euro erreichen es, ein Cent weniger im dritten Jahr nicht (die Rechnung nimmt für alle drei Jahre dieselbe
    Geringfügigkeitsgrenze `g`, die in Wahrheit jährlich aufgewertet wird; Lesart, siehe Annahme 5). -/
theorem durchschnitt_dreijahr_beispiel :
    durchschnittErreicht geringfuegigkeit2026 400000 800000 1200000 = true ∧
    durchschnittErreicht geringfuegigkeit2026 400000 800000 600000 = false ∧
    durchschnittErreicht geringfuegigkeit2026 661320 661320 661320 = true ∧
    durchschnittErreicht geringfuegigkeit2026 661320 661320 661319 = false := by
  decide

/-- Durchrechnung und Entfall erfüllen die Voraussetzung auch ohne Einkünfte im Jahr (Abs 7, 8). -/
theorem mindest_ueber_abs7_abs8 :
    mindestErfuellt geringfuegigkeit2026 { beispiel with kuenstlerisch := 0, durchrechnung := some (661320, 661320, 661320) } = true ∧
    mindestErfuellt geringfuegigkeit2026 { beispiel with kuenstlerisch := 0, durchrechnung := some (661320, 661320, 661319) } = false ∧
    mindestErfuellt geringfuegigkeit2026 { beispiel with kuenstlerisch := 0, frueherNichtErreicht := 4 } = true ∧
    mindestErfuellt geringfuegigkeit2026 { beispiel with kuenstlerisch := 0, kalenderjahr := 2021 } = true := by
  decide

/-- Abs 8, beide Seiten: In den ersten fünf Jahren ohne Erreichen (vier frühere) entfällt die Voraussetzung, im sechsten (fünf
    frühere) nicht, außer für 2020 bis 2022 (2019 und 2023 mit fünf früheren Jahren: nicht). -/
theorem abs8_grenze :
    entfaelltAbs8 2026 4 = true ∧ entfaelltAbs8 2026 5 = false ∧
    entfaelltAbs8 2020 5 = true ∧ entfaelltAbs8 2022 9 = true ∧
    entfaelltAbs8 2019 5 = false ∧ entfaelltAbs8 2023 5 = false := by
  decide

/-- Abs 9 (Lesart, ein Zwölftel je Monat): Wer die Tätigkeit im Juli beginnt (sechs Monate), braucht 3 306,60 Euro; genau diese
    sind genug, ein Cent weniger nicht. -/
theorem abs9_beispiel :
    untergrenzeErreicht geringfuegigkeit2026 { beispiel with kuenstlerisch := 330660, monate := 6 } = true ∧
    untergrenzeErreicht geringfuegigkeit2026 { beispiel with kuenstlerisch := 330659, monate := 6 } = false := by
  decide

/-- Die andere Lesart zum Deckel (Annahme 4): Zählt die Nebentätigkeit nur bis zur Hälfte der **anteiligen** Untergrenze, genügt sie bei sechs
    Monaten allein nicht. -/
theorem deckel_andere_lesart :
    untergrenzeErreicht geringfuegigkeit2026 { beispiel with kuenstlerisch := 0, nebentaetigkeit := 330660, monate := 6 } = true ∧
    min 330660 (untergrenzeMonate geringfuegigkeit2026 6 / 2) < untergrenzeMonate geringfuegigkeit2026 6 := by
  decide

/-! ## Rückwirkender Anspruch (§ 19 Abs 1 und 2) -/

/-- § 19 Abs 1: Wirkt der Anspruch für das vergangene Jahr `jahr` zurück? `some true` für die vier Kalenderjahre vor dem der
    Antragstellung, `some false` für ältere, `none` für das Jahr der Antragstellung und spätere (dazu sagt Abs 1 nichts, Annahme 6) sowie bei
    Antragstellung vor 2014 (`regime`). Die Grenze 1. Jänner 2001 (Satz 2) kommt bei einem Antrag ab 2014 nicht zum Tragen (`rueckwirkung_nie_vor_2001`). -/
def rueckwirkungNachAbs1 (antragsjahr jahr : Nat) : Option Bool :=
  (regimeJahr antragsjahr).bind fun _ =>
    if antragsjahr ≤ jahr then none else some (decide (antragsjahr ≤ jahr + 4))

/-- § 19 Abs 1, beide Seiten: Ein Antrag im Jahr 2026 wirkt für 2022 (das vierte vorangegangene Jahr) noch, für 2021 nicht;
    zum Jahr 2026 selbst und zu 2027 sagt Abs 1 nichts. Vor 2014 gibt es keine Antwort. -/
theorem rueckwirkung_grenzen :
    rueckwirkungNachAbs1 2026 2022 = some true ∧ rueckwirkungNachAbs1 2026 2021 = some false ∧
    rueckwirkungNachAbs1 2026 2026 = none ∧ rueckwirkungNachAbs1 2026 2027 = none ∧
    rueckwirkungNachAbs1 2014 2010 = some true ∧ rueckwirkungNachAbs1 2013 2010 = none := by
  decide

/-- § 19 Abs 1 Satz 2 (nicht für Zeiträume vor 2001) kommt bei einem Antrag ab 2014 nie zum Tragen: Die Rückwirkung reicht nur vier Jahre. -/
theorem rueckwirkung_nie_vor_2001 (antragsjahr jahr : Nat) (ha : 2014 ≤ antragsjahr)
    (h : rueckwirkungNachAbs1 antragsjahr jahr = some true) : 2001 ≤ jahr := by
  unfold rueckwirkungNachAbs1 at h
  rcases hr : regimeJahr antragsjahr with _ | r
  · rw [hr] at h; cases h
  · rw [hr] at h
    simp only [Option.bind_some] at h
    split at h
    · cases h
    · simp only [Option.some.injEq, decide_eq_true_eq] at h; omega

/-- Der Tag sechs Monate nach der Feststellung (Monatsfrist mit Klemmregel, `Datum.plusMonate`), als Tagnummer. -/
def rechnerischesEndeAbs2 (feststellung : Datum) : Tag :=
  let e := Datum.plusMonate feststellung 6
  tagNr e.jahr e.monat e.tag

/-- Wie der Antrag zum Fonds kommt. -/
inductive Einbringung where
  /-- Persönlich überreicht: Er langt am Tag der Handlung ein. -/
  | ueberreicht (eingelangt : Tag)
  /-- Per Post: am Tag `aufgegeben` aufgegeben, am Tag `eingelangt` eingelangt. -/
  | post (aufgegeben eingelangt : Tag)
  deriving DecidableEq, Repr

/-- Das Ende der Sechsmonatsfrist: das rechnerische Ende und, als Lesart, das verschobene (Art 5 EuFrÜb, § 33 Abs 2 AVG). -/
def endeAbs2 (k : Fristkalender) (feststellung : Datum) : Ende :=
  let t := rechnerischesEndeAbs2 feststellung
  Ende.aus t (max (Regel.art5.ende k t).spaet (Regel.avg33.ende k t).spaet)

/-- § 19 Abs 2 Satz 2: Ist der Antrag rechtzeitig (innerhalb von sechs Monaten nach rechtskräftiger Feststellung)? Langt er bis zum
    rechnerischen Ende ein, `ja`; ist er bis dahin nur aufgegeben, `offen` (ob der Postlauf zählt, hängt an der offenen Einordnung der Frist, Annahme 7);
    bis zum spätesten verschobenen Ende `offen`, danach `nein`. `none` bei Feststellung vor 2014 (`regime`) und bei Aufgabe nach dem Einlangen. -/
def antragFristgerecht (k : Fristkalender) (feststellung : Datum) : Einbringung → Option Wertung
  | .ueberreicht e => (regimeJahr feststellung.jahr).map fun _ => (endeAbs2 k feststellung).rechtzeitig e
  | .post a e =>
    if e < a then none
    else (regimeJahr feststellung.jahr).map fun _ =>
      Wertung.oder ((endeAbs2 k feststellung).rechtzeitig e) (Wertung.und ((endeAbs2 k feststellung).rechtzeitig a) .offen)

/-- § 19 Abs 2 Satz 2 bis 4: Anspruch für einen Zeitraum des Jahres `jahr`, für das die Pflichtversicherung nachträglich
    festgestellt wurde (bei Vorliegen der übrigen Voraussetzungen): nur bei fristgerechtem Antrag, wenn die Annahme des
    Nichtbestehens weder auf einer Meldepflichtverletzung noch auf unwahren noch auf unvollständigen Angaben beruht (je eine
    **Wertung** der Ursächlichkeit), und nicht für Zeiträume vor dem 1. Jänner 2001 (Satz 4 mit Abs 1 letzter Satz). -/
def rueckwirkungAbs2 (k : Fristkalender) (jahr : Nat) (feststellung : Datum) (einbringung : Einbringung)
    (meldepflichtUrsaechlich unwahrUrsaechlich unvollstaendigUrsaechlich : Wertung) : Option Wertung :=
  (antragFristgerecht k feststellung einbringung).map fun frist =>
    Wertung.und (Wertung.ofBool (decide (2001 ≤ jahr)))
      (Wertung.und frist (Wertung.nicht (Wertung.oder meldepflichtUrsaechlich (Wertung.oder unwahrUrsaechlich unvollstaendigUrsaechlich))))

/-- Feststehend schlägt offen: Für Zeiträume vor 2001 ist der Anspruch ausgeschlossen, was auch die Wertungen sagen. -/
theorem abs2_vor_2001 (k : Fristkalender) (jahr : Nat) (f : Datum) (x : Einbringung) (a b c w : Wertung) (h : jahr < 2001)
    (hr : antragFristgerecht k f x = some w) : rueckwirkungAbs2 k jahr f x a b c = some .nein := by
  have : decide (2001 ≤ jahr) = false := by simp; omega
  simp only [rueckwirkungAbs2, hr, Option.map_some, this]
  cases Wertung.und w (Wertung.nicht (Wertung.oder a (Wertung.oder b c))) <;> rfl

/-- § 19 Abs 2, beide Seiten: Feststellung am Montag, 15. März 2027; der Tag sechs Monate später ist Mittwoch, 15. September
    2027, Antrag an diesem Tag überreicht rechtzeitig, am 16. verspätet; eine ursächliche Meldepflichtverletzung nimmt den Anspruch, eine
    offene Frage lässt ihn offen; für das Jahr 2000 besteht er nie (Satz 4), für 2001 schon. -/
theorem rueckwirkung_abs2_grenzen :
    rueckwirkungAbs2 kalender2026 2024 ⟨2027, 3, 15⟩ (.ueberreicht (tagNr 2027 9 15)) .nein .nein .nein = some .ja ∧
    rueckwirkungAbs2 kalender2026 2024 ⟨2027, 3, 15⟩ (.ueberreicht (tagNr 2027 9 16)) .nein .nein .nein = some .nein ∧
    rueckwirkungAbs2 kalender2026 2024 ⟨2027, 3, 15⟩ (.ueberreicht (tagNr 2027 9 15)) .ja .nein .nein = some .nein ∧
    rueckwirkungAbs2 kalender2026 2024 ⟨2027, 3, 15⟩ (.ueberreicht (tagNr 2027 9 15)) .nein .offen .nein = some .offen ∧
    rueckwirkungAbs2 kalender2026 2001 ⟨2027, 3, 15⟩ (.ueberreicht (tagNr 2027 9 15)) .nein .nein .nein = some .ja ∧
    rueckwirkungAbs2 kalender2026 2000 ⟨2027, 3, 15⟩ (.ueberreicht (tagNr 2027 9 15)) .nein .nein .nein = some .nein := by
  decide

/-- **Postlauf:** am letzten Tag aufgegeben, danach eingelangt: offen; rechtzeitig eingelangt: ja; schon die Aufgabe zu spät: nein; vor 2014 und bei
    Aufgabe nach dem Einlangen keine Antwort. -/
theorem antrag_postlauf :
    antragFristgerecht kalender2026 ⟨2027, 3, 15⟩ (.post (tagNr 2027 9 15) (tagNr 2027 9 17)) = some .offen ∧
    antragFristgerecht kalender2026 ⟨2027, 3, 15⟩ (.post (tagNr 2027 9 13) (tagNr 2027 9 15)) = some .ja ∧
    antragFristgerecht kalender2026 ⟨2027, 3, 15⟩ (.post (tagNr 2027 9 16) (tagNr 2027 9 17)) = some .nein ∧
    antragFristgerecht kalender2026 ⟨2013, 3, 15⟩ (.ueberreicht (tagNr 2013 9 15)) = none ∧
    antragFristgerecht kalender2026 ⟨2027, 3, 15⟩ (.post (tagNr 2027 9 15) (tagNr 2027 9 14)) = none := by
  decide

/-- Ende an einem Sonntag: Feststellung am 3. April 2027 führt zu Sonntag, 3. Oktober: bis dahin rechtzeitig, am Montag, 4. Oktober, offen, am 5. verspätet. -/
theorem antrag_freier_tag :
    antragFristgerecht kalender2026 ⟨2027, 4, 3⟩ (.ueberreicht (tagNr 2027 10 3)) = some .ja ∧
    antragFristgerecht kalender2026 ⟨2027, 4, 3⟩ (.ueberreicht (tagNr 2027 10 4)) = some .offen ∧
    antragFristgerecht kalender2026 ⟨2027, 4, 3⟩ (.ueberreicht (tagNr 2027 10 5)) = some .nein := by
  decide

/-! ## Verjährung der Rückforderung (§ 23 Abs 7) -/

/-- § 23 Abs 7: Ende der fünf Jahre ab der Feststellung durch den Fonds, verlängert um `gehemmtTage` Tage anhängiger Verfahren; freie Tage als
    Lesart (Annahme 9): bis zum verschobenen Ende offen. -/
def verjaehrungsEnde (k : Fristkalender) (feststellung : Datum) (gehemmtTage : Nat) : Ende :=
  let e := Datum.plusMonate feststellung 60
  let t := tagNr e.jahr e.monat e.tag + gehemmtTage
  Ende.aus t (max (Regel.art5.ende k t).spaet (Regel.avg33.ende k t).spaet)

/-- § 23 Abs 7: Ist der Rückforderungsanspruch am Tag `tag` verjährt? `none`, wenn die Fassung mit der Frist ab Feststellung für die Feststellung nicht gilt
    (vor dem 14. 1. 2015, `regime`) oder mehr Tage gehemmt sein sollen, als seit der Feststellung vergangen sind. -/
def verjaehrt (k : Fristkalender) (feststellung : Datum) (gehemmtTage : Nat) (tag : Tag) : Option Wertung :=
  let f := tagNr feststellung.jahr feststellung.monat feststellung.tag
  match regime f with
  | none => none
  | some r =>
    if r.verjaehrungAbFeststellung && decide (gehemmtTage ≤ tag - f) then
      some (Wertung.nicht ((verjaehrungsEnde k feststellung gehemmtTage).rechtzeitig tag))
    else none

/-- **Verjährung an den Grenzen:** Feststellung am 15. März 2021: bis zum 15. März 2026 (Sonntag) nicht verjährt, am 16. offen, danach verjährt; 30 Tage
    Verfahren schieben das Ende um 30 Tage; vor der Neufassung und bei mehr Hemmungstagen als vergangen keine Antwort. -/
theorem verjaehrung_grenzen_ksvfg :
    verjaehrt kalender2026 ⟨2021, 3, 15⟩ 0 (tagNr 2026 3 15) = some .nein ∧
    verjaehrt kalender2026 ⟨2021, 3, 15⟩ 0 (tagNr 2026 3 16) = some .offen ∧
    verjaehrt kalender2026 ⟨2021, 3, 15⟩ 0 (tagNr 2026 3 17) = some .ja ∧
    verjaehrt kalender2026 ⟨2021, 3, 15⟩ 30 (tagNr 2026 4 14) = some .nein ∧
    verjaehrt kalender2026 ⟨2021, 3, 15⟩ 30 (tagNr 2026 4 15) = some .ja ∧
    verjaehrt kalender2026 ⟨2015, 1, 13⟩ 0 (tagNr 2026 1 1) = none ∧
    verjaehrt kalender2026 ⟨2021, 3, 15⟩ 100 (tagNr 2021 4 1) = none := by
  decide

/-! ## Grenzfälle -/

/-- Ein Kalenderjahr wird mit seinem 1. Jänner gefragt: 2015 gilt noch die alte Verjährungsregel. -/
example : regimeJahr 2015 = some ⟨172200, false⟩ := by decide
/-- Endet die Sechsmonatsfrist am 24. 12., rückt sie nach § 33 Abs 2 AVG weiter, nach Art 5 EuFrÜb nicht: bis zum späteren Tag offen. -/
example : antragFristgerecht kalender2026 ⟨2027, 6, 24⟩ (.ueberreicht (tagNr 2027 12 27)) = some .offen := by decide
example : verjaehrt kalender2026 ⟨2022, 12, 24⟩ 0 (tagNr 2027 12 27) = some .offen := by decide
/-- Aufgabe und Einlangen am selben Tag sind möglich; Hemmungstage bis zum abgefragten Tag auch. -/
example : antragFristgerecht kalender2026 ⟨2027, 3, 15⟩ (.post (tagNr 2027 9 15) (tagNr 2027 9 15)) = some .ja := by decide
example : verjaehrt kalender2026 ⟨2021, 3, 15⟩ 17 (tagNr 2021 4 1) = some .nein := by decide

end AustrianLawLean.KSVFG.Anspruch

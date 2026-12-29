import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Presseförderungsgesetz 2004: Voraussetzungen, Vertriebsförderung und Besondere Förderung (§§ 1 bis 3, 5 bis 9 PresseFG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer 20003079), CC BY 4.0. Dokumentnummern der zitierten
Bestimmungen: § 1 (`NOR40257606`), § 2 (`NOR40257607`), § 3 (`NOR40257608`), § 5 (`NOR40048052`), § 6 (`NOR40048053`),
§ 7 (`NOR40048054`), § 8 (`NOR40162280`), § 9 (`NOR40257610`), § 12 (`NOR40257613`). Gerechnet wird nur die Fassung von 2026;
die Fassungen davor und die Übergangsregeln des § 12 bleiben ungeprüft (siehe Geltungsbeginn).

Zitate (Wortlaut der geltenden Fassung, gekürzt mit „[…]“):

* **§ 2 Abs 1 Z 2 PresseFG:** „Tageszeitungen müssen zumindest 240mal, Wochenzeitungen zumindest 41mal jährlich erscheinen und der
  Großteil der Auflage muss in Österreich, vorwiegend im freien Verkauf oder im Abonnementbezug, erhältlich sein;“
* **§ 2 Abs 1 Z 3 PresseFG:** „[…] müssen bei Einbringung des Ansuchens auf Zuteilung von Fördermitteln seit einem halben Jahr
  regelmäßig erscheinen und in dieser Zeit die Voraussetzungen für die Förderung erfüllt haben;“
* **§ 2 Abs 1 Z 4 PresseFG:** „Tageszeitungen müssen nachprüfbar eine verkaufte Auflage von mindestens 10 000 Stück bundesweit oder
  6 000 Stück in einem Bundesland je Nummer aufweisen und müssen mindestens sechs hauptberuflich tätige Journalisten beschäftigen;“
* **§ 2 Abs 1 Z 5 PresseFG:** „Wochenzeitungen müssen nachprüfbar eine verkaufte Auflage von mindestens 5 000 Stück je Nummer
  aufweisen und müssen mindestens zwei hauptberuflich tätige Journalisten beschäftigen;“
* **§ 2 Abs 2 PresseFG:** „Die Voraussetzungen des Abs. 1 Z 4 und 5 entfallen bei Druckschriften, die in einer Sprache der
  Volksgruppen gemäß Art. 8 Abs. 2 B-VG herausgegeben werden.“
* **§ 3 Abs 1 PresseFG:** „Ansuchen um Zuteilung von Fördermitteln sind innerhalb der ersten drei Monate eines Kalenderjahres
  bei der KommAustria über ein bereitgestelltes Online-Formular einzubringen.“
* **§ 5 Abs 2 PresseFG:** „Die für die Zwecke der Vertriebsförderung gemäß diesem Abschnitt bereitgestellten Mittel sind im
  Verhältnis 54 zu 46 zwischen Tageszeitungen und Wochenzeitungen aufzuteilen.“
* **§ 6 Abs 2 PresseFG:** „[…] Werden von einem Verleger mehrere Tageszeitungen verlegt, die jede für sich die Voraussetzungen für
  die Vertriebsförderung erfüllt, so verringert sich der Förderungsbetrag für die Tageszeitung mit der zweithöchsten im
  Abonnement verbreiteten Exemplaranzahl um 20 vH, für die mit der dritthöchsten um 40 vH, für die mit der vierthöchsten um
  60 vH, für die mit der fünfthöchsten um 80 vH. Werden vom selben Verleger noch weitere Tageszeitungen verlegt, sind diese nicht
  mehr zu fördern.“
* **§ 7 Abs 1 PresseFG:** „Die Förderung wird Wochenzeitungen, sofern sie die Voraussetzungen des Abschnittes I erfüllen, für die
  ersten 15 000 im Abonnement verbreiteten Exemplare (inklusive Groß- und Mitgliederabonnements) zuerkannt.“
* **§ 7 Abs 3 PresseFG:** „[…] Der Faktor A, der für die ersten vollen 1 000 Exemplare den Wert 0,015 hat, verringert sich bei
  jedem Tausenderschritt linear um den Wert 0,001. Das jeweilige Produkt ist mit der Anzahl der jährlichen Nummern zu
  multiplizieren. […] Es werden nur volle Tausenderpakete gefördert.“
* **§ 8 Abs 2 PresseFG:** „Eine Förderung nach diesem Abschnitt erhalten Tageszeitungen, deren verkaufte Auflage pro Nummer im
  Jahresdurchschnitt auf das gesamte Bundesgebiet bezogen 100 000 Stück nicht übersteigt, deren jährlicher Seitenumfang nicht zu
  mehr als der Hälfte aus Anzeigen besteht und die mindestens 12 hauptberuflich tätige Journalisten beschäftigen.“
* **§ 8 Abs 5 PresseFG:** „1. Jede förderungswürdige Zeitung erhält einen Sockelbetrag von 500 000 €. 2. Die restlichen
  Fördermittel werden verteilt, indem die verkaufte Auflage im regionalen Hauptverbreitungsgebiet, höchstens jedoch 25 000, mit
  der Anzahl der jährlichen Nummern multipliziert wird. […]“
* **§ 9 Abs 2 PresseFG:** „Die Auszahlung sämtlicher Förderungen erfolgt in zwei gleich hohen Teilbeträgen. Der zweite
  Teilbetrag ist spätestens im November des jeweiligen Jahres zur Auszahlung zu bringen.“

Rechtsprechung: Abfrage nach dem Titel „Presseförderungsgesetz“ (Vwgh, Lvwg, Vfgh, 29. Dezember 2026): keine Rechtssätze zu
diesem Gesetz verzeichnet. Entscheidungstexte und Justiz sind nicht abgefragt. Die Abfrage nach einzelnen Paragraphen (etwa
„§ 8 Abs 2 PresseFG“) ist nicht gemacht; „keine Rechtsprechung“ heißt hier also nur: unter dem Titel nichts gefunden.

## Geltungsbeginn

Die Funktionen rechnen die Fassung von 2026. Die heutige Fassung von § 2 gilt seit dem 1. Jänner 2024 (RIS, `NOR40257607`;
§ 12 Abs 12 für § 2 Abs 8). `voraussetzungenFuer` gibt für davor `offen` zurück, nicht das Ergebnis nach heutigem Text. Die Übergangsregeln des § 12 Abs 1 bis 8a (Förderungen
2003 bis 2019) und die außer Kraft getretenen §§ 12a bis 17 sind nicht modelliert. Das Ansuchen nach § 3 Abs 1 wird ab 2024
gerechnet, die zweite Rate des § 9 Abs 2 ebenso (davor `offen`).

## Fristenden

Der Text sagt nichts zum Wochenende. Beim Ansuchen (§ 3 Abs 1) rückt ein letzter Tag am Samstag, Sonntag oder Feiertag auf
den nächsten Werktag (§ 33 Abs 2 AVG oder Art 5 EuFrÜb, beide verschieben). Bei der zweiten Rate (§ 9 Abs 2) ist offen, ob
das Ende rückt: bis zum 30. November `ja`, nach dem nächsten Werktag `nein`, dazwischen `offen`.

## Befunde

* `anteile_54_46`: Die Vertriebsmittel teilen sich 54 zu 46 auf; bei Vielfachen von 100 Cent gehen sie genau auf.
* `tagesBetrag`: Die Kürzung nach § 6 Abs 2 wirkt auf den Betrag des Rangs nach der Exemplarzahl. Ab dem sechsten Titel
  desselben Verlegers gibt es keine Förderung (`nichtGefoerdert`); ein Rang über der Zahl der Zeitungen ist `unmoeglich`.
* `wochenwert_lesarten_verschieden`: Der Faktor A des § 7 Abs 3 lässt zwei Lesarten zu (Gesamtfaktor nach dem Tausenderschritt des letzten
  Exemplars oder Faktor je Tausenderpaket). Sie stimmen bei 1 000 Exemplaren überein und unterscheiden sich bei 2 000.
  Das Modell entscheidet nicht, sondern nimmt die Lesart als Eingabe.
* `restPunkte`: Die Auflage im Hauptverbreitungsgebiet wird bei § 8 Abs 5 Z 2 auf 25 000 gekappt; darüber hinaus wirkt
  sie nicht (Beispiel).

## Nicht modelliert

* Anteile (Auflage, Anzeigen, Gratis) sind ganze Zahlen in Stück oder vH; Bruchteile wie 50,4 vH sind nicht eingegeben (der Text
  sagt dazu nichts; Eingaben sind ganze Zahlen, Bruchteile über einer Höchstgrenze werden aufgerundet).
* § 2 Abs 1 Z 1 (Inhalt über den Kreis der Fachpresse, Kundenzeitschriften, Interessenvertretungen; eigenständig gestaltete
  Beiträge) und Z 4 zweiter Halbsatz (Verkaufspreis „nicht erheblich unter“ vergleichbaren): Wertungen, als Eingaben
  `inhaltWertung`, `eigenstaendigWertung` und `preisWertung` übernommen.
* § 2 Abs 3 bis 7 (Auflagenmitteilung, Branchenbestätigung, Eigentumsoffenlegung, Kopfblätter als Stammblatt): nicht gerechnet.
* § 2 Abs 8 (Aufrufe, Befürwortung von Gewalt, Aufstachelung zu Hass) und Abs 8a (journalistische Sorgfalt): Wertung
  `ausschlussWertung`; Abs 8b (rechtskräftige Verurteilung) als Eingabe `verurteilung`.
* § 2 Abs 9 und § 9 Abs 2 Satz 3 (Rückforderung bei Wegfall der Förderungswürdigkeit): nicht gerechnet.
* § 3 Abs 2 (RTR-GmbH), § 4 (Presseförderungskommission, Gutachten, Mehrheiten), § 4 Abs 5 (niedrigerer Betrag bei einstimmiger
  Empfehlung): Ermessen des Gremiums.
* § 6 Abs 2: die Frage, ob eine gekürzte Summe an die übrigen Zeitungen verteilt wird, ist im Text nicht geregelt. Gerechnet
  wird der Betrag des Rangs ohne Umverteilung (`tagesBetrag`), das ist eine Lesart.
* § 6 Abs 2 (Medienverbund nach § 2 Z 7 Privatradiogesetz): die Gruppierung gleicher Verbünde ist Eingabe des Aufrufers.
* § 7 Abs 3 (Verteilungsschlüssel, der die Werte auf den Topf verteilt): die Werte sind vor dem Schlüssel, in Milli-Euro je Nummer.
* § 7 Abs 2 (Kürzung der Wochenzeitungen desselben Verlegers um dieselben vH wie in § 6 Abs 2): die Tabelle `kuerzungRest` ist
  nur bei den Tageszeitungen angewandt; der Wochenwert wird hier nicht gekürzt.
* § 8 Abs 3 und 4: die Marktführerschaft und der Fall des Abs 3 Satz 3 sind Tatsachen-Eingaben von `besondereFoerderung`.
* § 8 Abs 4 (regionales Hauptverbreitungsgebiet): Eingabe.
* § 9 Abs 2 Satz 3 (kein Teilbetrag, wenn die Zeitung nicht mehr verlegt wird): eine Tatsache, im Modell nicht als Funktion geführt.
* § 8 Abs 5 Z 1 (Sockelbetrag 500 000 € je Zeitung): eine Zahl in Euro; sie ist nicht mit den Stück-Werten des Z 2 verrechnet.

## Stellen ohne Rechenregel

@nicht-modelliert 20003079/p1/abs1: Ziel der Förderung
@nicht-modelliert 20003079/p1/abs2: Ziel der Förderung
@nicht-modelliert 20003079/p1/abs3: Ziel der Förderung
@nicht-modelliert 20003079/p12/abs1: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20003079/p12/abs2: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20003079/p12/abs3: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20003079/p12/abs4: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20003079/p12/abs5: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20003079/p12/abs6: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20003079/p12/abs7: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20003079/p12/abs8: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20003079/p12/abs8a: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20003079/p12/abs9: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20003079/p12/abs10: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20003079/p12/abs11: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20003079/p12/abs12: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20003079/p2/abs3: Nachweise, Auflagenmitteilung und Ausschluss: als Eingaben übernommen oder nicht gerechnet
@nicht-modelliert 20003079/p2/abs4: Nachweise, Auflagenmitteilung und Ausschluss: als Eingaben übernommen oder nicht gerechnet
@nicht-modelliert 20003079/p2/abs5: Nachweise, Auflagenmitteilung und Ausschluss: als Eingaben übernommen oder nicht gerechnet
@nicht-modelliert 20003079/p2/abs6: Nachweise, Auflagenmitteilung und Ausschluss: als Eingaben übernommen oder nicht gerechnet
@nicht-modelliert 20003079/p2/abs7: Nachweise, Auflagenmitteilung und Ausschluss: als Eingaben übernommen oder nicht gerechnet
@nicht-modelliert 20003079/p2/abs8: Nachweise, Auflagenmitteilung und Ausschluss: als Eingaben übernommen oder nicht gerechnet
@nicht-modelliert 20003079/p2/abs8a: Nachweise, Auflagenmitteilung und Ausschluss: als Eingaben übernommen oder nicht gerechnet
@nicht-modelliert 20003079/p2/abs9: Nachweise, Auflagenmitteilung und Ausschluss: als Eingaben übernommen oder nicht gerechnet
@nicht-modelliert 20003079/p3/abs2: Verfahren vor der RTR-GmbH
@nicht-modelliert 20003079/p5/abs1: Zweck der Vertriebsförderung
@nicht-modelliert 20003079/p6/abs1: Voraussetzungen der Verteilung: nicht gerechnet
@nicht-modelliert 20003079/p7/abs1: Verteilung der Wochenzeitungen: gerechnet wird Abs 3
@nicht-modelliert 20003079/p7/abs2: Verteilung der Wochenzeitungen: gerechnet wird Abs 3
@nicht-modelliert 20003079/p8/abs5: Verteilungsschlüssel: nicht gerechnet
@nicht-modelliert 20003079/p9/abs1: Gewährung je Kalenderjahr
-/
-- Modultabelle: §§ 2, 3, 5, 6, 7, 8, 9 PresseFG | `anteile_54_46`, `auflage_grenzen_pressefg`, `wochenwert_lesarten_verschieden`, `besondere_grenzen`, `ansuchen_und_rate_grenzen`

namespace AustrianLawLean.PresseFG.Foerderung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist)

/-! ## Abschnitt I: Voraussetzungen (§ 2 Abs 1, 2) -/

/-- Art der Zeitung: Tageszeitung oder Wochenzeitung (§ 2 Abs 1 Z 2, 4, 5). -/
inductive Art where
  | tages
  | woche
  deriving DecidableEq, Repr

/-- Tatsachen zu einem Presseorgan für § 2 Abs 1 und 2. Alle Zahlen natürlich. -/
structure Presseorgan where
  art : Art
  /-- § 2 Abs 1 Z 2: Erscheinungen je Jahr. -/
  erscheinungen : Nat
  /-- § 2 Abs 1 Z 2: Großteil der Auflage in Österreich erhältlich. -/
  grossteilInOesterreich : Bool
  /-- § 2 Abs 1 Z 3: seit einem halben Jahr regelmäßig erschienen. -/
  halbesJahr : Bool
  /-- § 2 Abs 1 Z 4, 5: verkaufte Auflage je Nummer (bundesweit). -/
  auflage : Nat
  /-- § 2 Abs 1 Z 4: verkaufte Auflage in einem Bundesland je Nummer (für die Tageszeitung). -/
  bundeslandAuflage : Nat
  /-- § 2 Abs 1 Z 4, 5: hauptberuflich tätige Journalisten. -/
  journalisten : Nat
  /-- § 2 Abs 2: in einer Sprache der Volksgruppen (entfallen Z 4 und 5). -/
  volksgruppenSprache : Bool
  /-- § 2 Abs 1 Z 6: Verleger ist eine Gebietskörperschaft oder ist mittelbar oder unmittelbar daran beteiligt
  (`true` schließt aus). -/
  verlegerOeffentlich : Bool
  /-- § 2 Abs 1 Z 3: in dieser Zeit von einem halben Jahr die Voraussetzungen erfüllt (Tatsache). -/
  sechsMonateErfuellt : Bool
  /-- § 2 Abs 1 Z 2: Vertrieb vorwiegend im freien Verkauf oder im Abonnementbezug (Tatsache). -/
  freierVerkaufOderAbo : Bool
  /-- § 2 Abs 1 Z 7: nicht nur von lokalem Interesse, Verbreitung und Bedeutung zumindest in einem Bundesland. -/
  ueberLokal : Bool
  /-- § 2 Abs 1 Z 1: über den Kreis der reinen Fachpresse hinaus, Information und Meinungsbildung (Wertung). -/
  inhaltWertung : AustrianLawLean.Grundlagen.Wertung.Wertung
  /-- § 2 Abs 1 Z 1 Satz 2: Der redaktionelle Teil besteht überwiegend aus eigenständig gestalteten Beiträgen. -/
  eigenstaendigWertung : AustrianLawLean.Grundlagen.Wertung.Wertung
  /-- § 2 Abs 1 Z 4, 5: Verkaufspreis nicht erheblich unter dem vergleichbarer Zeitungen (Wertung). -/
  preisWertung : AustrianLawLean.Grundlagen.Wertung.Wertung
  /-- § 2 Abs 8: Ausschlussgrund (Aufrufe, Befürwortung von Gewalt, Aufstachelung zu Hass; Wertung). -/
  ausschlussWertung : AustrianLawLean.Grundlagen.Wertung.Wertung
  /-- § 2 Abs 8b: Entfall der Förderwürdigkeit nach rechtskräftiger Verurteilung wegen einer Tat nach § 282a oder § 283 StGB
  oder dem Verbotsgesetz im Medium, im Kalenderjahr nach der Verurteilung; `nein`, wenn die Ausnahme des zweiten Satzes
  greift (Person außerhalb des Unternehmens ohne Sorgfaltsverstoß). -/
  verurteilung : AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ergebnis: `ausgeschlossen` heißt, eine Voraussetzung fehlt (feststehend oder nach einer Wertung `nein`); `offen`, eine
Wertung ist nicht entschieden. -/
inductive Ergebnis where
  | erfuellt
  | ausgeschlossen
  | offen
  deriving DecidableEq, Repr

/-- Die Tatsachen des § 2 Abs 1 Z 2 bis 7 und Abs 2. Bei Tageszeitungen gelten 240 Erscheinungen, bei Wochenzeitungen 41.
Z 4 und 5 (Auflage, Journalisten) entfallen bei Volksgruppen-Sprache. -/
def tatsachenOk (p : Presseorgan) : Bool :=
  (match p.art with
    | Art.tages => decide (240 ≤ p.erscheinungen)
    | Art.woche => decide (41 ≤ p.erscheinungen)) &&
  p.grossteilInOesterreich && p.freierVerkaufOderAbo && p.halbesJahr && p.sechsMonateErfuellt && !p.verlegerOeffentlich && p.ueberLokal &&
  (p.volksgruppenSprache ||
    (match p.art with
      | Art.tages => (decide (10000 ≤ p.auflage) || decide (6000 ≤ p.bundeslandAuflage)) &&
          decide (6 ≤ p.journalisten)
      | Art.woche => decide (5000 ≤ p.auflage) && decide (2 ≤ p.journalisten)))

/-- § 2 Abs 1, 2, 8 und 8b: feststehende Tatsachen schlagen offene Wertungen. Der Verkaufspreis (Z 4, 5) entfällt wie Auflage und
Journalisten bei Volksgruppen-Sprache (§ 2 Abs 2); dann ist die Preiswertung `ja`.
@key 20003079/p2/abs1, 20003079/p2/abs2, 20003079/p2/abs8b -/
def voraussetzungen (p : Presseorgan) : Ergebnis :=
  if p.auflage < p.bundeslandAuflage then Ergebnis.offen
  else if tatsachenOk p = false then Ergebnis.ausgeschlossen
  else match und p.inhaltWertung (und p.eigenstaendigWertung (und (if p.volksgruppenSprache then ja else p.preisWertung)
      (und (nicht p.ausschlussWertung) (nicht p.verurteilung)))) with
    | ja => Ergebnis.erfuellt
    | nein => Ergebnis.ausgeschlossen
    | offen => Ergebnis.offen

/-- Satz: Fehlt eine Tatsache, ist das Ergebnis ausgeschlossen, egal wie die Wertungen ausfallen. -/
theorem feststehend_schlaegt_offen_pressefg (p : Presseorgan) (hm : ¬ p.auflage < p.bundeslandAuflage)
    (h : tatsachenOk p = false) : voraussetzungen p = Ergebnis.ausgeschlossen := by
  unfold voraussetzungen
  simp [h, hm]

/-- Beispiel: eine Tageszeitung mit 250 Erscheinungen, 12 000 Exemplaren bundesweit, acht Journalisten, alle Wertungen ja. -/
def beispielTag : Presseorgan :=
  { art := Art.tages, erscheinungen := 250, grossteilInOesterreich := true, halbesJahr := true, auflage := 12000,
    bundeslandAuflage := 0, journalisten := 8, volksgruppenSprache := false, verlegerOeffentlich := false,
    sechsMonateErfuellt := true, freierVerkaufOderAbo := true,
    ueberLokal := true, inhaltWertung := ja, eigenstaendigWertung := ja, preisWertung := ja, ausschlussWertung := nein,
    verurteilung := nein }

example : voraussetzungen beispielTag = Ergebnis.erfuellt := by decide

/-- Ohne überwiegend eigenständige Beiträge (Z 1 Satz 2) oder nach rechtskräftiger Verurteilung (Abs 8b) ausgeschlossen;
unbekannt ist offen. -/
example : voraussetzungen { beispielTag with eigenstaendigWertung := nein } = Ergebnis.ausgeschlossen ∧
    voraussetzungen { beispielTag with eigenstaendigWertung := offen } = Ergebnis.offen ∧
    voraussetzungen { beispielTag with verurteilung := ja } = Ergebnis.ausgeschlossen := by decide

/-- Die heutige Fassung des § 2 gilt seit dem 1. Jänner 2024 (Stichtag als Kalenderjahr). Vor 2024 ist das Ergebnis `offen`, weil die
früheren Fassungen (zuletzt vom 25. Mai 2018 bis 31. Dezember 2023) nicht gerechnet sind. -/
def voraussetzungenFuer (stichtag : Nat) (p : Presseorgan) : Ergebnis :=
  if stichtag < 2024 then Ergebnis.offen else voraussetzungen p

/-- Beispiel: Für 2023 ist die Antwort offen, für 2024 gilt die heutige Fassung (hier erfüllt). -/
example : voraussetzungenFuer 2023 beispielTag = Ergebnis.offen ∧ voraussetzungenFuer 2024 beispielTag = Ergebnis.erfuellt := by
  decide

/-- Grenzen § 2 Abs 1 Z 2: Tageszeitung 240 Erscheinungen noch, 239 nicht. Wochenzeitung 41 noch, 40 nicht. -/
theorem erscheinungen_grenzen_pressefg :
    tatsachenOk { beispielTag with erscheinungen := 240 } = true ∧
    tatsachenOk { beispielTag with erscheinungen := 239 } = false ∧
    tatsachenOk { beispielTag with art := Art.woche, erscheinungen := 41, auflage := 5000, journalisten := 2 } = true ∧
    tatsachenOk { beispielTag with art := Art.woche, erscheinungen := 40, auflage := 5000, journalisten := 2 } = false := by
  decide

/-- Grenzen § 2 Abs 1 Z 4: 10 000 bundesweit oder 6 000 in einem Bundesland, je Nummer; sechs Journalisten. -/
theorem auflage_grenzen_pressefg :
    tatsachenOk { beispielTag with auflage := 10000 } = true ∧
    tatsachenOk { beispielTag with auflage := 9999, bundeslandAuflage := 6000 } = true ∧
    tatsachenOk { beispielTag with auflage := 9999, bundeslandAuflage := 5999 } = false ∧
    tatsachenOk { beispielTag with journalisten := 5 } = false := by
  decide

/-- Eine Auflage in einem Bundesland über der bundesweiten ist unmöglich: keine Entscheidung. -/
example : voraussetzungen { beispielTag with auflage := 6000, bundeslandAuflage := 7000 } = Ergebnis.offen := by decide

/-- § 2 Abs 2: Bei Volksgruppen-Sprache entfallen Auflage und Journalisten (Z 4 und 5). -/
example : tatsachenOk { beispielTag with auflage := 0, journalisten := 0, volksgruppenSprache := true } = true := by decide

/-! ## Vertriebsförderung (§ 5 bis 7) -/

/-- § 5 Abs 2: 54 vH der Vertriebsmittel für Tageszeitungen (abgerundet, Cent).
@key 20003079/p5/abs2 -/
def anteilTag (mittel : Nat) : Nat := mittel * 54 / 100

/-- § 5 Abs 2: 46 vH der Vertriebsmittel für Wochenzeitungen (abgerundet, Cent). -/
def anteilWoche (mittel : Nat) : Nat := mittel * 46 / 100

/-- § 5 Abs 2: Die Anteile 54 zu 46 gehen bei Vielfachen von 100 Cent genau auf. -/
theorem anteile_54_46 (k : Nat) : anteilTag (100 * k) = 54 * k ∧ anteilWoche (100 * k) = 46 * k := by
  unfold anteilTag anteilWoche
  omega

/-- § 6 Abs 2: Verbleibender Anteil in vH für den Rang des Titels bei einem Verleger nach der Exemplarzahl (1 = höchste).
Die Tabelle gilt bei § 7 Abs 2 nicht (dort zählt der errechnete Förderbetrag, Nicht modelliert).
Rang 1 wird nicht gekürzt, 2 um 20, 3 um 40, 4 um 60, 5 um 80 vH. Ab Rang 6 gibt es keine Förderung (`none`).
@key 20003079/p6/abs2/satz1 -/
def kuerzungRest (rang : Nat) : Option Nat :=
  match rang with
  | 1 => some 100
  | 2 => some 80
  | 3 => some 60
  | 4 => some 40
  | 5 => some 20
  | _ => none

/-- Ergebnis der Vertriebsförderung eines Titels: ein Betrag, keine Förderung mehr (ab dem sechsten Titel des Verlegers) oder
eine unmögliche Eingabe (Rang 0 oder höher als die Zahl aller förderungswürdigen Tageszeitungen). -/
inductive Vertrieb where
  | betrag (cent : Nat)
  | nichtGefoerdert
  | unmoeglich
  deriving DecidableEq, Repr

/-- § 6 Abs 2 (Tageszeitungen): gleichmäßige Verteilung des Topfs auf die `anzahl` förderungswürdigen Tageszeitungen (Cent,
abgerundet), danach die Kürzung des Rangs unter den Titeln desselben Verlegers. Lesart: die gekürzten Beträge werden nicht an
die anderen Zeitungen verteilt (der Text schweigt dazu). -/
def tagesBetrag (topf anzahl rang : Nat) : Vertrieb :=
  if rang = 0 ∨ anzahl < rang then .unmoeglich
  else match kuerzungRest rang with
    | some vh => .betrag (topf / anzahl * vh / 100)
    | none => .nichtGefoerdert

/-- Beispiel: Topf 1 000 000 Cent, acht Tageszeitungen: 125 000 je Zeitung, im zweiten Rang 100 000, im fünften 25 000, im
sechsten nichts; bei vier Zeitungen gibt es keinen fünften Titel. -/
example : tagesBetrag 1000000 8 1 = .betrag 125000 ∧ tagesBetrag 1000000 8 2 = .betrag 100000 ∧
    tagesBetrag 1000000 8 5 = .betrag 25000 ∧ tagesBetrag 1000000 8 6 = .nichtGefoerdert ∧
    tagesBetrag 1000000 4 5 = .unmoeglich := by decide

/-- Lesart A des § 7 Abs 3 (‚Faktor je Tausenderschritt des letzten Exemplars‘ bzw. ‚Gesamtfaktor‘): Die Zahl der
Exemplare wird mit einem einheitlichen Faktor multipliziert, der sich nach dem Tausenderschritt des letzten Exemplars richtet.
Lesart B: Jedes volle Tausenderpaket trägt seinen eigenen Faktor. -/
inductive Lesart where
  | gesamtfaktor
  | jePaket
  deriving DecidableEq, Repr

/-- § 7 Abs 3: Faktor A in Milli-Euro je Exemplar und Nummer. 0,015 € im ersten Tausenderpaket, je Schritt 0,001 € weniger
(`k` = Schritte, von 0 an). Die Kappung bei 15 000 Exemplaren sorgt dafür, dass `k` nie über 14 steigt.
@key 20003079/p7/abs3 -/
def faktorMilli (k : Nat) : Nat := 15 - k

/-- § 7 Abs 1 und 3: Nur volle Tausenderpakete, höchstens die ersten 15 000 Exemplare. -/
def gefoerdertExemplare (n : Nat) : Nat := min 15000 (n / 1000 * 1000)

/-- Wert je Nummer in Milli-Euro nach Lesart B (je Paket ein eigener Faktor). -/
def wertJePaket (n : Nat) : Nat :=
  (List.range (gefoerdertExemplare n / 1000)).foldl (fun s k => s + 1000 * faktorMilli k) 0

/-- Wert je Nummer in Milli-Euro nach Lesart A (ein Faktor für alle Exemplare). -/
def wertGesamtfaktor (n : Nat) : Nat :=
  let m := gefoerdertExemplare n
  if m = 0 then 0 else m * faktorMilli (m / 1000 - 1)

/-- Wert je Nummer nach der gewählten Lesart. Die Zahl wird vor dem Verteilungsschlüssel des § 7 Abs 3 angegeben. -/
def wertWoche (lesart : Lesart) (n : Nat) : Nat :=
  match lesart with
  | Lesart.gesamtfaktor => wertGesamtfaktor n
  | Lesart.jePaket => wertJePaket n

/-- Beispiel: 1 000 Exemplare ergeben nach beiden Lesarten 15 000 Milli-Euro (15 €). -/
example : wertWoche Lesart.gesamtfaktor 1000 = 15000 ∧ wertWoche Lesart.jePaket 1000 = 15000 := by decide

/-- Satz: Die Lesarten stimmen nicht überein, sobald ein zweites Tausenderpaket hinzukommt: bei 2 000 Exemplaren gibt Lesart A
28 000 Milli-Euro (2 000 × 0,014), Lesart B 29 000 (15 000 + 14 000). Der Text entscheidet das nicht. -/
theorem wochenwert_lesarten_verschieden :
    wertWoche Lesart.gesamtfaktor 2000 = 28000 ∧ wertWoche Lesart.jePaket 2000 = 29000 ∧
    wertWoche Lesart.gesamtfaktor 2000 ≠ wertWoche Lesart.jePaket 2000 := by
  decide

/-- Beispiel: 15 000 Exemplare ergeben nach Lesart B 120 000 Milli-Euro (1 000 × (15 + 14 + … + 1)), nach Lesart A 15 000
(15 000 × 0,001). Die Kappung wirkt: 16 000 Exemplare geben wie 15 000. -/
example : wertWoche Lesart.jePaket 15000 = 120000 ∧ wertWoche Lesart.gesamtfaktor 15000 = 15000 ∧
    wertWoche Lesart.jePaket 16000 = wertWoche Lesart.jePaket 15000 := by decide

/-! ## Besondere Förderung (§ 8) -/

/-- § 8 Abs 2: Tatsachen der Besonderen Förderung: Auflage im Jahresdurchschnitt bundesweit (Stück), Anteil der Anzeigen am
Seitenumfang (`anzeigenVH`, ganze vH, Bruchteile aufrunden: 50,4 vH sind als 51 einzugeben) und hauptberufliche Journalisten. -/
def besondereTatsachenOk (auflage anzeigenVH journalisten : Nat) : Bool :=
  decide (auflage ≤ 100000) && decide (anzeigenVH ≤ 50) && decide (12 ≤ journalisten)

/-- § 8 Abs 1 bis 3: Besondere Förderung, nur für Tageszeitungen (`art`). `allgemein` ist das Ergebnis der Voraussetzungen des Abschnitts I (`voraussetzungen`;
Lesart: sie gelten für jede Förderung), `national`/`regional` die Marktführerschaft, `zweiteNachNationaler` der Fall des
Abs 3 Satz 3 (zweitgrößte Zeitung im Bundesland, wenn dort die nationale Marktführerin auch regional führt), `bedeutung` die
Wertung des Abs 1 (besondere Bedeutung für die politische Meinungs- und Willensbildung).
@key 20003079/p8/abs1/satz1, 20003079/p8/abs2, 20003079/p8/abs3 -/
def besondereFoerderung (art : Art) (allgemein : Ergebnis) (auflage anzeigenVH journalisten : Nat)
    (national regional zweiteNachNationaler : Bool) (bedeutung : AustrianLawLean.Grundlagen.Wertung.Wertung) : Ergebnis :=
  if art == Art.woche || !besondereTatsachenOk auflage anzeigenVH journalisten || national || regional || zweiteNachNationaler then
    Ergebnis.ausgeschlossen
  else match allgemein, bedeutung with
    | .ausgeschlossen, _ => Ergebnis.ausgeschlossen
    | _, nein => Ergebnis.ausgeschlossen
    | .erfuellt, ja => Ergebnis.erfuellt
    | _, _ => Ergebnis.offen

/-- § 8 Abs 4 (Lesart, Gleichstand mitgerechnet): Marktführerin ist, wer mindestens so viele verkaufte Exemplare hat wie alle
anderen Tageszeitungen. Bei Gleichstand gibt es danach mehrere Führende; das ist eine Lesart.
@key 20003079/p8/abs4/satz1 -/
def nationalFuehrend (auflage : Nat) (andere : List Nat) : Bool := andere.all (fun x => decide (x ≤ auflage))

/-- Beispiel: 12 000 Stück über den Zahlen 11 000 und 9 000 sind national führend; bei 12 000 gegen 13 000 nicht. Gleichstand
(12 000 gegen 12 000) gilt nach der Lesart als führend. -/
example : nationalFuehrend 12000 [11000, 9000] = true ∧ nationalFuehrend 12000 [13000, 9000] = false ∧
    nationalFuehrend 12000 [12000] = true := by decide

/-- § 8 Abs 5 Z 2: Die restlichen Mittel richten sich nach der regionalen Auflage, höchstens 25 000, mal Nummern. Ergebnis
in Stück-Nummern (vor dem Verteilungsschlüssel). -/
def restPunkte (regionalAuflage nummern : Nat) : Nat := min regionalAuflage 25000 * nummern

/-- Beispiel: Auflage 30 000 zählt wie 25 000 (Kappung), bei 52 Nummern 1 300 000. Unter der Kappung zählt die echte Auflage. -/
example : restPunkte 30000 52 = 1300000 ∧ restPunkte 20000 52 = 1040000 := by decide

/-- Beispiel: 90 000 Stück, keine Marktführerin, Bedeutung bejaht: erfüllt; offene Bedeutung: offen; regional führend oder
zweite hinter der nationalen Marktführerin: ausgeschlossen. -/
example : besondereFoerderung .tages .erfuellt 90000 40 15 false false false ja = .erfuellt ∧
    besondereFoerderung .tages .erfuellt 90000 40 15 false false false offen = .offen ∧
    besondereFoerderung .tages .erfuellt 90000 40 15 false true false ja = .ausgeschlossen ∧
    besondereFoerderung .tages .erfuellt 90000 40 15 false false true ja = .ausgeschlossen ∧
    besondereFoerderung .tages .ausgeschlossen 90000 40 15 false false false ja = .ausgeschlossen ∧
    besondereFoerderung .woche .erfuellt 5000 40 12 false false false ja = .ausgeschlossen := by decide

/-- Grenzen § 8 Abs 2: genau 100 000 Stück, genau die Hälfte Anzeigen, genau zwölf Journalisten sind noch zulässig; eins mehr
bzw. weniger nicht. -/
theorem besondere_grenzen :
    besondereTatsachenOk 100000 50 12 = true ∧ besondereTatsachenOk 100001 50 12 = false ∧
    besondereTatsachenOk 100000 51 12 = false ∧ besondereTatsachenOk 100000 50 11 = false := by
  decide

/-! ## Auszahlung und Ansuchen (§ 3 Abs 1, § 9 Abs 2) -/

/-- § 3 Abs 1: Ansuchen innerhalb der ersten drei Monate des Kalenderjahres `jahr`. Vor 2024 (frühere Fassung) `offen`; auf
einem freien Tag rückt das Ende auf den nächsten Werktag.
@key 20003079/p3/abs1/satz1 -/
def ansuchenFristgerecht (jahr : Nat) (tag : Datum) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if jahr < 2024 then offen
  else if Datum.lt tag ⟨jahr, 1, 1⟩ then nein
  else antragsfrist ⟨jahr, 1, 1⟩ ⟨jahr, 3, 31⟩ tag

/-- § 9 Abs 2 Satz 1: zwei gleich hohe Teilbeträge. Lesart: bei ungerader Cent-Summe ist der Betrag der ersten Rate
abgerundet; der Text sagt dazu nichts.
@key 20003079/p9/abs2/satz1 -/
def teilbetrag (gesamt : Nat) : Nat := gesamt / 2

/-- § 9 Abs 2 Satz 2: Der zweite Teilbetrag ist spätestens im November des Jahres `jahr` auszuzahlen. Vor 2024 `offen`;
auf einem freien Tag offen bis zum nächsten Werktag.
@key 20003079/p9/abs2/satz2 -/
def zweiteRateFristgerecht (jahr : Nat) (tag : Datum) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if jahr < 2024 then offen else rechtzeitigMitOderOhneVerschiebung ⟨jahr, 11, 30⟩ tag

/-- Grenzen 2026: Der 31. März ist ein Dienstag, der 30. November ein Montag. Eine Zahlung im Jänner des Folgejahres ist zu
spät. 2024 war der 31. März ein Sonntag und der 1. April Ostermontag: bis 2. April `ja`. -/
theorem ansuchen_und_rate_grenzen :
    ansuchenFristgerecht 2026 ⟨2026, 3, 31⟩ = ja ∧ ansuchenFristgerecht 2026 ⟨2026, 4, 1⟩ = nein ∧
    ansuchenFristgerecht 2024 ⟨2024, 4, 2⟩ = ja ∧ ansuchenFristgerecht 2024 ⟨2024, 4, 3⟩ = nein ∧
    zweiteRateFristgerecht 2026 ⟨2026, 11, 30⟩ = ja ∧ zweiteRateFristgerecht 2026 ⟨2026, 12, 1⟩ = nein ∧
    zweiteRateFristgerecht 2026 ⟨2027, 1, 15⟩ = nein := by
  decide +kernel

/-- Beispiel: Gesamtbetrag 1 000 Cent ergibt zwei Teilbeträge von je 500. -/
example : teilbetrag 1000 = 500 ∧ 2 * teilbetrag 1000 = 1000 := by decide

/-- Grenzen § 2 Abs 1 Z 4 und 5 je Art: Tageszeitung sechs Journalisten; Wochenzeitung 5 000 Exemplare und zwei Journalisten. -/
theorem journalisten_grenzen_pressefg :
    tatsachenOk { beispielTag with journalisten := 6 } = true ∧
    tatsachenOk { beispielTag with art := Art.woche, auflage := 4999, journalisten := 2 } = false ∧
    tatsachenOk { beispielTag with art := Art.woche, auflage := 5000, journalisten := 1 } = false ∧
    tatsachenOk { beispielTag with art := Art.woche, auflage := 5000, journalisten := 2 } = true ∧
    voraussetzungen { beispielTag with auflage := 10000, bundeslandAuflage := 10000 } ≠ Ergebnis.offen := by decide

end AustrianLawLean.PresseFG.Foerderung

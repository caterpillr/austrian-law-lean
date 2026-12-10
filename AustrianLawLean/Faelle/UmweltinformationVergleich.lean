import AustrianLawLean.UIG.Verfahren
import AustrianLawLean.IFG.Zugang
import AustrianLawLean.IFG.Verfahren

/-!
# Fall: Emissionsdaten des Versorgers, UIG gegen IFG

**Fiktiver Fall zur Veranschaulichung, keine Entscheidung und kein Ausschnitt aus einer Akte.** Alle Rollen, Daten
und Zahlen sind erfunden.

## Sachverhalt

Eine Bürgerin ersucht am 4. Mai 2026 schriftlich um Auskunft zu Überschreitungen von
Emissionsgrenzwerten sowie um eine interne Mitteilung eines Referats und einen Projektbericht zu geplanten
Filteranlagen (mit einem von vornherein trennbaren technischen Anhang, der ein schutzwürdiges
Betriebsgeheimnis enthält, jedoch keine Kerndaten nach § 4 Abs 2 betrifft) bei zwei Rechtsträgern in
Angelegenheiten der Bundesgesetzgebung: Erstens bei einer landesgesetzlich eingerichteten
Bezirksverwaltungsbehörde als Vollzugsorgan des Bundes, zweitens bei einer börsennotierten
Energieversorgungs-AG, an der eine Stelle nach § 3 Abs 1 Z 1 bis 3 UIG zu 60 vH beteiligt ist und die
öffentliche Dienstleistungen im Zusammenhang mit der Umwelt erbringt (ohne behördliche Befugnis und ohne
benannte sachliche Aufsicht). Ein zweites Auskunftsersuchen derselben Bürgerin an eine
Wasserversorgungs-GmbH mit genau 50 vH Beteiligung (ohne sonstige Aufsicht oder Beherrschung) betrifft
einen reinen Bauvertrag ohne Umweltbezug (und ohne sonstige Sonderregelung nach § 16 IFG). Das Unternehmen
macht bei den Emissionen ein überwiegendes Betriebsgeheimnis geltend (auch Drohung mit Ansehensverlust),
übermittelt bis zum 8. Juni 2026 weder Auskunft noch Begründung zur Fristverlängerung und leitet das
Begehren am 18. Mai 2026 nach § 8 Abs 3 UIG an die Bezirksverwaltungsbehörde weiter; diese verlangt
außerdem 5,00 Euro Kostenersatz für die Bereitstellung der Kopien (angenommene angemessene Obergrenze
nach § 5 Abs 5 Satz 4 UIG: 10,00 Euro, ein Parameter des Modells; eine Bundesverordnung nach § 5 Abs 5
Satz 3 UIG wurde im RIS nicht gefunden).

Wie verhalten sich UIG und IFG hinsichtlich Anwendungsbereich (§ 16 IFG), Geheimnisschutz (§ 4 Abs 2
gegenüber § 6 Abs 2 UIG), Teilmitteilung (§ 5 Abs 3 UIG), Beteiligungsschwellen (50 vH gegen über 50 vH),
Antwortfristen, Kostenersatz und Rechtsschutz im Verweigerungsfall?

## Was der Fall zeigt

* **Vorrang des UIG und Schere bei Börsennotierung und 50-%-Schwelle:** Für Umweltinformationen ist das IFG
  nach § 16 IFG insoweit nicht anzuwenden, als das UIG eine besondere Informationszugangsregelung enthält
  (`teil1_vorrang_und_adressaten`; im Modell ist das ein Parameter des IFG-Moduls, `sonderregelung`, kein
  Ergebnis des UIG-Moduls). Die börsennotierte Versorgungs-AG mit 60 vH ist nach § 3 Abs 1 Z 4 UIG
  auskunftspflichtig (die Vermutung der Beherrschung ist unwiderlegt), während sie im IFG nach § 13 Abs 3
  ausgenommen wäre. Umgekehrt reicht bei einer nicht beaufsichtigten GmbH genau 50 vH Kapitalbeteiligung zwar
  im IFG (Art 22a Abs 3 B-VG), löst aber im UIG mangels Kapitalmehrheit noch keine Vermutung nach § 3 Abs 3
  Z 1 UIG aus; sonst kontrolliert wird die GmbH nach § 3 Abs 2 UIG laut Sachverhalt nicht (Wertungsannahmen in
  `wasserGmbH50`). Auch das landesgesetzlich eingerichtete Organ ist nach VwGH Ra 2022/07/0216 bei Bundeskompetenz nach dem
  UIG pflichtig.
* **Kerndaten schlagen Betriebsgeheimnisse, interne Mitteilungen bleiben ablehnbar:** Die
  Grenzwertüberschreitungen (§ 4 Abs 2 Z 4 UIG) müssen mitgeteilt werden, obwohl ein
  Betriebsgeheimnis nach § 6 Abs 2 Z 4 behauptet wird (VwGH Ra 2023/03/0110 L06); bloße
  Ansehensminderung begründet nach § 6 Abs 3 Satz 2 ohnehin kein Geheimnis (`teil2_kerndaten_und_schranken`).
  Betrifft das Begehren hingegen eine interne Mitteilung nach § 6 Abs 1 Z 1 UIG (ohne überwiegendes
  öffentliches Interesse nach Abs 4; die Gründe sind eng auszulegen), darf die Mitteilung auch bei
  Umweltinformationen unterbleiben. Nach VwGH 2006/07/0083 (X03, zu § 6 Abs 1 Z 4 UIG 1993; Übertragung auf die
  geltende Fassung ist eine Annahme) kommt es für „nicht abgeschlossen“ (§ 6 Abs 1 Z 4) ausschließlich darauf an,
  ob das Dokument fertig ist; ein fertiges Dokument ist nicht deshalb unabgeschlossen, weil es noch nicht
  veröffentlicht ist (Folgerung aus dem Rechtssatz).
* **Ein Monat gegen vier Wochen und verspätete Verlängerung (Lesart der Fristrechnung):** Ab dem 4. Mai 2026 endet
  die Frist im UIG nach der AVG-Verschiebungslesart (ab Einlangen, § 32 Abs 2 und § 33 Abs 2 AVG; der Wortlaut des
  § 5 Abs 6 nennt keinen Beginn) wegen Fronleichnam (4. Juni) am 5. Juni 2026, ohne Verschiebung am 4. Juni 2026,
  die Vierwochenfrist des IFG am 1. Juni 2026; eine erst am 8. Juni 2026 mitgeteilte Verlängerung greift im UIG
  in beiden Fristlesarten nicht mehr (`teil3_fristen_und_kosten`). Einsichtnahme vor Ort und öffentliche Register
  sind immer kostenlos.
* **Bescheid ohne Zweitantrag gegen VwG-Direktweg:** Verweigert die Versorgungs-AG die Auskunft, hat sie das
  Begehren nach § 8 Abs 3 UIG an die Bezirksverwaltungsbehörde weiterzuleiten oder die Bürgerin dorthin zu
  verweisen; die AG selbst erlässt keinen Bescheid. Eine Stelle mit Behördenqualität (hier die
  Bezirksverwaltungsbehörde als erste Adressatin) muss binnen zwei Monaten ab Einlangen des Begehrens
  (bis 6. Juli 2026; Säumnisbeschwerde ab 7. Juli 2026) einen Bescheid erlassen, ohne dass wie nach § 11 IFG ein
  zweiter schriftlicher Bescheidantrag nötig wäre (VwGH Ra 2018/07/0454; `teil4_rechtsschutz`).
* **Vertiefung — Teilmitteilung, Fristlauf nach Weiterleitung, Kostenersatz und § 16 IFG (`teil5_vertiefung`):**
  Beim Projektbericht zu den geplanten Filteranlagen (§ 2 Z 3 UIG, keine Kerndaten) zwingt der von vornherein
  trennbare Geschäftsgeheimnis-Anhang zur Teilmitteilung statt zur Vollablehnung (§ 5 Abs 3 UIG als
  richtlinienkonforme Anwendung / Analogie zu Art 4 Abs 4 RL 2003/4/EG, VwGH Ra 2018/07/0346 L01). Nach der
  Weiterleitung durch die AG am 18. Mai 2026 sprechen § 8 Abs 1 Satz 2 VwGVG, VwGH Ra 2018/07/0454 L01 und
  BVwG W113 2254514-1 für den Fristlauf ab Ersteinlangen (Ende 6. Juli 2026), während nach der unbelegten
  Gegenlesart ab Einlangen bei der Behörde erst der 20. Juli 2026 zählt: am 10. Juli bleibt die Säumnis offen
  (`offenWeiterleitungFrist`), ab 21. Juli ist sie nach beiden Lesarten gegeben. Die behördliche
  Kostenersatzforderung von 5,00 Euro bleibt ohne im RIS gefundene Verordnung offen (bei angenommener Obergrenze von 10,00 Euro; `KostenBeurteilung.offenOhneVerordnung`;
  Art 18 Abs 1 B-VG, § 5 Abs 5 Satz 3 bis 4 UIG). Beim reinen Bauvertrag ohne Umweltbezug bei der 50-vH-GmbH
  sperrt das Bundes-UIG das IFG nach § 16 IFG nicht (`uigSperrtNicht`). Alle in den Teilen 1 bis 5 gesetzten
  Wertungsannahmen (`Grundlagen.Wertung.Wertung`) stehen ausdrücklich im jeweiligen Satz-Docstring.

## Verwendete Normen

RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
UIG §§ 1–9a, 16 (`NOR40062552`, `NOR40062553`, `NOR40062554`, `NOR40062555`, `NOR40173087`, `NOR40209172`,
`NOR40062558`, `NOR40173089`, `NOR40062561`, `NOR40209173`, `NOR40062565`); B-VG Art 18 (`NOR40139660`),
Art 22a (`NOR40260260`), Art 131 (`NOR40260257`); VwGVG § 8 (`NOR40147921`); IFG §§ 1, 8, 11, 12, 13, 14, 16
(`NOR40260535`, `NOR40260542`, `NOR40260545`, `NOR40260546`, `NOR40260547`, `NOR40260548`, `NOR40260550`);
AVG §§ 32, 33 (`NOR12063019`, `NOR40254631`).

## Nicht modelliert

* Die konkrete Gewichtung der Einzelfallabwägung nach § 6 Abs 4 UIG sowie die neun Landes-UIG.
* Die behördliche Zuständigkeit innerhalb des Bundeslandes (§ 8 Abs 3) über den gesetzlichen
  Verweis auf Aufsichts- bzw. Bezirksverwaltungsbehörde hinaus sowie die Verweisungs-Alternative des § 8 Abs 3
  („oder den/die Informationssuchende/n an diese zu verweisen“).
* Die Fristrechnung der faktischen Phase (§ 5 Abs 6) und des Fristlaufs nach Weiterleitung (§ 8 Abs 3) sind
  als offene Lesarten nebeneinandergestellt (siehe `UIG/Zugang.lean`, `UIG/Verfahren.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.UmweltinformationVergleich

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.UIG.Begriff
open AustrianLawLean.UIG.Schranken
open AustrianLawLean.UIG.Zugang
open AustrianLawLean.UIG.Verfahren

/-- Die börsennotierte Energieversorgungs-AG mit 60 vH öffentlicher Beteiligung.
    **Wertungsannahmen:** `umweltOeffentlicheAufgabe := Wertung.ja` und `vermutungWiderlegt := Wertung.nein`
    (`unterAufsicht` und `sonstBeherrschenderEinfluss` bleiben `Wertung.offen`). -/
def energieAg : PrivatStelle :=
  { umweltOeffentlicheAufgabe := .ja, kapitalAnteilVH := 60,
    vermutungWiderlegt := .nein, boersennotiertOderAbhaengig := true }

/-- Eine Wasserversorgungs-GmbH mit genau 50 vH Kapitalanteil ohne sonstige Aufsicht oder Beherrschung.
    **Wertungsannahmen:** `umweltOeffentlicheAufgabe := Wertung.ja`, `unterAufsicht := Wertung.nein`,
    `sonstBeherrschenderEinfluss := Wertung.nein` (`vermutungWiderlegt` bleibt `Wertung.offen`). -/
def wasserGmbH50 : PrivatStelle :=
  { umweltOeffentlicheAufgabe := .ja, kapitalAnteilVH := 50,
    unterAufsicht := .nein, sonstBeherrschenderEinfluss := .nein }

/-- Teil 1: Gilt das UIG als besondere Zugangsregelung (`sonderregelung := true`, Parameter), ist das IFG nach
    § 16 IFG insoweit nicht anzuwenden; das Landesorgan und die börsennotierte AG sind nach UIG pflichtig
    (`Wertung.ja`), während die AG im IFG ausgenommen ist und die 50-%-GmbH nur im IFG erfasst ist (`Wertung.nein`
    im UIG unter den in `energieAg` und `wasserGmbH50` gesetzten Wertungsannahmen: unwiderlegte Kapitalmehrheit
    bei der AG, verneinte Aufsicht und verneinter sonstiger beherrschender Einfluss bei der GmbH). -/
theorem teil1_vorrang_und_adressaten :
    IFG.Zugang.entscheide (.verwaltung none) { sonderregelung := true } = .keinRecht .andereRegelung ∧
    informationspflichtig (.behoerdeOderAufsichtsorgan true) true = .ja ∧
    informationspflichtig (.privat energieAg) true = .ja ∧
    IFG.Pflicht.Privat.informationspflichtig
      { stiftungFondsAnstalt := false, rechnungshofKontrolle := true,
        beteiligungVH := 60, boersennotiertOderAbhaengig := true } = false ∧
    informationspflichtig (.privat wasserGmbH50) true = .nein ∧
    IFG.Pflicht.Privat.informationspflichtig
      { stiftungFondsAnstalt := false, rechnungshofKontrolle := true, beteiligungVH := 50 } = true := by
  decide

/-- Teil 2: Emissionsgrenzwertüberschreitungen (§ 4 Abs 2 Z 4) setzen sich gegen Geschäftsgeheimnisse
    durch; bloße Ansehensminderung begründet kein Geheimnis (§ 6 Abs 3 Satz 2, hier am Projektbericht außerhalb
    der Kerndaten geprüft, weil bei Emissionsdaten selbst § 6 Abs 2 wegen VwGH Ra 2020/07/0065 —
    `KernKategorie.emissionen` — ohnehin verdrängt wäre); interne Mitteilungen dürfen auch bei
    Umweltinformationen nach § 6 Abs 1 unterbleiben.
    **Wertungsannahmen:** `blossAbstrakteRechtsfrage := Wertung.nein`, `unklarOhnePraezisierung := Wertung.nein`;
    das behauptete Betriebsgeheimnis ist beim Beispiel der Kerndaten als schutzwürdig angenommen (`geschuetzt`,
    `rueckschlussMoeglich` und `nichtGeringfuegigerNachteil` jeweils `Wertung.ja`, dagegen
    `blossAnsehensminderung` `Wertung.nein`), ohne dass das bei Kerndaten das Ergebnis ändert; bei den Kerndaten
    (`kern := KernDatenLage.kern KernKategorie.grenzwertUeberschreitung`) und der
    Ansehensminderung (`kern := KernDatenLage.keine`, `Abs2.keine`, `blossAnsehensminderung := Wertung.ja`)
    jeweils `Abs1.keine` (`oeffentlichesInteresseUeberwiegt` bleibt jeweils `Wertung.offen`); bei der internen
    Mitteilung `interneMitteilung := Wertung.ja` und `oeffentlichesInteresseUeberwiegt := Wertung.nein`. -/
theorem teil2_kerndaten_und_schranken :
    let emission : Gegenstand := { kategorie := some .z2Faktoren, blossAbstrakteRechtsfrage := .nein }
    let projektbericht : Gegenstand := { kategorie := some .z3Massnahmen, blossAbstrakteRechtsfrage := .nein }
    let geheimnis : Abs2 :=
      { z4Geschaeftsgeheimnis :=
          { geschuetzt := .ja, rueckschlussMoeglich := .ja,
            nichtGeringfuegigerNachteil := .ja, blossAnsehensminderung := .nein } }
    entscheide (.privat energieAg)
      { gegenstand := emission,
        unklarOhnePraezisierung := .nein,
        schranken := { kern := .kern .grenzwertUeberschreitung, abs1 := Abs1.keine, abs2 := geheimnis } }
      = .mitteilung ∧
    entscheide (.privat energieAg)
      { gegenstand := projektbericht,
        unklarOhnePraezisierung := .nein,
        schranken := { kern := .keine, abs1 := Abs1.keine,
                       abs2 := { Abs2.keine with z4Geschaeftsgeheimnis :=
                         { geschuetzt := .ja, rueckschlussMoeglich := .ja,
                           nichtGeringfuegigerNachteil := .ja, blossAnsehensminderung := .ja } } } }
      = .mitteilung ∧
    entscheide (.privat energieAg)
      { gegenstand := emission,
        unklarOhnePraezisierung := .nein,
        schranken := { abs1 := { interneMitteilung := .ja },
                       oeffentlichesInteresseUeberwiegt := .nein } } = .ablehnungAbs1 := by
  decide

/-- Teil 3: Bei Einlangen am 4. Mai 2026 endet die Einmonatsfrist des UIG mit Verschiebung am 5. Juni 2026
    (vier Tage nach den vier Wochen des IFG am 1. Juni) und ohne Verschiebung am 4. Juni 2026; eine erst
    am 8. Juni mitgeteilte Verlängerung kommt in beiden Lesarten zu spät (geprüft in beiden Fristlesarten sowohl
    für `umfangOderKomplexitaet := Wertung.ja` als auch für `Wertung.offen`, allgemein
    `verspaetete_verlaengerung_unwirksam`); Einsicht vor Ort kostet null Cent. -/
theorem teil3_fristen_und_kosten :
    standardFristEnde kalender2026 ⟨2026, 5, 4⟩ = tagNr 2026 6 5 ∧
    IFG.Verfahren.zugangsfristEnde kalender2026 (tagNr 2026 5 4) = tagNr 2026 6 1 ∧
    geltendeFristEnde .mitAvg33Verschiebung kalender2026 ⟨2026, 5, 4⟩ .ja (some (tagNr 2026 6 8))
      = .fristEnde (tagNr 2026 6 5) ∧
    geltendeFristEnde .mitAvg33Verschiebung kalender2026 ⟨2026, 5, 4⟩ .offen (some (tagNr 2026 6 8))
      = .fristEnde (tagNr 2026 6 5) ∧
    geltendeFristEnde .ohneAvg33Verschiebung kalender2026 ⟨2026, 5, 4⟩ .ja (some (tagNr 2026 6 8))
      = .fristEnde (tagNr 2026 6 4) ∧
    geltendeFristEnde .ohneAvg33Verschiebung kalender2026 ⟨2026, 5, 4⟩ .offen (some (tagNr 2026 6 8))
      = .fristEnde (tagNr 2026 6 4) ∧
    kostenPruefung .einsichtVorOrt = .kostenlos := by
  decide

/-- Teil 4: Ohne Behördenqualität und Aufsicht geht der UIG-Rechtsbehelf ohne weiteren Antrag an die
    Bezirksverwaltungsbehörde; bei einer Stelle mit Behördenqualität ist ab dem 7. Juli 2026 die
    Säumnisbeschwerde wegen der zweimonatigen Bescheidpflicht ab Erstbegehren erhebbar (im IFG bräuchte eine
    Privat-GmbH dagegen keinen Bescheid, sondern einen VwG-Antrag nach Ablauf der Informationsfrist). -/
theorem teil4_rechtsschutz :
    bescheidZustaendigkeit false false false = .bezirksverwaltungsbehoerde ∧
    bescheidfristEnde kalender2026 ⟨2026, 5, 4⟩ = tagNr 2026 7 6 ∧
    saeumnisbeschwerdeErhebbar kalender2026 ⟨2026, 5, 4⟩ false (tagNr 2026 7 6) = false ∧
    saeumnisbeschwerdeErhebbar kalender2026 ⟨2026, 5, 4⟩ false (tagNr 2026 7 7) = true ∧
    IFG.Verfahren.privatAntragZulaessig kalender2026 (tagNr 2026 6 1) false
      (tagNr 2026 6 1) = false ∧
    IFG.Verfahren.privatAntragZulaessig kalender2026 (tagNr 2026 6 1) false
      (tagNr 2026 6 2) = true := by
  decide

/-- Teil 5 (Vertiefung): Beim Projektbericht zu den geplanten Filteranlagen (§ 2 Z 3 UIG, keine Kerndaten)
    ergibt der von vornherein trennbare Geschäftsgeheimnis-Anhang eine Teilmitteilung nach § 5 Abs 3 UIG
    (Analogie zu VwGH Ra 2018/07/0346 L01); nach Weiterleitung am 18. Mai 2026 an die Bezirksverwaltungsbehörde
    bleibt die Säumnis am 10. Juli 2026 offen (`offenWeiterleitungFrist`) und greift ab 21. Juli 2026 sicher;
    die behördliche Kostenersatzforderung von 5,00 Euro bleibt ohne im RIS gefundene Verordnung offen; und beim
    reinen Bauvertrag ohne Umweltbezug bei der 50-vH-GmbH sperrt das Bundes-UIG das IFG nicht (`uigSperrtNicht`).
    **Wertungsannahmen:** beim Projektbericht `blossAbstrakteRechtsfrage := Wertung.nein`,
    `unklarOhnePraezisierung := Wertung.nein`, `kern := KernDatenLage.keine`, `Abs1.keine`, schutzwürdiges
    Betriebsgeheimnis ohne bloße Ansehensminderung, `oeffentlichesInteresseUeberwiegt := Wertung.nein`,
    `nurTeilBetroffen := Wertung.ja`, `vonVornhereinTrennbar := Wertung.ja`; beim Kostenersatz
    `angemesseneObergrenzeCent := some 1000`; beim Bauvertrag `andereSonderregelung := Wertung.nein`
    (`blossAbstrakteRechtsfrage` bleibt `Wertung.offen`, weil `kategorie := none` bereits `Wertung.nein`
    festlegt). -/
theorem teil5_vertiefung :
    let geheim : Abs2 :=
      { z4Geschaeftsgeheimnis :=
          { geschuetzt := .ja, rueckschlussMoeglich := .ja,
            nichtGeringfuegigerNachteil := .ja, blossAnsehensminderung := .nein } }
    let bauvertrag : Gegenstand := { kategorie := none }
    entscheideMitAussonderung (.privat energieAg)
      { gegenstand := { kategorie := some .z3Massnahmen, blossAbstrakteRechtsfrage := .nein },
        unklarOhnePraezisierung := .nein,
        schranken := { kern := .keine, abs1 := Abs1.keine, abs2 := geheim,
                       oeffentlichesInteresseUeberwiegt := .nein } }
      { nurTeilBetroffen := .ja, vonVornhereinTrennbar := .ja } = .teilmitteilung ∧
    pruefeSaeumnisNachWeiterleitung kalender2026 ⟨2026, 5, 4⟩ ⟨2026, 5, 18⟩ false (tagNr 2026 7 10)
      = .offenWeiterleitungFrist ∧
    pruefeSaeumnisNachWeiterleitung kalender2026 ⟨2026, 5, 4⟩ ⟨2026, 5, 18⟩ false (tagNr 2026 7 21)
      = .saeumig ∧
    pruefeBereitstellungsKosten { betragCent := 500, angemesseneObergrenzeCent := some 1000 }
      = .offenOhneVerordnung ∧
    pruefeVerhaeltnisUigIfg { gegenstand := bauvertrag, uigStelle := .privat wasserGmbH50,
                              andereSonderregelung := .nein } = .uigSperrtNicht := by
  decide

end AustrianLawLean.Faelle.UmweltinformationVergleich

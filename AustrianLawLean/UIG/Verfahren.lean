import AustrianLawLean.UIG.Zugang
import AustrianLawLean.IFG.Zugang

/-!
# Rechtsschutz (§ 8 UIG), PRTR-Register (§ 9a UIG) und Vorrang vor dem IFG (§ 16 IFG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. UIG § 8 (`NOR40173089`), § 9a (`NOR40209173`);
IFG § 11 (`NOR40260545`), § 14 (`NOR40260548`), § 16 (`NOR40260550`); B-VG Art 131 (`NOR40260257`).

Zitate:
* **§ 8 Abs 1 UIG:** „Werden die verlangten Umweltinformationen nicht oder nicht im begehrten Umfang
  mitgeteilt, so ist hierüber ohne unnötigen Aufschub, spätestens aber zwei Monate nach Einlangen
  des Informationsbegehrens, ein Bescheid zu erlassen. Zuständig zur Erlassung des Bescheides ist die
  informationspflichtige Stelle soweit sie behördliche Aufgaben besorgt. Über gleichgerichtete
  Anträge kann unter einem entschieden werden.“
* **§ 8 Abs 3 UIG:** „Eine informationspflichtige Stelle im Sinne des § 3 Abs. 1, die zur Erlassung
  von Bescheiden nicht befugt ist, hat Anträge im Sinne des Abs. 1 ohne unnötigen Aufschub an die
  für die Führung der sachlichen Aufsicht zuständige Stelle, in sonstigen Fällen an die
  Bezirksverwaltungsbehörde, in deren Sprengel die informationspflichtige Stelle ihren Sitz hat,
  weiterzuleiten oder den/die Informationssuchende/n an diese zu verweisen.“
* **§ 8 Abs 4 UIG:** „Über Beschwerden in Rechtssachen in den Angelegenheiten des Art. 131 Abs. 2
  B-VG (unmittelbare Bundesverwaltung) erkennt das Verwaltungsgericht des Bundes; über Beschwerden
  in Rechtssachen in den übrigen Angelegenheiten erkennen die Verwaltungsgerichte der Länder.“
* **§ 8 Abs 5 UIG:** „Behauptet ein/eine Betroffene/r, durch die Mitteilung in seinen/ihren Rechten
  verletzt worden zu sein, so ist auf dessen/deren Antrag von der informationspflichtigen Stelle,
  soweit sie behördliche Aufgaben besorgt, hierüber ein Bescheid zu erlassen. Abs. 2 bis 4 sind
  sinngemäß anzuwenden.“
* **§ 9a Abs 4 UIG:** „Zehn Jahre nach der erstmaligen Einstellung der Informationen in das nationale
  PRTR hat das Umweltbundesamt ihre Löschung vorzunehmen.“
* **§ 16 IFG:** „Soweit in anderen Bundes- oder Landesgesetzen besondere Informationszugangsregelungen
  bestehen oder besondere öffentliche elektronische Register eingerichtet sind, ist dieses
  Bundesgesetz nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UIG §8" --gericht Vwgh` (acht Treffer, alle gelesen) und `ris.py judikatur "IFG §16" --gericht Vwgh`
(drei Treffer, die Entscheidung zu § 16 gelesen).
* **VwGH Ra 2018/07/0454** (ECLI:AT:VWGH:2019:RA2018070454.L01 und .L02), Rechtssätze: Nach dem Entfall des
  Antragserfordernisses durch BGBl. I Nr. 95/2015 ist nun schon das Informationsbegehren als Antrag auf
  Bescheiderlassung im Verweigerungsfall zu verstehen; damit unterscheidet sich die Rechtslage von § 4
  AuskunftspflichtG 1987, wonach weiterhin (erst) auf Antrag des Auskunftswerbers ein Bescheid zu erlassen ist
  (L01). Voraussetzung eines Bescheids bleibt, dass die Umweltinformationen nicht oder nicht im begehrten Umfang
  mitgeteilt werden (L01). Beantragt der Informationssuchende ausdrücklich einen bescheidmäßigen Abspruch,
  ist der Antrag in Bescheidform zu erledigen; hat die Behörde die Information nach ihrer Ansicht schon
  erteilt, ist er zurückzuweisen (L02). Der Vergleich mit § 11 Abs 1 IFG (gesonderter schriftlicher
  Bescheidantrag) ist der des Pakets, kein Satz der Rechtssätze (`bescheid_ohne_zweitantrag_gegen_ifg`).
* **VwGH Ra 2022/07/0216** (ECLI:AT:VWGH:2023:RA2022070216.L03): Bei Nichterlassung des Bescheides
  innerhalb der Entscheidungsfrist ist die Behörde mit einer Sachentscheidung in Verzug; das führt zur Zulässigkeit
  der Säumnisbeschwerde (`saeumnis_nach_zwei_monaten_ab_begehren`).
* **VwGH 2013/07/0081** (ECLI:AT:VWGH:2013:2013070081.X01): Die Beantwortungsfrist nach § 5 Abs 6 UIG hat keinen
  Bezug zum Inhalt eines Bescheids über die Abweisung des Begehrens; sie und ihre Erstreckung betreffen die
  faktische Informationserteilung oder -verweigerung vor dem Verfahren nach § 8.
* **VwGH Ra 2026/09/0019** (10. 9. 2026, ECLI:AT:VWGH:2026:RA2026090019.L05), Rechtssatz zu § 16 IFG: Das IFG
  ist insoweit nicht anzuwenden, als in einem Landesgesetz eine besondere Informationszugangsregelung
  besteht; eine Regelung, die den Zugang nur ausschließt (dort eine Verschwiegenheitspflicht), ist keine
  „Informationszugangsregelung“ im Sinn des § 16 IFG. Das UIG regelt Zugang und Verfahren (§§ 4, 5, 8) und ist
  deshalb nach dem Wortlaut „soweit“ eine solche Regelung; eine Entscheidung, die das ausspricht, fand sich nicht.

## Befunde

* **Bescheid ohne zweiten Antrag (`bescheid_ohne_extra_antrag`, `bescheid_ohne_zweitantrag_gegen_ifg`,
  `rechtsschutz_uig_vs_ifg`):** Nach § 11 Abs 1 IFG muss der Bürger nach Verweigerung erst einen
  gesonderten schriftlichen Bescheidantrag stellen (`IFG.Verfahren.kein_bescheid_ohne_schriftlichen_antrag`),
  und gegen private Stellen des IFG gibt es gar keinen Bescheid (§ 14 IFG, unmittelbarer Antrag beim
  Verwaltungsgericht binnen vier Wochen nach Ablauf der Informationsfrist). Nach § 8 Abs 1 UIG löst schon die
  Nichtmitteilung den Bescheidanspruch binnen zwei Monaten ab dem ursprünglichen Informationsbegehren aus; eine
  nicht bescheidbefugte Stelle (etwa ein kontrolliertes Privatunternehmen) hat den Vorgang nach § 8 Abs 3
  UIG an die Aufsichtsbehörde oder die Bezirksverwaltungsbehörde zu leiten. Welche Frist dann für die
  Bescheiderlassung durch diese Behörde gilt, sagt § 8 nicht (nicht modelliert).
* **§ 16 IFG lässt dem UIG den Vorrang, soweit es reicht (`IFG.Zugang.sonderregelung_geht_vor`,
  `rechtsschutz_uig_vs_ifg`):** Liegt eine Umweltinformation im Anwendungsbereich des UIG, ist das IFG
  nach § 16 IFG insoweit nicht anzuwenden, als das UIG eine besondere Informationszugangsregelung enthält
  (`IFG.Zugang.Ausgang.keinRecht .andereRegelung`). Dass das UIG eine solche Regelung ist, ist hier Parameter
  (`sonderregelung`), nicht das Ergebnis einer Prüfung; was das UIG nicht regelt, bleibt nach dem Wortlaut beim IFG
  (nicht modelliert).
* **Unmittelbare Bundesverwaltung vs. Landesverwaltungsgericht (`unmittelbare_bundesverwaltung_bvwg`):**
  Nach § 8 Abs 4 UIG entscheidet das Bundesverwaltungsgericht in Angelegenheiten des Art 131 Abs 2 B-VG,
  in den übrigen (einschließlich mittelbarer Bundesverwaltung) das Verwaltungsgericht des Landes.
* **Zehn-Jahres-Löschfrist im PRTR (`prtr_loeschfrist_grenze`):** Nach neun vollen Jahren ist die Löschung noch
  nicht fällig, nach zehn Jahren ist sie vorzunehmen (§ 9a Abs 4). Lesart: Die Zehnjahresfrist wird in vollen
  Jahren ab der erstmaligen Einstellung gezählt; das Gesetz sagt nichts zur Fristrechnung.

**Sätze, die nur eine Definition entfalten:** `bescheid_ohne_extra_antrag`, `unmittelbare_bundesverwaltung_bvwg`,
`prtr_loeschfrist_grenze` und `rechtsschutz_uig_vs_ifg` (zweiter Teil) entfalten `bescheidZustaendigkeit`,
`beschwerdeGericht` und `prtrStatusNachJahren`. Den Gegensatz zum IFG zeigt erst
`bescheid_ohne_zweitantrag_gegen_ifg` (UIG-Säumnisbeschwerde ohne Zweitantrag, IFG nicht).

**Annahmen und Lesarten:** (1) Ob eine Stelle behördliche Aufgaben im Sinn des § 8 Abs 1 Satz 2 besorgt und ob
eine Sache der unmittelbaren Bundesverwaltung vorliegt, sind Parameter. (2) Die Bescheidfrist von zwei Monaten
rechnet `AVG.Fristen` (§ 32 Abs 2, § 33 Abs 2 AVG; § 8 Abs 2 UIG erklärt das AVG für das Bescheidverfahren für
anwendbar). Dass § 33 Abs 2 AVG auch die Entscheidungsfrist der Behörde verschiebt, ist eine Anwendung und keine
Aussage des UIG; geprüft ist sie nicht (wie im Modul `IFG/Verfahren.lean`). (3) Die Frist des § 8 Abs 1 beginnt
mit dem Einlangen des Begehrens bei der informationspflichtigen Stelle (Wortlaut). Bei einer Weiterleitung nach
Abs 3 sagt das Gesetz nicht, wann sie bei der Aufsichts- oder Bezirksverwaltungsbehörde endet.

## Nicht modelliert

* Beschwerdevorentscheidung und Verfahren vor dem Verwaltungsgericht (§§ 14 ff VwGVG), Revision an
  den VwGH, Verordnungsdetails zum nationalen PRTR (§ 9a Abs 1 bis 3).
* Die konkrete Zuständigkeit und das weitere Fristende nach Weiterleitung (§ 8 Abs 3) an die
  Aufsichts- bzw. Bezirksverwaltungsbehörde.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UIG.Verfahren

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.VwGVG.Beschwerde
open AustrianLawLean.UIG.Begriff
open AustrianLawLean.UIG.Zugang

/-- Behördlicher Rechtsschutzweg bei Nicht- oder Teilmitteilung nach § 8 Abs 1 und 3 UIG. -/
inductive BescheidZustaendigkeit where
  /-- Kein Bescheid in der Sache, weil die Behörde die Information im begehrten Umfang für vollständig erteilt
      hält (VwGH Ra 2018/07/0454 L01, L02). Hat der Informationssuchende ausdrücklich einen bescheidmäßigen
      Abspruch beantragt, ist der Antrag nach L02 durch Bescheid zurückzuweisen (das Modell bildet das nicht
      ab). -/
  | vollErteiltKeinSachbescheid
  /-- § 8 Abs 1 Satz 2: Die informationspflichtige Stelle besorgt behördliche Aufgaben und erlässt den
      Bescheid selbst. -/
  | stelleSelbst
  /-- § 8 Abs 3 erste Alternative: Nicht bescheidbefugte Stelle leitet an die für die Führung der
      sachlichen Aufsicht zuständige Stelle weiter (oder verweist dorthin). -/
  | aufsichtsbehoerde
  /-- § 8 Abs 3 zweite Alternative: In sonstigen Fällen Weiterleitung an bzw. Verweis auf die
      Bezirksverwaltungsbehörde am Sitz der Stelle. -/
  | bezirksverwaltungsbehoerde
  deriving DecidableEq, Repr

/-- § 8 Abs 1 und 3 UIG: Welches Organ ist im Verweigerungsfall zur Bescheiderlassung berufen?
    Anders als § 11 Abs 1 IFG bedarf es seit BGBl. I Nr. 95/2015 keines gesonderten Bescheidantrags
    (VwGH Ra 2018/07/0454); darum hat die Funktion keinen Parameter dafür. `vollErteilt` ist die Ansicht der
    Behörde, dass sie die Information schon im begehrten Umfang erteilt hat. -/
def bescheidZustaendigkeit (vollErteilt bescheidbefugt sachlicheAufsichtVorhanden : Bool) :
    BescheidZustaendigkeit :=
  if vollErteilt then .vollErteiltKeinSachbescheid
  else if bescheidbefugt then .stelleSelbst
  else if sachlicheAufsichtVorhanden then .aufsichtsbehoerde
  else .bezirksverwaltungsbehoerde

/-- Befund (VwGH Ra 2018/07/0454 L01), Definitionssatz: Ist die Information nach Ansicht der Behörde nicht oder
    nicht im begehrten Umfang erteilt, endet das Begehren nie im Zustand ohne Bescheid in der Sache (Bescheid,
    Weiterleitung oder Verweis). Dass dafür kein zweiter Antrag nötig ist, steckt darin, dass
    `bescheidZustaendigkeit` keinen Parameter dafür hat; gegen das IFG zeigt das
    `bescheid_ohne_zweitantrag_gegen_ifg`. -/
theorem bescheid_ohne_extra_antrag (bescheidbefugt aufsicht : Bool) :
    bescheidZustaendigkeit false bescheidbefugt aufsicht ≠ .vollErteiltKeinSachbescheid := by
  cases bescheidbefugt <;> cases aufsicht <;> decide

/-- § 8 Abs 1 Satz 1 UIG: Ende der zweimonatigen Bescheidfrist ab Einlangen des Informationsbegehrens. -/
def bescheidfristEnde (k : Kalender) (begehrenEingelangt : Datum) : Tag :=
  fristEndeMonate k begehrenEingelangt 2

/-- § 8 Abs 1 Satz 1 UIG iVm VwGH Ra 2022/07/0216 L03: Wann ist die Säumnisbeschwerde wegen
    Nichterlassung des UIG-Bescheids erhebbar? -/
def saeumnisbeschwerdeErhebbar (k : Kalender) (begehrenEingelangt : Datum) (bescheidErlassen : Bool)
    (heute : Tag) : Bool :=
  !bescheidErlassen && saeumnisErhebbar k begehrenEingelangt 2 0 bescheidErlassen heute

/-- Befund (§ 8 Abs 1 UIG, VwGH Ra 2022/07/0216 L03; Fristrechnung nach den Annahmen): Bei Einlangen am
    4. Mai 2026 enden zwei Monate am Montag, 6. Juli 2026 (der 4. Juli war ein Samstag): Am 6. Juli 2026 noch
    keine Säumnis, ab 7. Juli 2026 Säumnisbeschwerde erhebbar. -/
theorem saeumnis_nach_zwei_monaten_ab_begehren :
    bescheidfristEnde kalender2026 ⟨2026, 5, 4⟩ = tagNr 2026 7 6 ∧
    saeumnisbeschwerdeErhebbar kalender2026 ⟨2026, 5, 4⟩ false (tagNr 2026 7 6) = false ∧
    saeumnisbeschwerdeErhebbar kalender2026 ⟨2026, 5, 4⟩ false (tagNr 2026 7 7) = true := by
  decide

/-- Zuständiges Verwaltungsgericht für die Beschwerde gegen den Bescheid (§ 8 Abs 4 UIG). -/
inductive Verwaltungsgericht where
  /-- Bundesverwaltungsgericht (unmittelbare Bundesverwaltung, Art 131 Abs 2 B-VG). -/
  | bvwg
  /-- Verwaltungsgericht des Landes (übrige Angelegenheiten). -/
  | lvwg
  deriving DecidableEq, Repr

/-- § 8 Abs 4 UIG: Zuständiges Verwaltungsgericht. -/
def beschwerdeGericht (unmittelbareBundesverwaltung : Bool) : Verwaltungsgericht :=
  if unmittelbareBundesverwaltung then .bvwg else .lvwg

/-- § 8 Abs 4 UIG: Nur in unmittelbarer Bundesverwaltung entscheidet das BVwG. -/
theorem unmittelbare_bundesverwaltung_bvwg :
    beschwerdeGericht true = .bvwg ∧ beschwerdeGericht false = .lvwg := by
  decide

/-- § 8 Abs 5 UIG: Ein durch Mitteilung möglicherweise in seinen Rechten Betroffener erhält auf Antrag
    ebenfalls einen Bescheid, sofern das Informationsbegehren mitgeteilt wird und die Stelle
    behördliche Aufgaben besorgt. -/
def betroffenenBescheidanspruch (mitteilungErfolgt antragBetroffener behoerdlich : Bool) : Bool :=
  mitteilungErfolgt && antragBetroffener && behoerdlich

/-- § 9a Abs 4 UIG: Löschungsstatus von Informationen im nationalen PRTR nach vollen Jahren seit
    erstmaliger Einstellung. -/
inductive PrtrStatus where
  /-- Die Löschung ist noch nicht fällig. -/
  | behalten
  /-- Die zehn Jahre sind um, das Umweltbundesamt hat die Löschung vorzunehmen. -/
  | loeschen
  deriving DecidableEq, Repr

/-- § 9a Abs 4 UIG: Zehn Jahre nach erstmaliger Einstellung ist die Löschung vorzunehmen. Lesart: gezählt in
    vollen Jahren. -/
def prtrStatusNachJahren (volleJahre : Nat) : PrtrStatus :=
  if 10 ≤ volleJahre then .loeschen else .behalten

/-- § 9a Abs 4 UIG: Beidseitige Grenzabsicherung der zehnjährigen PRTR-Frist nach der Lesart in vollen Jahren:
    nach 9 Jahren ist die Löschung noch nicht fällig, nach 10 Jahren ist sie vorzunehmen. -/
theorem prtr_loeschfrist_grenze :
    prtrStatusNachJahren 9 = .behalten ∧ prtrStatusNachJahren 10 = .loeschen := by
  decide

/-- Befund (§ 16 IFG vs. UIG): Gilt das UIG als besondere Informationszugangsregelung (`sonderregelung = true`,
    Parameter), ist das IFG nach § 16 IFG insoweit nicht anzuwenden; bei einer durch die öffentliche Hand
    kontrollierten Privatgesellschaft ohne Behördenqualität und ohne sachliche Aufsicht geht der Rechtsschutz im
    Verweigerungsfall über die Bezirksverwaltungsbehörde (§ 8 Abs 3 UIG) statt über das IFG-Verfahren (§ 14 IFG).
    Der erste Teil ist `IFG.Zugang.sonderregelung_geht_vor`, der zweite entfaltet `bescheidZustaendigkeit`. -/
theorem rechtsschutz_uig_vs_ifg (sIfg : IFG.Pflicht.Stelle) (bIfg : IFG.Zugang.Begehren)
    (hs : bIfg.sonderregelung = true) :
    IFG.Zugang.entscheide sIfg bIfg = .keinRecht .andereRegelung ∧
    bescheidZustaendigkeit false false false = .bezirksverwaltungsbehoerde := by
  refine ⟨IFG.Zugang.sonderregelung_geht_vor sIfg bIfg hs, by decide⟩

/-- Befund (VwGH Ra 2018/07/0454 L01, Vergleich mit § 11 Abs 1 IFG): Auf dasselbe Begehren vom 4. Mai 2026 ist die
    Säumnisbeschwerde nach dem UIG am 7. Juli 2026 erhebbar, ohne dass ein zweiter Antrag gestellt wurde; nach dem
    IFG-Modell (`IFG.Verfahren.saeumnisbeschwerdeErhebbar`) gibt es ohne schriftlichen Bescheidantrag keine. Die
    Fristen beider Seiten sind nur als Gegenüberstellung gleich gewählt. -/
theorem bescheid_ohne_zweitantrag_gegen_ifg :
    saeumnisbeschwerdeErhebbar kalender2026 ⟨2026, 5, 4⟩ false (tagNr 2026 7 7) = true ∧
    IFG.Verfahren.saeumnisbeschwerdeErhebbar kalender2026
      { eingelangt := ⟨2026, 5, 4⟩, schriftlich := false, nichtGewaehrt := true } false (tagNr 2026 7 7)
      = false := by
  decide

/-- Nicht-Leerheit: Alle Konstruktoren von `BescheidZustaendigkeit`, `Verwaltungsgericht` und
    `PrtrStatus` werden erreicht. -/
example :
    bescheidZustaendigkeit true true true = .vollErteiltKeinSachbescheid ∧
    bescheidZustaendigkeit false true true = .stelleSelbst ∧
    bescheidZustaendigkeit false false true = .aufsichtsbehoerde ∧
    bescheidZustaendigkeit false false false = .bezirksverwaltungsbehoerde ∧
    betroffenenBescheidanspruch true true true = true ∧
    betroffenenBescheidanspruch false true true = false ∧
    prtrStatusNachJahren 10 = .loeschen := by
  decide

end AustrianLawLean.UIG.Verfahren

import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UIG.Zugang
import AustrianLawLean.IFG.Zugang

/-!
# Rechtsschutz (§ 8 UIG), PRTR-Register (§ 9a UIG) und Vorrang vor dem IFG (§ 16 IFG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. UIG § 8 (`NOR40173089`), § 9a (`NOR40209173`);
VwGVG § 8 (`NOR40147921`); IFG § 11 (`NOR40260545`), § 14 (`NOR40260548`), § 16 (`NOR40260550`); B-VG Art 131
(`NOR40260257`).

Zitate:
* **§ 8 Abs 1 UIG:** „Werden die verlangten Umweltinformationen nicht oder nicht im begehrten Umfang
  mitgeteilt, so ist hierüber ohne unnötigen Aufschub, spätestens aber zwei Monate nach Einlangen
  des Informationsbegehrens, ein Bescheid zu erlassen. Zuständig zur Erlassung des Bescheides ist die
  informationspflichtige Stelle soweit sie behördliche Aufgaben besorgt. Über gleichgerichtete
  Anträge kann unter einem entschieden werden.“
* **§ 8 Abs 2 UIG:** „Als Verfahrensordnung, nach der der Bescheid zu erlassen ist, gilt das
  Allgemeine Verwaltungsverfahrensgesetz 1991 (AVG), sofern nicht für die Sache, in der die Auskunft
  erteilt wird, ein anderes Verfahrensgesetz anzuwenden ist.“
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
* **§ 8 Abs 1 Satz 2 VwGVG:** „Die Frist beginnt mit dem Zeitpunkt, in dem der Antrag auf Sachentscheidung
  bei der Stelle eingelangt ist, bei der er einzubringen war.“
* **§ 16 IFG:** „Soweit in anderen Bundes- oder Landesgesetzen besondere Informationszugangsregelungen
  bestehen oder besondere öffentliche elektronische Register eingerichtet sind, ist dieses
  Bundesgesetz nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UIG §8" --gericht Vwgh` (acht Treffer, alle gelesen),
`"UIG §8 Abs3" --gericht Vwgh` (ein Treffer: Ro 2017/07/0026 J19),
`--suchworte "UIG Weiterleitung" --gericht Vwgh` (0 Treffer),
`--suchworte "Umweltinformationsgesetz Weiterleitung" --gericht Bvwg` (acht Treffer, u. a. W113 2254514-1),
`"IFG §16" --gericht Vwgh` (drei Treffer, alle gelesen) sowie `"UmweltinformationsG Stmk 2005 §8" --gericht Vwgh`
(sieben Treffer, alle gelesen).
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
* **VwGH Ro 2017/07/0026** (24. 5. 2018, ECLI:AT:VWGH:2018:RO2017070026.J19), Rechtssatz: Anders als § 4
  AuskunftspflichtG 1987 beschränkt § 8 Abs 1 und 3 UIG die Verpflichtung zur Bescheiderlassung auf Stellen
  mit behördlicher Funktion; zum Fristlauf nach einer Weiterleitung gemäß § 8 Abs 3 sagt der Rechtssatz nichts.
* **BVwG W113 2254514-1** (27. 5. 2022, ECLI:AT:BVWG:2022:W113.2254514.1.00; eine VwGH-Entscheidung zum
  Fristlauf nach § 8 Abs 3 UIG wurde im RIS nicht gefunden, Abfragen `UIG §8 Abs3` und `UIG Weiterleitung`,
  VwGH): Das BVwG geht gemäß § 8 Abs 1 UIG (iVm § 8 Abs 1 Satz 2 VwGVG) vom „Einlangen des
  Informationsbegehrens“ bei der informationspflichtigen Stelle aus und rechnet die unterlassene Weiterleitung
  im Rahmen der Verschuldensprüfung der Sphäre der Aufsichtsbehörde zu, weil die beaufsichtigte Stelle dem
  „Organkomplex“ der Aufsichtsbehörde zuzurechnen ist. Das BVwG spricht von der Frist „binnen zwei Monaten
  nach Einlangen des Informationsbegehrens“, wobei im entschiedenen Fall die Weiterleitung gerade
  unterblieben war (das BVwG hält fest, dass sich eine Konsequenz unterlassener Weiterleitung aus dem Gesetz nicht
  ergibt) und die Frage des Fristlaufs nach erfolgter Weiterleitung nicht entschieden wird; die Entscheidung ist eine nicht bindende Entscheidung der Verwaltungsgerichtsbarkeit erster
  Instanz, „gestützt“ heißt hier nur: durch Wortlaut und diese Entscheidung nahegelegt. Für die Weiterleitung
  stellt das Modell daher die gestützte Lesart `abErsteinlangen` (§ 8 Abs 1 Satz 2 VwGVG iVm Ra 2018/07/0454 L01 und BVwG W113 2254514-1)
  der unbelegten Gegenlesart `abEinlangenBeiBehoerde` gegenüber (`weiterleitung_lesarten_weichen_ab`).
* **VwGH 2013/07/0081** (ECLI:AT:VWGH:2013:2013070081.X01): Die Beantwortungsfrist nach § 5 Abs 6 UIG hat keinen
  Bezug zum Inhalt eines Bescheids über die Abweisung des Begehrens; sie und ihre Erstreckung betreffen die
  faktische Informationserteilung oder -verweigerung vor dem Verfahren nach § 8.
* **VwGH Ra 2026/09/0019** (10. 9. 2026, ECLI:AT:VWGH:2026:RA2026090019.L05), Rechtssatz zu § 16 IFG: Das IFG
  ist insoweit nicht anzuwenden, als in einem Landesgesetz eine besondere Informationszugangsregelung
  besteht; eine Regelung, die den Zugang nur ausschließt (dort eine Verschwiegenheitspflicht), ist keine
  „Informationszugangsregelung“ im Sinn des § 16 IFG. Wo eine solche besondere Zugangsregelung besteht,
  heißt es im Rechtssatz wörtlich: „In diesem Fall geht die Informationsgewährung nach der spezielleren Norm
  vor und sind dabei die ‚materieninhärenten Verschwiegenheitspflichten‘ zu beachten“ (RV 2238, BlgNR 27. GP).
  Die Folgerung, dass bei einer Ablehnung nach § 6 UIG kein Rückgriff auf das IFG offensteht, ist eine
  **Lesart** (`SperrwirkungLesart.abschliessendeSperrwirkung`). Nach **VwGH Ra 2026/09/0036** (10. 9. 2026,
  ECLI:AT:VWGH:2026:RA2026090036.L03) ist für § 16 IFG die Sach- und Rechtslage im Entscheidungszeitpunkt des
  Verwaltungsgerichts maßgeblich. **VwGH Ra 2026/09/0032** (10. 9. 2026, ECLI:AT:VWGH:2026:RA2026090032.L02)
  grenzt das Antragsrecht Betroffener auf Bescheiderlassung nach § 8 Abs 5 Stmk. UIG (inhaltsgleich mit
  § 8 Abs 5 UIG) von der bloßen Anhörungs- und Verständigungspflicht nach § 10 Abs 1 IFG ab. **BVwG
  W127 2304305-1** (10. 4. 2026, ECLI:AT:BVWG:2026:W127.2304305.1.01) hält ausdrücklich fest, dass das UIG
  keine dem § 9 Abs 3 IFG entsprechende Schranke wegen wesentlicher und unverhältnismäßiger Beeinträchtigung
  kennt. Eine VwGH-Entscheidung speziell zur Sperrwirkung des UIG gegenüber dem IFG wurde im RIS nicht gefunden
  (Abfrage `IFG §16`, VwGH).

## Befunde

* **Bescheid ohne zweiten Antrag (`bescheid_ohne_extra_antrag`, `bescheid_ohne_zweitantrag_gegen_ifg`,
  `bescheidfrist_grenze_nach_praezisierung`, `rechtsschutz_uig_vs_ifg`):** Nach § 11 Abs 1 IFG muss der Bürger
  nach Verweigerung erst einen gesonderten schriftlichen Bescheidantrag stellen
  (`IFG.Verfahren.kein_bescheid_ohne_schriftlichen_antrag`), und gegen private Stellen des IFG gibt es gar
  keinen Bescheid (§ 14 IFG, unmittelbarer Antrag beim Verwaltungsgericht binnen vier Wochen nach Ablauf der
  Informationsfrist). Nach § 8 Abs 1 UIG löst schon die Nichtmitteilung den Bescheidanspruch binnen zwei
  Monaten ab dem Einlangen des Informationsbegehrens aus (die Erstreckung der Fiktion des § 5 Abs 1 Satz 5
  auf die Bescheidfrist nach § 8 Abs 1 bei Präzisierung ist eine **Lesart**,
  `bescheidfrist_grenze_nach_praezisierung`); § 8 Abs 2 UIG erklärt für das Bescheidverfahren das AVG für
  anwendbar.
* **Fristlauf nach Weiterleitung gemäß § 8 Abs 3 UIG (`weiterleitung_lesarten_weichen_ab`,
  `weiterleitung_selber_tag_kein_unterschied`):** Eine nicht bescheidbefugte Stelle hat den Vorgang nach
  § 8 Abs 3 UIG an die Aufsichtsbehörde oder die Bezirksverwaltungsbehörde weiterzuleiten (oder den
  Informationssuchenden an diese zu verweisen; nicht modelliert). Nach § 8 Abs 1 Satz 2 VwGVG iVm
  VwGH Ra 2018/07/0454 L01 (schon das Informationsbegehren ist Bescheidantrag) und BVwG W113 2254514-1
  („Einlangen des Informationsbegehrens“, „Organkomplex“) läuft die zweimonatige Bescheidfrist bereits ab dem
  Ersteinlangen (`abErsteinlangen`). Da im RIS keine VwGH-Entscheidung zu § 8 Abs 3 gefunden wurde, stellt
  das Modell dieser gestützten Lesart die **unbelegte Gegenlesart** `abEinlangenBeiBehoerde` gegenüber: Bei
  14 Tagen Differenz (4. Mai gegen 18. Mai 2026) weichen beide zwischen dem 7. Juli und dem 20. Juli 2026 ab
  (`offenWeiterleitungFrist`); ab 21. Juli 2026 besteht nach beiden Lesarten Säumnis.
* **„Insoweit“-Subsidiarität des § 16 IFG zum UIG (`keine_umweltinfo_oeffnet_ifg`,
  `uig_stelle_nicht_erfasst_oeffnet_ifg`, `bundeskompetenz_fehlt_offen_landes_uig`,
  `uig_kern_verdraengt_ifg_ohne_beeintraechtigungsschranke`, `ablehnung_nach_uig_sperrwirkung_lesarten`):**
  Nach § 16 IFG ist das IFG nur insoweit nicht anzuwenden, als das UIG (oder ein Landes-UIG) eine besondere
  Informationszugangsregelung vorsieht. Außerhalb des Umweltinformationsbegriffs oder gegenüber Stellen, die
  das UIG nicht erfasst (etwa einer nicht kontrollierten 50-vH-GmbH), sperrt das Bundes-UIG das IFG nicht
  (`uigSperrtNicht`; sofern eine andere Sonderregelung greift, bleibt es `offenAndereSonderregelung`). Im
  Kernbereich des UIG gelten dessen Schranken (insbesondere fehlt die Beeinträchtigungsschranke des § 9 Abs 3
  IFG: Wortlaut des § 6 UIG; BVwG W127 2304305-1 stellt das zum Aufwand fest, erörtert aber § 16 IFG nicht). Lehnt das UIG nach § 6 UIG ab, trennt das Modell ehrlich die Sperrwirkungs-Lesart
  (Lesart zu Ra 2026/09/0019 L05 / RV 2238 BlgNR 27. GP) von einem ergänzenden IFG-Rückgriff
  (`offenSperrwirkungBeiAblehnung`); bei fehlender Bundeskompetenz bleibt der mögliche Vorrang eines Landes-UIG
  offen (`offenLandesUig`).
* **Unmittelbare Bundesverwaltung vs. Landesverwaltungsgericht (`unmittelbare_bundesverwaltung_bvwg`):**
  Nach § 8 Abs 4 UIG entscheidet das Bundesverwaltungsgericht in Angelegenheiten des Art 131 Abs 2 B-VG,
  in den übrigen (einschließlich mittelbarer Bundesverwaltung) das Verwaltungsgericht des Landes.
* **Zehn-Jahres-Löschfrist im PRTR (`prtr_loeschfrist_grenze`):** Nach neun vollen Jahren ist die Löschung noch
  nicht fällig, nach zehn Jahren ist sie vorzunehmen (§ 9a Abs 4). Lesart: Die Zehnjahresfrist wird in vollen
  Jahren ab der erstmaligen Einstellung gezählt; das Gesetz sagt nichts zur Fristrechnung.

**Sätze, die nur eine Definition entfalten:** `bescheid_ohne_extra_antrag`, `unmittelbare_bundesverwaltung_bvwg`,
`prtr_loeschfrist_grenze`, `keine_umweltinfo_oeffnet_ifg`, `bundeskompetenz_fehlt_offen_landes_uig` und
`rechtsschutz_uig_vs_ifg` (zweiter Teil) entfalten `bescheidZustaendigkeit`, `beschwerdeGericht`,
`prtrStatusNachJahren` und `pruefeVerhaeltnisUigIfg`. Den Gegensatz zum IFG zeigen
`bescheid_ohne_zweitantrag_gegen_ifg` (UIG-Säumnisbeschwerde ohne Zweitantrag, IFG nicht) und
`uig_kern_verdraengt_ifg_ohne_beeintraechtigungsschranke` (UIG-Mitteilung gegen IFG-Ablehnung nach § 9 Abs 3);
die Divergenz der Weiterleitungs- und Sperrwirkungslesarten belegen `weiterleitung_lesarten_weichen_ab`,
`weiterleitung_selber_tag_kein_unterschied` und `ablehnung_nach_uig_sperrwirkung_lesarten`.

**Annahmen und Lesarten:** (1) Ob eine Stelle behördliche Aufgaben im Sinn des § 8 Abs 1 Satz 2 besorgt und ob
eine Sache der unmittelbaren Bundesverwaltung vorliegt, sind Zuständigkeits- bzw. Sachverhaltsparameter
(`Bool`). (2) Die Bescheidfrist von zwei Monaten
rechnet `AVG.Fristen` (§ 32 Abs 2, § 33 Abs 2 AVG; § 8 Abs 2 UIG erklärt das AVG für das Bescheidverfahren für
anwendbar). Dass § 33 Abs 2 AVG auch die Entscheidungsfrist der Behörde verschiebt, ist eine Anwendung und keine
Aussage des UIG; geprüft ist sie nicht (wie im Modul `IFG/Verfahren.lean`). (3) Die Frist des § 8 Abs 1 beginnt
mit dem Einlangen des Begehrens; die Erstreckung der Fiktion des § 5 Abs 1 Satz 5 UIG (Tag des Einlangens der
Präzisierung) auf die Bescheidfrist nach § 8 Abs 1 ist eine **Lesart** (`bescheidfristEndeNachEingang`). Bei
einer Weiterleitung nach § 8 Abs 3 stellt `pruefeSaeumnisNachWeiterleitung` die auf § 8 Abs 1 Satz 2 VwGVG,
VwGH Ra 2018/07/0454 L01 und BVwG W113 2254514-1 gestützte Lesart `abErsteinlangen` der unbelegten Gegenlesart
`abEinlangenBeiBehoerde` gegenüber und gibt dazwischen `offenWeiterleitungFrist` zurück. (4) Ob § 16 IFG bei
einer Ablehnung nach § 6 UIG einen Rückgriff auf das IFG sperrt, wird über `SperrwirkungLesart` als **Lesart**
offengelegt; ob eine UIG-Ablehnung nach § 6 oder eine andere Sonderregelung nach § 16 IFG vorliegt, sind
Wertungen (`Grundlagen.Wertung.Wertung`, siehe Abschnitt „Wertungen“).

## Wertungen (AP 177)

In `SubsidiaritaetLage` sind `uigAblehnungNachParagraph6` und `andereSonderregelung` als
`Grundlagen.Wertung.Wertung` (Voreinstellung `Wertung.offen`) modelliert; vorgelagerte Wertungen aus
`UIG.Begriff` (`istUmweltinformation`, `informationspflichtig`) werden ebenfalls dreiwertig übernommen.
`VerhaeltnisUigIfg` trägt dafür den eigenen Offen-Ausgang `offenVerhaeltnis` (in `ifgGesperrtNachLesart` als
`none`), sodass offene Wertungen nie still zu `nurUigAnwendbar` oder `uigSperrtNicht` kollabieren. Monotonie
und Bestimmtheit sind in `pruefeVerhaeltnisUigIfg_mono` und `pruefeVerhaeltnisUigIfg_bestimmt_bleibt` bewiesen.

Bewusst als `Bool` verbleiben reine Verfahrens-, Tatsachen- und Zuständigkeitsfragen ohne stille Wertung:
`vollErteilt`, `bescheidbefugt` und `sachlicheAufsichtVorhanden` (`bescheidZustaendigkeit`), `bescheidErlassen`
(`saeumnisbeschwerdeErhebbar`, `pruefeSaeumnisNachWeiterleitung`), `unmittelbareBundesverwaltung`
(`beschwerdeGericht`), `mitteilungErfolgt`, `antragBetroffener` und `behoerdlich` (`betroffenenBescheidanspruch`)
sowie `SubsidiaritaetLage.proaktiveVeroeffentlichung` (Verfahrensart: Einzelanfrage gegen proaktive
Veröffentlichung).

## Nicht modelliert

* Beschwerdevorentscheidung und Verfahren vor dem Verwaltungsgericht (§§ 14 ff VwGVG), Revision an
  den VwGH, Verordnungsdetails zum nationalen PRTR (§ 9a Abs 1 bis 3).
* Die zweite Handlungsalternative des § 8 Abs 3 UIG („oder den/die Informationssuchende/n an diese zu
  verweisen“ statt Weiterleitung des Antrags durch die nicht bescheidbefugte Stelle).
* Die neun Landes-Umweltinformationsgesetze und deren Sperrwirkung nach § 16 IFG (`offenLandesUig`) sowie
  das genaue Verhältnis von proaktiver Veröffentlichung (§ 4 IFG) und Umweltinformationsverbreitung (§ 9 UIG).
* Die Verschuldensprüfung bei der Säumnisbeschwerde nach § 8 Abs 1 Satz 3 VwGVG (vgl. BVwG W113 2254514-1).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UIG.Verfahren

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.VwGVG.Beschwerde
open AustrianLawLean.UIG.Begriff
open AustrianLawLean.UIG.Schranken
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

/-! ## Vertiefung § 8 Abs 1 und Abs 3 UIG: Präzisierung und Fristlauf nach Weiterleitung -/

/-- § 8 Abs 1 iVm § 5 Abs 1 Satz 5 und § 8 Abs 2 UIG (Lesart): Ende der zweimonatigen Bescheidfrist ab dem
    nach `Zugang.fristBeginn` maßgeblichen Einbringungsdatum (die Erstreckung der Fiktion des § 5 Abs 1 Satz 5
    auf die Bescheidfrist nach § 8 Abs 1 bei Präzisierung ist eine Lesart). -/
def bescheidfristEndeNachEingang (k : Kalender) (a : AntragsEingang) : Tag :=
  bescheidfristEnde k (fristBeginn a)

/-- Beidseitige Grenzabsicherung (§ 8 Abs 1 iVm § 5 Abs 1 Satz 5 UIG, Lesart): Nach einem Präzisierungsauftrag
    gilt die Präzisierung vom 18. Mai 2026 nach der Lesart als Einbringungstag auch für § 8 Abs 1; zwei Monate
    enden am Montag, 20. Juli 2026 (18. Juli ist ein Samstag): am 20. Juli noch keine Säumnis, ab 21. Juli
    Säumnisbeschwerde erhebbar. -/
theorem bescheidfrist_grenze_nach_praezisierung :
    let a : AntragsEingang := { einlangen := ⟨2026, 5, 4⟩, praezisierungEingelangt := some ⟨2026, 5, 18⟩ }
    bescheidfristEndeNachEingang kalender2026 a = tagNr 2026 7 20 ∧
    saeumnisbeschwerdeErhebbar kalender2026 (fristBeginn a) false (tagNr 2026 7 20) = false ∧
    saeumnisbeschwerdeErhebbar kalender2026 (fristBeginn a) false (tagNr 2026 7 21) = true := by
  decide

/-- Lesarten zum Fristlauf nach Weiterleitung gemäß § 8 Abs 3 UIG (VwGH-Entscheidung im RIS nicht gefunden,
    Abfragen `UIG §8 Abs3` und `UIG Weiterleitung`, VwGH; die Variante „an diese zu verweisen“ ist nicht
    modelliert). -/
inductive WeiterleitungFristLesart where
  /-- Gestützte Lesart (§ 8 Abs 1 Satz 2 VwGVG iVm VwGH Ra 2018/07/0454 L01 und BVwG W113 2254514-1): Schon
      das Informationsbegehren ist Antrag auf Bescheiderlassung; die zweimonatige Bescheidfrist beginnt mit
      dem „Einlangen des Informationsbegehrens“ bei der Stelle, bei der es einzubringen war (die beaufsichtigte
      Stelle zählt nach BVwG W113 zum „Organkomplex“). -/
  | abErsteinlangen
  /-- Unbelegte Gegenlesart: Die zweimonatige Bescheidfrist beginnt erst mit dem Einlangen des weitergeleiteten
      Antrags bei der Aufsichts- oder Bezirksverwaltungsbehörde neu zu laufen. -/
  | abEinlangenBeiBehoerde
  deriving DecidableEq, Repr

/-- Ende der Bescheidfrist nach Weiterleitung gemäß § 8 Abs 3 UIG unter der gewählten Lesart. -/
def bescheidfristNachWeiterleitung (l : WeiterleitungFristLesart) (k : Kalender)
    (ersteinlangen weiterleitungEingelangt : Datum) : Tag :=
  match l with
  | .abErsteinlangen => bescheidfristEnde k ersteinlangen
  | .abEinlangenBeiBehoerde => bescheidfristEnde k weiterleitungEingelangt

/-- Ehrliches Ergebnis zur Säumnis nach Weiterleitung gemäß § 8 Abs 3 UIG über beide Lesarten. -/
inductive SaeumnisNachWeiterleitung where
  /-- Nach beiden Lesarten ist noch keine Säumnis eingetreten (oder der Bescheid wurde bereits erlassen). -/
  | nochNichtSaeumig
  /-- Nach beiden Lesarten ist die zweimonatige Frist abgelaufen und Säumnisbeschwerde erhebbar. -/
  | saeumig
  /-- Zwischen dem Fristende ab Ersteinlangen und dem Fristende ab Einlangen bei der Behörde weichen die
      beiden Lesarten voneinander ab (im VwGH nicht entschieden). -/
  | offenWeiterleitungFrist
  deriving DecidableEq, Repr

/-- § 8 Abs 1 und 3 UIG: Prüft die Säumnis nach Weiterleitung ohne Vorentscheidung zwischen den Lesarten. -/
def pruefeSaeumnisNachWeiterleitung (k : Kalender) (ersteinlangen weiterleitungEingelangt : Datum)
    (bescheidErlassen : Bool) (heute : Tag) : SaeumnisNachWeiterleitung :=
  if bescheidErlassen then .nochNichtSaeumig
  else
    let s1 := saeumnisbeschwerdeErhebbar k ersteinlangen false heute
    let s2 := saeumnisbeschwerdeErhebbar k weiterleitungEingelangt false heute
    if s1 && s2 then .saeumig
    else if !s1 && !s2 then .nochNichtSaeumig
    else .offenWeiterleitungFrist

/-- Befund (§ 8 Abs 3 UIG, beidseitige Grenzabsicherung beider Lesarten): Langt das Begehren am 4. Mai 2026
    bei einer nicht bescheidbefugten Stelle ein und erst am 18. Mai 2026 nach Weiterleitung bei der
    Bezirksverwaltungsbehörde, endet die Zweimonatsfrist nach `abErsteinlangen` am 6. Juli 2026 und nach
    `abEinlangenBeiBehoerde` am 20. Juli 2026. Am 6. Juli besteht noch keine Säumnis, vom 7. bis 20. Juli
    weichen die Lesarten ab (`offenWeiterleitungFrist`), ab dem 21. Juli besteht nach beiden Lesarten Säumnis. -/
theorem weiterleitung_lesarten_weichen_ab :
    let e1 : Datum := ⟨2026, 5, 4⟩
    let e2 : Datum := ⟨2026, 5, 18⟩
    bescheidfristNachWeiterleitung .abErsteinlangen kalender2026 e1 e2 = tagNr 2026 7 6 ∧
    bescheidfristNachWeiterleitung .abEinlangenBeiBehoerde kalender2026 e1 e2 = tagNr 2026 7 20 ∧
    pruefeSaeumnisNachWeiterleitung kalender2026 e1 e2 false (tagNr 2026 7 6) = .nochNichtSaeumig ∧
    pruefeSaeumnisNachWeiterleitung kalender2026 e1 e2 false (tagNr 2026 7 7) = .offenWeiterleitungFrist ∧
    pruefeSaeumnisNachWeiterleitung kalender2026 e1 e2 false (tagNr 2026 7 20) = .offenWeiterleitungFrist ∧
    pruefeSaeumnisNachWeiterleitung kalender2026 e1 e2 false (tagNr 2026 7 21) = .saeumig := by
  decide

/-- Befund (§ 8 Abs 3 UIG): Erfolgt die Weiterleitung noch am selben Tag wie das Ersteinlangen, stimmen
    beide Lesarten stets überein (niemals `offenWeiterleitungFrist`). -/
theorem weiterleitung_selber_tag_kein_unterschied (k : Kalender) (d : Datum) (erlassen : Bool) (h : Tag) :
    pruefeSaeumnisNachWeiterleitung k d d erlassen h ≠ .offenWeiterleitungFrist := by
  unfold pruefeSaeumnisNachWeiterleitung
  cases erlassen with
  | true => simp
  | false =>
      cases saeumnisbeschwerdeErhebbar k d false h <;> simp

/-- Befund: Nach Erlassung des Bescheids besteht nach Weiterleitung nie Säumnis. -/
theorem bescheid_erlassen_nie_saeumig_nach_weiterleitung (k : Kalender) (e1 e2 : Datum) (h : Tag) :
    pruefeSaeumnisNachWeiterleitung k e1 e2 true h = .nochNichtSaeumig := by
  simp [pruefeSaeumnisNachWeiterleitung]

/-! ## Vertiefung § 16 IFG: „insoweit“-Subsidiarität im Verhältnis zum UIG -/

/-- Lesarten zur Sperrwirkung des § 16 IFG, wenn ein Begehren zwar unter das UIG fällt, die Mitteilung dort
    aber nach § 6 UIG abgelehnt wird. -/
inductive SperrwirkungLesart where
  /-- Lesart (gestützt auf VwGH Ra 2026/09/0019 L05: „In diesem Fall geht die Informationsgewährung nach der
      spezielleren Norm vor und sind dabei die ‚materieninhärenten Verschwiegenheitspflichten‘ zu beachten“,
      RV 2238, BlgNR 27. GP): abschließende Sperrwirkung, kein Rückgriff auf das IFG. -/
  | abschliessendeSperrwirkung
  /-- Gegenlesart: Ergänzender Rückgriff auf das IFG, falls das IFG nach § 6 IFG keinen Ablehnungsgrund sähe. -/
  | ergaenzenderIfgRueckgriff
  deriving DecidableEq, Repr

/-- Sachlage zur Abgrenzung von UIG und IFG nach § 16 IFG („Soweit“).
    `proaktiveVeroeffentlichung` kennzeichnet die Verfahrensart (Einzelanfrage gegen proaktive Veröffentlichung
    nach § 4 IFG / § 9 UIG) und bleibt bewusst `Bool`; die Beurteilungsfragen `uigAblehnungNachParagraph6` und
    `andereSonderregelung` sind `Wertung` mit Voreinstellung `Wertung.offen`. -/
structure SubsidiaritaetLage where
  /-- Gegenstand nach § 2 UIG samt Bundesgesetzgebungskompetenz (§ 3 Abs 1 UIG). -/
  gegenstand : Gegenstand
  /-- Angefragte Stelle nach dem UIG-Adressatenkreis (§ 3 Abs 1 UIG). -/
  uigStelle : Stelle
  /-- Lehnt das UIG die Mitteilung nach § 6 UIG ab (Wertung, Voreinstellung `Wertung.offen`)? -/
  uigAblehnungNachParagraph6 : Wertung := .offen
  /-- Betrifft das Begehren keine Einzelanfrage, sondern eine proaktive Veröffentlichungspflicht (§ 4 IFG
      gegenüber § 9 UIG; Verfahrensart, daher bewusst `Bool`)? -/
  proaktiveVeroeffentlichung : Bool := false
  /-- Besteht außerhalb des UIG eine andere besondere Informationszugangsregelung oder ein besonderes
      öffentliches elektronisches Register im Sinn des § 16 IFG (Wertung, Voreinstellung `Wertung.offen`)? -/
  andereSonderregelung : Wertung := .offen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `SubsidiaritaetLage`: gleiche Verfahrensart sowie Verfeinerung aller enthaltenen
    Wertungen (`gegenstand`, `uigStelle`, `uigAblehnungNachParagraph6`, `andereSonderregelung`). -/
def SubsidiaritaetLage.Verfeinert (l l' : SubsidiaritaetLage) : Prop :=
  l.gegenstand.Verfeinert l'.gegenstand ∧
  l.uigStelle.Verfeinert l'.uigStelle ∧
  Wertung.Verfeinert l.uigAblehnungNachParagraph6 l'.uigAblehnungNachParagraph6 ∧
  l.proaktiveVeroeffentlichung = l'.proaktiveVeroeffentlichung ∧
  Wertung.Verfeinert l.andereSonderregelung l'.andereSonderregelung

/-- Einordnung des Verhältnisses von UIG und IFG nach § 16 IFG. -/
inductive VerhaeltnisUigIfg where
  /-- Das UIG regelt den Zugang als besondere Informationszugangsregelung; das IFG ist nach § 16 IFG insoweit
      nicht anzuwenden. -/
  | nurUigAnwendbar
  /-- Außerhalb des Bundes-UIG (keine Umweltinformation oder Stelle vom Bundes-UIG nicht erfasst) und ohne
      sonstige bekannte Sonderregelung: Das Bundes-UIG sperrt das IFG nach § 16 IFG nicht (ob das IFG im
      Übrigen greift, prüft `IFG.Zugang.entscheide`). -/
  | uigSperrtNicht
  /-- Außerhalb des Bundes-UIG greift eine andere besondere Zugangsregelung oder ein Register nach § 16 IFG
      (Wertung `andereSonderregelung = Wertung.ja`; Reichweite hier nicht modelliert). -/
  | offenAndereSonderregelung
  /-- UIG anwendbar, lehnt aber nach § 6 UIG ab (`uigAblehnungNachParagraph6 = Wertung.ja`): Reichweite der
      Sperrwirkung im UIG nicht durch VwGH entschieden (trennt `SperrwirkungLesart`). -/
  | offenSperrwirkungBeiAblehnung
  /-- Umweltinformation in Landesgesetzgebungskompetenz: Bundes-UIG gilt nicht, jedoch kann ein Landes-UIG das
      IFG nach § 16 IFG verdrängen (nicht modelliert). -/
  | offenLandesUig
  /-- Verhältnis der proaktiven Veröffentlichung (§ 4 IFG) zur aktiven Umweltinformationsverbreitung (§ 9 UIG)
      ist nicht entschieden. -/
  | offenProaktiveVeroeffentlichung
  /-- Mindestens eine für die Abgrenzung maßgebliche Wertung (Umweltinformationsbegriff, UIG-Pflichtigkeit der
      Stelle, UIG-Ablehnung nach § 6 oder Bestehen einer anderen Sonderregelung nach § 16 IFG) ist offen
      (`Wertung.offen`). -/
  | offenVerhaeltnis
  deriving DecidableEq, Repr

/-- Informationsordnung auf `VerhaeltnisUigIfg`: `offenVerhaeltnis` wird durch jedes Ergebnis verfeinert. -/
def VerhaeltnisUigIfg.Verfeinert (a b : VerhaeltnisUigIfg) : Prop :=
  a = .offenVerhaeltnis ∨ a = b

/-- § 16 IFG im Verhältnis zum UIG: Bildet das „Soweit“ der Subsidiarität ab. Offene Wertungen führen ehrlich
    zu `VerhaeltnisUigIfg.offenVerhaeltnis` statt still zu `nurUigAnwendbar` oder `uigSperrtNicht` zu
    kollabieren. -/
def pruefeVerhaeltnisUigIfg (lage : SubsidiaritaetLage) : VerhaeltnisUigIfg :=
  match istUmweltinformation lage.gegenstand with
  | .offen => .offenVerhaeltnis
  | .nein =>
      match lage.andereSonderregelung with
      | .ja => .offenAndereSonderregelung
      | .nein => .uigSperrtNicht
      | .offen => .offenVerhaeltnis
  | .ja =>
      if !lage.gegenstand.bundeskompetenz then .offenLandesUig
      else match informationspflichtig lage.uigStelle true with
        | .offen => .offenVerhaeltnis
        | .nein =>
            match lage.andereSonderregelung with
            | .ja => .offenAndereSonderregelung
            | .nein => .uigSperrtNicht
            | .offen => .offenVerhaeltnis
        | .ja =>
            if lage.proaktiveVeroeffentlichung then .offenProaktiveVeroeffentlichung
            else match lage.uigAblehnungNachParagraph6 with
              | .ja => .offenSperrwirkungBeiAblehnung
              | .nein => .nurUigAnwendbar
              | .offen => .offenVerhaeltnis

/-- **Satz (Monotonie von `pruefeVerhaeltnisUigIfg`):** Verfeinert `lage'` die Sachlage `lage`, verfeinert sich
    das Ergebnis von `pruefeVerhaeltnisUigIfg`. -/
theorem pruefeVerhaeltnisUigIfg_mono {lage lage' : SubsidiaritaetLage} (h : lage.Verfeinert lage') :
    VerhaeltnisUigIfg.Verfeinert (pruefeVerhaeltnisUigIfg lage) (pruefeVerhaeltnisUigIfg lage') := by
  rcases h with ⟨hg, hs, habl, hpro, hand⟩
  have hbk : lage.gegenstand.bundeskompetenz = lage'.gegenstand.bundeskompetenz := hg.2.2.1
  have humw := istUmweltinformation_mono hg
  have hinfo := informationspflichtig_mono true hs
  unfold pruefeVerhaeltnisUigIfg
  cases hu : istUmweltinformation lage.gegenstand with
  | offen => exact Or.inl rfl
  | nein =>
      have hu' : istUmweltinformation lage'.gegenstand = .nein :=
        (Wertung.gleich_wenn_bestimmt humw (by simp [hu])).symm.trans hu
      simp only [hu']
      cases ha : lage.andereSonderregelung with
      | offen => exact Or.inl rfl
      | ja =>
          have ha' : lage'.andereSonderregelung = .ja :=
            (Wertung.gleich_wenn_bestimmt hand (by simp [ha])).symm.trans ha
          simp [ha']
          exact Or.inr rfl
      | nein =>
          have ha' : lage'.andereSonderregelung = .nein :=
            (Wertung.gleich_wenn_bestimmt hand (by simp [ha])).symm.trans ha
          simp [ha']
          exact Or.inr rfl
  | ja =>
      have hu' : istUmweltinformation lage'.gegenstand = .ja :=
        (Wertung.gleich_wenn_bestimmt humw (by simp [hu])).symm.trans hu
      simp only [hu', ← hbk]
      by_cases hbf : lage.gegenstand.bundeskompetenz = true
      · simp only [hbf, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
        cases hi : informationspflichtig lage.uigStelle true with
        | offen => exact Or.inl rfl
        | nein =>
            have hi' : informationspflichtig lage'.uigStelle true = .nein :=
              (Wertung.gleich_wenn_bestimmt hinfo (by simp [hi])).symm.trans hi
            simp only [hi']
            cases ha : lage.andereSonderregelung with
            | offen => exact Or.inl rfl
            | ja =>
                have ha' : lage'.andereSonderregelung = .ja :=
                  (Wertung.gleich_wenn_bestimmt hand (by simp [ha])).symm.trans ha
                simp [ha']
                exact Or.inr rfl
            | nein =>
                have ha' : lage'.andereSonderregelung = .nein :=
                  (Wertung.gleich_wenn_bestimmt hand (by simp [ha])).symm.trans ha
                simp [ha']
                exact Or.inr rfl
        | ja =>
            have hi' : informationspflichtig lage'.uigStelle true = .ja :=
              (Wertung.gleich_wenn_bestimmt hinfo (by simp [hi])).symm.trans hi
            simp only [hi', ← hpro]
            by_cases hp : lage.proaktiveVeroeffentlichung = true
            · simp [hp]
              exact Or.inr rfl
            · have hpf : lage.proaktiveVeroeffentlichung = false := by simpa using hp
              simp only [hpf, Bool.false_eq_true, ↓reduceIte]
              cases hab : lage.uigAblehnungNachParagraph6 with
              | offen => exact Or.inl rfl
              | ja =>
                  have hab' : lage'.uigAblehnungNachParagraph6 = .ja :=
                    (Wertung.gleich_wenn_bestimmt habl (by simp [hab])).symm.trans hab
                  simp [hab']
                  exact Or.inr rfl
              | nein =>
                  have hab' : lage'.uigAblehnungNachParagraph6 = .nein :=
                    (Wertung.gleich_wenn_bestimmt habl (by simp [hab])).symm.trans hab
                  simp [hab']
                  exact Or.inr rfl
      · have hbn : lage.gegenstand.bundeskompetenz = false := by simpa using hbf
        simp [hbn]
        exact Or.inr rfl

/-- **Satz (bestimmt bleibt bestimmt, `pruefeVerhaeltnisUigIfg`):** Steht `pruefeVerhaeltnisUigIfg lage` bereits
    fest (nicht `offenVerhaeltnis`), ändert keine Verfeinerung offener Wertungen das Ergebnis. -/
theorem pruefeVerhaeltnisUigIfg_bestimmt_bleibt {lage lage' : SubsidiaritaetLage} (h : lage.Verfeinert lage')
    (hb : pruefeVerhaeltnisUigIfg lage ≠ .offenVerhaeltnis) :
    pruefeVerhaeltnisUigIfg lage' = pruefeVerhaeltnisUigIfg lage := by
  cases pruefeVerhaeltnisUigIfg_mono h with
  | inl ho => exact absurd ho hb
  | inr heq => exact heq.symm

/-- Entscheidet unter Wahl einer `SperrwirkungLesart`, ob das IFG nach § 16 IFG durch das Bundes-UIG gesperrt
    ist (`none` bei offener Landes-UIG-, Proaktiv-, Sonderregelungs- oder Wertungslage). -/
def ifgGesperrtNachLesart (l : SperrwirkungLesart) (lage : SubsidiaritaetLage) : Option Bool :=
  match pruefeVerhaeltnisUigIfg lage with
  | .nurUigAnwendbar => some true
  | .uigSperrtNicht => some false
  | .offenSperrwirkungBeiAblehnung =>
      match l with
      | .abschliessendeSperrwirkung => some true
      | .ergaenzenderIfgRueckgriff => some false
  | .offenAndereSonderregelung | .offenLandesUig | .offenProaktiveVeroeffentlichung | .offenVerhaeltnis => none

/-- Definitionssatz zu § 16 IFG: Handelt es sich nicht um eine Umweltinformation nach § 2 UIG
    (`istUmweltinformation = Wertung.nein`) und greift keine andere Sonderregelung (`Wertung.nein`), sperrt das
    Bundes-UIG das IFG nicht (`uigSperrtNicht`). -/
theorem keine_umweltinfo_oeffnet_ifg (lage : SubsidiaritaetLage)
    (h : istUmweltinformation lage.gegenstand = .nein) (ha : lage.andereSonderregelung = .nein) :
    pruefeVerhaeltnisUigIfg lage = .uigSperrtNicht := by
  simp [pruefeVerhaeltnisUigIfg, h, ha]

/-- Befund (§ 16 IFG): Ist die angefragte Stelle nach dem UIG nicht informationspflichtig (etwa eine 50-vH-GmbH
    unter den ausdrücklichen Wertungsannahmen `umweltOeffentlicheAufgabe := Wertung.ja`,
    `unterAufsicht := Wertung.nein`, `sonstBeherrschenderEinfluss := Wertung.nein`) und besteht keine andere
    Sonderregelung (`andereSonderregelung := Wertung.nein`, Gegenstand als Umweltinformation gewertet mit
    `blossAbstrakteRechtsfrage := Wertung.nein`), sperrt das Bundes-UIG das IFG nicht (`uigSperrtNicht`), und
    das IFG greift über Art 22a Abs 3 Z 1 B-VG (`IFG.Zugang.entscheide`, mit der Wertungsannahme `wettbewerb := Wertung.nein`). Bleiben Aufsicht und sonstiger
    beherrschender Einfluss offen, meldet das Modell ehrlich `offenVerhaeltnis`. -/
theorem uig_stelle_nicht_erfasst_oeffnet_ifg :
    let g : Gegenstand := { kategorie := some .z3Massnahmen, blossAbstrakteRechtsfrage := .nein }
    let uig50OhneKontrolle : PrivatStelle :=
      { umweltOeffentlicheAufgabe := .ja, kapitalAnteilVH := 50,
        unterAufsicht := .nein, sonstBeherrschenderEinfluss := .nein }
    let uig50Offen : PrivatStelle :=
      { umweltOeffentlicheAufgabe := .ja, kapitalAnteilVH := 50 }
    let ifg50 : IFG.Pflicht.Privat :=
      { stiftungFondsAnstalt := false, rechnungshofKontrolle := true, beteiligungVH := 50 }
    pruefeVerhaeltnisUigIfg { gegenstand := g, uigStelle := .privat uig50OhneKontrolle,
                              andereSonderregelung := .nein } = .uigSperrtNicht ∧
    pruefeVerhaeltnisUigIfg { gegenstand := g, uigStelle := .privat uig50Offen,
                              andereSonderregelung := .nein } = .offenVerhaeltnis ∧
    IFG.Zugang.entscheide (.privat ifg50) { wettbewerb := .nein } = .voll := by
  decide

/-- Definitionssatz (§ 3 Abs 1 UIG, § 16 IFG): Fehlt bei einer Umweltinformation (`Wertung.ja`) die
    Bundesgesetzgebungskompetenz, meldet das Modell unabhängig von den übrigen Wertungen ehrlich
    `offenLandesUig` statt `uigSperrtNicht`, weil ein Landes-UIG nach § 16 IFG vorgehen kann. -/
theorem bundeskompetenz_fehlt_offen_landes_uig (lage : SubsidiaritaetLage)
    (hu : istUmweltinformation lage.gegenstand = .ja)
    (hb : lage.gegenstand.bundeskompetenz = false) :
    pruefeVerhaeltnisUigIfg lage = .offenLandesUig := by
  simp [pruefeVerhaeltnisUigIfg, hu, hb]

/-- Beispielsatz (kein Beweis der allgemeinen Aussage): Bei einer Umweltinformation der Kategorie
    `z1Umweltbestandteile` gegenüber einer Behörde (unter den ausdrücklichen Wertungsannahmen
    `blossAbstrakteRechtsfrage := Wertung.nein`, `uigAblehnungNachParagraph6 := Wertung.nein`,
    `unklarOhnePraezisierung := Wertung.nein`, `Abs1.keine`, `Abs2.keine`) gilt nach dem Modell das UIG allein
    (`nurUigAnwendbar`) und die Mitteilung erfolgt (`Zugang.entscheide`), während das IFG bei
    `beeintraechtigt = true` nach § 9 Abs 3 IFG zur Verweigerung führt. Dass das UIG keine Ablehnung wegen
    wesentlicher und unverhältnismäßiger Beeinträchtigung der Behördentätigkeit kennt, folgt aus dem Wortlaut
    des § 6 UIG und aus BVwG W127 2304305-1 (zum Aufwand; das Gericht erörtert § 16 IFG nicht), nicht aus
    diesem Satz. -/
theorem uig_kern_verdraengt_ifg_ohne_beeintraechtigungsschranke :
    let g : Gegenstand := { kategorie := some .z1Umweltbestandteile, blossAbstrakteRechtsfrage := .nein }
    let s : Stelle := .behoerdeOderAufsichtsorgan false
    pruefeVerhaeltnisUigIfg { gegenstand := g, uigStelle := s,
                              uigAblehnungNachParagraph6 := .nein } = .nurUigAnwendbar ∧
    Zugang.entscheide s { gegenstand := g, unklarOhnePraezisierung := .nein,
                          schranken := { abs1 := Abs1.keine, abs2 := Abs2.keine } } = .mitteilung ∧
    IFG.Zugang.entscheide (.verwaltung none) { beeintraechtigt := true } = .verweigertAbs3 := by
  decide

/-- Befund (§ 16 IFG bei Ablehnung nach § 6 UIG): Lehnt das UIG eine Umweltinformation
    (`blossAbstrakteRechtsfrage := Wertung.nein`) nach § 6 UIG ab (`uigAblehnungNachParagraph6 := Wertung.ja`),
    weichen die beiden Lesarten der Sperrwirkung voneinander ab (`offenSperrwirkungBeiAblehnung`). -/
theorem ablehnung_nach_uig_sperrwirkung_lesarten :
    let lage : SubsidiaritaetLage :=
      { gegenstand := { kategorie := some .z3Massnahmen, blossAbstrakteRechtsfrage := .nein },
        uigStelle := .behoerdeOderAufsichtsorgan false,
        uigAblehnungNachParagraph6 := .ja }
    pruefeVerhaeltnisUigIfg lage = .offenSperrwirkungBeiAblehnung ∧
    ifgGesperrtNachLesart .abschliessendeSperrwirkung lage = some true ∧
    ifgGesperrtNachLesart .ergaenzenderIfgRueckgriff lage = some false := by
  decide

/-- Nicht-Leerheit der Vertiefungsfunktionen in `Verfahren.lean`: alle Ausgänge von `pruefeVerhaeltnisUigIfg`
    (einschließlich `offenVerhaeltnis`) und `ifgGesperrtNachLesart` werden erreicht. -/
example :
    let g : Gegenstand := { kategorie := some .z1Umweltbestandteile, blossAbstrakteRechtsfrage := .nein }
    let s : Stelle := .behoerdeOderAufsichtsorgan false
    pruefeVerhaeltnisUigIfg { gegenstand := g, uigStelle := s } = .offenVerhaeltnis ∧
    pruefeVerhaeltnisUigIfg { gegenstand := g, uigStelle := s, proaktiveVeroeffentlichung := true }
      = .offenProaktiveVeroeffentlichung ∧
    pruefeVerhaeltnisUigIfg { gegenstand := { kategorie := none }, uigStelle := s,
                              andereSonderregelung := .ja } = .offenAndereSonderregelung ∧
    pruefeVerhaeltnisUigIfg { gegenstand := { kategorie := none }, uigStelle := s }
      = .offenVerhaeltnis ∧
    ifgGesperrtNachLesart .abschliessendeSperrwirkung
      { gegenstand := g, uigStelle := s, proaktiveVeroeffentlichung := true } = none ∧
    ifgGesperrtNachLesart .abschliessendeSperrwirkung { gegenstand := g, uigStelle := s } = none ∧
    ifgGesperrtNachLesart .abschliessendeSperrwirkung
      { gegenstand := g, uigStelle := s, uigAblehnungNachParagraph6 := .nein } = some true ∧
    ifgGesperrtNachLesart .abschliessendeSperrwirkung
      { gegenstand := { kategorie := none }, uigStelle := s,
        andereSonderregelung := .nein } = some false := by
  decide

/-- Nicht-Leerheit der Annahmen von `pruefeVerhaeltnisUigIfg_bestimmt_bleibt`: Bei fehlender Bundeskompetenz
    steht `offenLandesUig` fest, auch wenn `uigAblehnungNachParagraph6` und `andereSonderregelung` später
    entschieden werden. -/
example :
    let g : Gegenstand :=
      { kategorie := some .z1Umweltbestandteile, blossAbstrakteRechtsfrage := .nein, bundeskompetenz := false }
    let s : Stelle := .behoerdeOderAufsichtsorgan false
    let lOffen : SubsidiaritaetLage := { gegenstand := g, uigStelle := s }
    let lEntschieden : SubsidiaritaetLage :=
      { lOffen with uigAblehnungNachParagraph6 := .nein, andereSonderregelung := .nein }
    pruefeVerhaeltnisUigIfg lEntschieden = pruefeVerhaeltnisUigIfg lOffen :=
  pruefeVerhaeltnisUigIfg_bestimmt_bleibt
    ⟨⟨rfl, rfl, rfl, Wertung.verfeinert_refl _⟩, rfl, Wertung.offen_verfeinert _, rfl,
      Wertung.offen_verfeinert _⟩ (by decide)

end AustrianLawLean.UIG.Verfahren

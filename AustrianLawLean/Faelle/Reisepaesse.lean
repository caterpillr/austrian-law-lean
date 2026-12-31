import AustrianLawLean.PassG.Versagung
import AustrianLawLean.PassG.Ausstellung
import AustrianLawLean.GebG.Reisedokumente

/-!
# Fall 7.7: Die Pässe für die Kreta-Reise

## Sachverhalt

Familie Berger wohnt in Wien (Hauptwohnsitz der Mutter Sabine im Bezirk, Sprengel der zuständigen
Behörde; daneben ein Wochenendhaus in Niederösterreich ohne Mittelpunkt der Lebensbeziehungen). Am
4. Dezember 2026 beantragt Sabine (41) bei der Behörde einen Reisepass als Expresspass; ihr alter
Reisepass ist am 1. Dezember 2023 abgelaufen und liegt noch in der Schublade. Für die Tochter Lena
(9, geboren am 1. März 2017) beantragt sie ebenfalls einen Express-Reisepass. Der Vater Peter, mit
dem Sabine gemeinsam die Obsorge hat, widerspricht dem Antrag, weil er die Reise nach Kreta nicht
will. Der Sohn Jonas (geboren am 5. Dezember 2010, am Antragstag also 15, am nächsten Tag 16) will
nur einen Personalausweis und beantragt ihn selbst, mit Zustimmung seiner Mutter. Sabines Bruder
Georg (52) hat vor einem Jahr auf eigenen Antrag die türkische Staatsangehörigkeit erworben; die
Beibehaltung der österreichischen war nicht bewilligt. Er möchte seinen österreichischen Pass
verlängern lassen.

Was kostet das alles, wer darf entscheiden, was gilt für Lena, wenn Peter widerspricht, und wie
steht es um Georg? Bis wann muss die Behörde über Sabines Antrag entscheiden?

## Was der Fall zeigt

Ein Familienausflug berührt vier Anschlüsse: Staatsbürgerschaft (StbG § 27), Meldewesen (Hauptwohnsitz,
§ 16 Abs 2 PassG), Obsorge (ABGB, § 8 Abs 2 PassG) und die Entscheidungsfrist des Verwaltungsverfahrens.

* **Alter bei der Antragstellung (Jonas):** Er zahlt 39 statt 91 Euro, weil er „bei der Antragstellung“
  das 16. Lebensjahr noch nicht vollendet hat, obwohl er bei der Aushändigung schon 16 ist
  (`jonas_personalausweis`). Er kann den Antrag als mündiger Minderjähriger selbst stellen, braucht
  aber die Zustimmung seiner Mutter; ohne sie fehlt sie (`jonas_antrag`).
* **Widerspruch des Vaters (Lena):** Weil beide Eltern mit der Obsorge betraut sind, widerspricht eine
  Person, der die Pflege und Erziehung zusteht; der Antrag braucht die Genehmigung des
  Pflegschaftsgerichts, vorher wird nichts ausgestellt. Wäre nur Sabine mit der Obsorge betraut,
  wäre der Widerspruch des Vaters ohne Wirkung (`lena_antrag`). Als Kind unter 12 bekommt sie einen
  Reisepass ohne Papillarlinienabdrücke; der Express kostet 67 Euro, normal 44 Euro
  (`lena_gebuehr`).
* **Sabine:** Der alte Pass (abgelaufen vor drei Jahren) ist mit dem neuen Pass zur Entwertung
  vorzulegen, weil er nicht länger als fünf Jahre abgelaufen ist; vor sechs Jahren wäre es nicht mehr
  nötig. Der Express kostet 148 Euro; die Behörde hat bis zum 4. März 2027 Zeit, erst danach wäre sie
  säumig (`sabine_pass`). Zuständig ist die Behörde ihres Hauptwohnsitzes (`zustaendigkeit`).
* **Georg:** Er hat die Staatsbürgerschaft nach § 27 StbG verloren und bekommt nach § 4 PassG keinen
  Pass; sein noch vorhandener Pass kann nach § 15 Abs 4 PassG ohne Bescheid entzogen werden, wenn er
  ihn ohne weiteres vorlegt (`georg`).
* **Kosten der Familie:** 148 Euro (Sabine, Express) + 67 Euro (Lena, Express) + 39 Euro (Jonas) =
  254 Euro (`gesamtkosten`). Davon bekommt das Land als Pauschale bei Ausstellung durch eine
  Landesbehörde 87 Euro für Sabines Pass, 67 Euro für Lenas (ganzer Betrag) und 39 Euro für Jonas
  (ganzer Betrag) (`verteilung`).

## Verwendete Normen

RIS, Fassung vom 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
PassG § 4 (`NOR40076252`), § 8 (`NOR40105904`), § 10a (`NOR40076273`), § 11 (`NOR40104177`), § 14
(`NOR40235253`), § 15 (`NOR40140383`), § 16 (`NOR40202664`), § 17 (`NOR40202665`), § 19
(`NOR40235254`); GebG § 14 Tarifpost 9 (`NOR40282517`, ab 10. Juli 2027 `NOR40282518`, gleiche
Beträge); StbG § 27 (siehe `StbG/Verlust.lean`); MeldeG § 1 (siehe `MeldeG/Meldepflicht.lean`);
ABGB §§ 21, 177 (siehe `ABGB/Geschaeftsfaehigkeit.lean`, `ABGB/Obsorge.lean`).

## Nicht modelliert

* Die Entscheidung des Pflegschaftsgerichts selbst (Wohl des Kindes, Verhältnismäßigkeit des
  Auslandsaufenthalts), der Nachweis der Obsorge (PassG-DV § 5), ob Sabine und Peter gemeinsam
  obsorgeberechtigt sind (Parameter), und die Lichtbilder.
* Ob Georg die Staatsbürgerschaft im Einzelfall verloren hat (Feststellung nach StbG § 27 samt
  Verhältnismäßigkeitsprüfung; im Fall angenommen), das Verfahren der Entziehung im Einzelnen.
* Die Gültigkeitsdauer von Lenas Pass: nach § 11 Abs 1 Z 3 kann sie wegen des Alters kürzer sein;
  der Fall setzt keine Kürzung an (Parameter, siehe `PassG/Ausstellung.lean`).
* Die Verschiebung eines Fristendes auf einen Werktag (hier ohne Wirkung: der 4. März 2027 ist ein
  Donnerstag; der Antragstag, Freitag der 4. Dezember 2026, ist ebenfalls ein Werktag).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 7.7: Die Pässe für die Kreta-Reise (PassG, GebG, StbG § 27, Obsorge) | `jonas_personalausweis`, `lena_antrag`, `georg`, `gesamtkosten`

namespace AustrianLawLean.Faelle.Reisepaesse

open PassG.Versagung PassG.Ausstellung GebG.Reisedokumente
open Grundlagen (Datum)
open AVG.Fristen (tagNr)

/-- Der Antragstag: 4. Dezember 2026. -/
def antragstag : Datum := ⟨2026, 12, 4⟩

/-- Sabines Hauptwohnsitz (Kennung 1) und das Wochenendhaus (Kennung 2, kein Mittelpunkt). -/
def sabinesWohnsitze : List MeldeG.Meldepflicht.Wohnsitz :=
  [{ id := 1, mittelpunkt := true, naheverhaeltnis := 9 },
   { id := 2, mittelpunkt := false, naheverhaeltnis := 2 }]

/-- Teil 1: Die Behörde des Wiener Sprengels (Kennungen 1 und 3) ist örtlich zuständig; eine Behörde in
    einem fremden Sprengel (Kennung 7) nicht, wenn sich Sabine dort nicht aufhält. Für ihren Pass ist
    der Bezirk die sachlich zuständige Behörde. -/
theorem zustaendigkeit :
    oertlichZustaendig sabinesWohnsitze [1, 3] false = .zustaendig ∧
    oertlichZustaendig sabinesWohnsitze [7] false = .nichtZustaendig ∧
    sachlichZustaendig .gewoehnlicherReisepass false = .bezirksverwaltungsbehoerdeOderBuergermeister := by
  decide

/-- Teil 2 (Sabine): Der Antrag ist in Ordnung; der alte Pass (abgelaufen 1. 12. 2023) ist
    vorzulegen; der Express kostet 148 Euro, nur das Land bekommt 87 Euro davon; die Behörde muss bis
    zum 4. März 2027 entscheiden und ist erst am 5. März 2027 säumig. -/
theorem sabine_pass :
    pruefe { alter := 41 } = .ausgestellt ∧
    vorlagepflicht { art := .gewoehnlicherReisepass, ablauf := ⟨2023, 12, 1⟩ }
      .gewoehnlicherReisepass false antragstag = true ∧
    vorlagepflicht { art := .gewoehnlicherReisepass, ablauf := ⟨2020, 12, 1⟩ }
      .gewoehnlicherReisepass false antragstag = false ∧
    gebuehrCent (.reisepass .express false) = 14800 ∧
    anteilLandGemeinde (.reisepass .express false) true = some 8700 ∧
    fristEnde ⟨2026, 12, 4⟩ = tagNr 2027 3 4 ∧
    saeumig ⟨2026, 12, 4⟩ (tagNr 2027 3 4) = false ∧
    saeumig ⟨2026, 12, 4⟩ (tagNr 2027 3 5) = true ∧
    ablaufdatum ⟨2026, 12, 4⟩ .gewoehnlicherReisepass {} = ⟨2036, 12, 4⟩ := by
  decide

/-- Teil 3 (Lena, 9): Weil beide Eltern die Obsorge haben und der Vater widerspricht, fehlt die
    Genehmigung des Pflegschaftsgerichts; mit Genehmigung wird ausgestellt. Hätte nur die Mutter die
    Obsorge, wäre der Widerspruch des Vaters ohne Wirkung. Lena bekommt den Reisepass ohne
    Papillarlinienabdrücke. -/
theorem lena_antrag :
    pruefe { alter := 9, obsorge := .beide, widerspruch := some .vater } = .genehmigungFehlt ∧
    pruefe { alter := 9, obsorge := .beide, widerspruch := some .vater, genehmigt := true }
      = .ausgestellt ∧
    pruefe { alter := 9, obsorge := .nurMutter, widerspruch := some .vater } = .ausgestellt ∧
    ohnePapillarlinien 9 = true ∧ antragsweg 9 = .vertreter := by
  decide

/-- Lenas Gebühr: Express 67 Euro, ohne Express 44 Euro (Tarifpost 9 Abs 1 Z 4 und 3). -/
theorem lena_gebuehr :
    gebuehrCent (reisepassFuer ⟨2017, 3, 1⟩ antragstag .express) = 6700 ∧
    gebuehrCent (reisepassFuer ⟨2017, 3, 1⟩ antragstag .normal) = 4400 := by
  decide

/-- Teil 4 (Jonas, 15): Der Antrag gelingt nur mit Zustimmung der Mutter; der Personalausweis kostet
    39 Euro (am Antragstag 15), obwohl er bei der Aushändigung schon 16 ist (91 Euro, wenn er am
    nächsten Tag beantragt hätte). -/
theorem jonas_antrag :
    antragsweg 15 = .selbstMitZustimmung ∧
    pruefe { alter := 15 } = .zustimmungFehlt ∧
    pruefe { alter := 15, zustimmung := true } = .ausgestellt := by
  decide

theorem jonas_personalausweis :
    gebuehrCent (personalausweisFuer ⟨2010, 12, 5⟩ antragstag) = 3900 ∧
    gebuehrCent (personalausweisFuer ⟨2010, 12, 5⟩ ⟨2026, 12, 5⟩) = 9100 := by
  decide

/-- Teil 5 (Georg): Er hat auf Antrag die türkische Staatsangehörigkeit erworben, die Beibehaltung ist
    nicht bewilligt (StbG § 27 Abs 1): Er verliert die Staatsbürgerschaft und bekommt keinen Pass
    (§ 4 PassG). Sein bisheriger Pass ist nach § 15 Abs 4 ohne Bescheid zu entziehen, wenn er ihn
    freiwillig vorlegt; legt er ihn nicht vor, braucht es einen Bescheid. -/
theorem georg :
    let e : StbG.Verlust.Erwerb :=
      { willenserklaerung := true, beibehaltungBewilligt := false, vollHandlungsfaehig := true,
        vertreterWillenserklaerungVorErwerb := false, vertreterSindEltern := false,
        pflegschaftsgerichtGenehmigt := false, minderjaehrigAb14 := false, selbstZugestimmt := false }
    besitztStaatsbuergerschaft (some e) = false ∧
    pruefe { alter := 52, staatsbuerger := besitztStaatsbuergerschaft (some e) }
      = .versagtKeineStaatsbuergerschaft ∧
    bescheidNoetig .staatsbuergerschaftVerloren true = false ∧
    bescheidNoetig .staatsbuergerschaftVerloren false = true := by
  decide

/-- Teil 6: Gesamtkosten der Familie: 148 + 67 + 39 Euro = 254 Euro. -/
theorem gesamtkosten :
    gebuehrCent (.reisepass .express false) + gebuehrCent (reisepassFuer ⟨2017, 3, 1⟩ antragstag .express)
      + gebuehrCent (personalausweisFuer ⟨2010, 12, 5⟩ antragstag) = 25400 := by
  decide

/-- Teil 7: Verteilung bei Ausstellung durch eine Landesbehörde: Sabines Pass 87 Euro für das Land,
    61 Euro für den Bund; bei Lenas Kinderpass und Jonas' ermäßigtem Personalausweis bekommt das Land
    den ganzen Betrag und der Bund nichts. -/
theorem verteilung :
    anteilLandGemeinde (.reisepass .express false) true = some 8700 ∧
    anteilBund (.reisepass .express false) true = some 6100 ∧
    anteilBund (.reisepass .express true) true = some 0 ∧
    anteilBund (.personalausweis true) true = some 0 := by
  decide

end AustrianLawLean.Faelle.Reisepaesse

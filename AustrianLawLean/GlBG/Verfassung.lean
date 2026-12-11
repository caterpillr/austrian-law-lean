import AustrianLawLean.GlBG.Tatbestaende
import AustrianLawLean.GlBG.Guetter
import AustrianLawLean.BVG.Gleichheit
import AustrianLawLean.EMRK.Diskriminierung

/-!
# Brücke: die Diskriminierungsmerkmale des GlBG und die Gleichheitsrechte der Verfassung (Art 7 B-VG, BVG gegen rassische Diskriminierung, Art 14 EMRK)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Dieses Modul ist die in AP 191 offen gebliebene Brücke. Es enthält **keine neue Rechtsnorm**, sondern vergleicht die Merkmalslisten des Gleichbehandlungsgesetzes
(`GlBG.Tatbestaende.Merkmal`, Gesetzesnummer 20003395) mit denen der Verfassung (`BVG.Gleichheit.Merkmal`, `EMRK.Diskriminierung.Anknuepfung`) und übergibt einen Sachverhalt von einem Modell ans andere, ohne eine
Wertung zu entscheiden. Der Wortlaut der verglichenen Normen steht in den Modulen, die sie modellieren:

* **Art 7 Abs 1 B-VG** (`NOR40152496`, siehe `BVG.Gleichheit`): Satz 1 „Alle Staatsbürger sind vor dem Gesetz gleich.“ Satz 2 „Vorrechte der Geburt, des Geschlechtes, des Standes, der Klasse und des Bekenntnisses sind ausgeschlossen.“ Satz 3 „Niemand darf wegen seiner Behinderung benachteiligt werden.“
* **BVG gegen rassische Diskriminierung** (`BGBl. Nr. 390/1973`, siehe `BVG.Gleichheit`): „Gesetzgebung und Vollziehung haben jede Unterscheidung aus dem alleinigen Grund der Rasse, der Hautfarbe, der Abstammung oder der nationalen oder ethnischen Herkunft zu unterlassen.“
* **Art 14 EMRK** (`NOR12016945`, siehe `EMRK.Diskriminierung`): „insbesondere im Geschlecht, in der Rasse, Hautfarbe, Sprache, Religion, in den politischen oder sonstigen Anschauungen, in nationaler oder sozialer Herkunft, in der Zugehörigkeit zu einer nationalen
  Minderheit, im Vermögen, in der Geburt oder im sonstigen Status“.
* **GlBG** (§ 3 und § 17 für das Arbeitsleben, § 30 und § 31 für Güter und Dienstleistungen): Geschlecht, ethnische Zugehörigkeit, Religion oder Weltanschauung, Alter, sexuelle Orientierung (siehe `GlBG.Tatbestaende`, `GlBG.Guetter`).

## Rechtsprechung

* **LG für ZRS Wien als Berufungsgericht, 34R217/23y** (18. 3. 2025, ECLI:AT:LG00003:2025:03400R00217.23Y.0318.000; Rechtssatz RWZ0000235, abgefragt mit `ris.py judikatur "B-VG Art7"`; das RIS führt ihn auch unter 34R30/25a, 34R25/25s und 34R23/25x, nicht gelesen): „Einer nur durch den Hauptwohnsitz der Kunden bestimmte unterschiedliche Preisgestaltung für öffentliche Verkehrsmittel mangelt es an einer sachlichen Rechtfertigung; die
  Ungleichbehandlung widerspricht daher dem Gleichbehandlungsgebot des Art 7 B-VG.“ Grundlage ist die „Fiskalgeltung der Grundrechte“: Die beklagten Verkehrsbetriebe stehen im Eigentum einer Gebietskörperschaft; für Private sagt die Entscheidung nichts. Dasselbe Gericht verneint in derselben Entscheidung den Anspruch nach §§ 31 ff GlBG („eine Verletzung des Gleichbehandlungsgebotes aufgrund der ethnischen Zugehörigkeit kann daher durch die Ungleichbehandlung nicht erkannt werden“), anders als 36R45/22t (30. 8. 2022) nach § 32 GlBG (siehe `GlBG.Guetter`). Dieselbe Preisgestaltung verletzt also nach 34R217/23y den Art 7 B-VG, begründet aber keinen Anspruch nach dem GlBG; ob beide Maßstäbe dieselben Merkmale tragen, folgt daraus nicht. Es sind Instanzgerichte; die Entscheidungen binden nicht (AGENTS.md 4.12). Eine Entscheidung des VfGH oder des OGH, die die Merkmalslisten des GlBG und der Verfassung einander gleichsetzt, wurde nicht gefunden. Zum Begriff selbst sagt 36R45/22t (Entscheidungstext): Die Ersetzung von „Rasse und ethnische Herkunft“ durch „ethnische Zugehörigkeit“ im Gesetzgebungsverfahren bedeute „nach dem Willen des Gesetzgebers keine Einschränkung des Anwendungsbereichs gegenüber der RL“, der Begriff sei „weit auszulegen, sodass sämtliche Bereiche dessen, was unter „Rasse“ und/oder „ethnischer Herkunft“ verstanden wird, vom GlBG erfasst werden“ (Instanzgericht; Materialien nicht gelesen). Das stützt die Zuordnung „ethnische Zugehörigkeit“ gleich „ethnische Herkunft“ (siehe Spannungen), gleichgesetzt wird dort aber das GlBG mit der Richtlinie 2000/43/EG, nicht mit dem BVG.
* **VfGH G230/2021** (30. 6. 2022, siehe `EMRK.Diskriminierung`): Besonders schwerwiegende Gründe verlangt der VfGH für Merkmale „wie sie in Art7 Abs1 Satz 2 B-VG oder auch in Art14 EMRK enthalten sind“, ebenso für „eine am Geschlecht oder an der sexuellen Orientierung anknüpfende Differenzierung“.
  Das trägt für das **Geschlecht** denselben strengen Maßstab in B-VG und EMRK (`geschlecht_strenger_massstab`). Für die **sexuelle Orientierung** sagt der Rechtssatz mehr, als das Modell abbildet: „Die Rechtsordnung soll Menschen unabhängig von ihrem Geschlecht und unabhängig von ihrer sexuellen Orientierung gleich behandeln, das ist ein wesentlicher Inhalt der einschlägigen Diskriminierungsverbote des Art7 Abs1 Satz 2 B-VG ebenso wie des Art14 EMRK.“ Der VfGH nennt die sexuelle Orientierung also zusammen mit dem Geschlecht im Zusammenhang mit Satz 2 des Art 7 Abs 1 B-VG und mit Art 14 EMRK (im entschiedenen Fall ging es um eine zugleich nach dem Geschlecht und der sexuellen Orientierung differenzierende Regelung); das Modell von Art 14 führte sie bis 10. 12. 2026 dagegen als „sonstigen Status“ mit dem Maßstab „ungeklärt“. Seit 11. 12. 2026 ist sie dort eine eigene Anknüpfung mit dem strengen Maßstab (`EMRK.Diskriminierung.Anknuepfung.sexuelleOrientierung`; `emrkAnknuepfung`). Für Art 7 Abs 1 B-VG gibt `bvgMerkmal` ihr weiter kein B-VG-Merkmal (siehe Spannungen): Der Rechtssatz nennt sie dort nur zusammen mit dem Geschlecht und für die konkrete Regelung (§ 144 ABGB), nicht als eigenes Merkmal des Satzes 2. Auch G258-259/2017 (Rechtssatz `JFR_20171204_17G00258_01`) trägt den strengen Maßstab nicht: Er spricht nur davon, „gleichgeschlechtliche Paare im Hinblick auf ihre sexuelle Orientierung“ nicht zu diskriminieren, im Zusammenhang mit dem Gleichheitssatz, ohne das Wort „schwerwiegend“. Die EGMR-Originale zur sexuellen Orientierung wurden **nicht gelesen**; die zur ethnischen Herkunft sind seit 11. 12. 2026 im Original gelesen (EGMR 13. 12. 2005, Nr. 55762/00 und 55974/00, Rn 55 und 56; EGMR (Große Kammer) 22. 12. 2009, Nr. 27996/06 und 34836/06, Rn 43 und 44; Wortlaut in `EMRK.Diskriminierung`) und tragen zusammen mit VfGH E2977/2021 (23. 6. 2022) die Anknüpfung `EMRK.Diskriminierung.Anknuepfung.ethnischeHerkunft` (Status `ja`, strenger Maßstab; `emrkAnknuepfung`). Für Art 7 Abs 1 B-VG ändert das nichts: Der Rechtssatz E2977/2021 trägt die ethnische Herkunft im Text nur über das BVG gegen rassische Diskriminierung und Art 21 GRC, nicht über Art 7 B-VG.

## Spannungen

### Das GlBG sagt „ethnische Zugehörigkeit“, die Verfassung „ethnische Herkunft“; Alter und sexuelle Orientierung nennt die Verfassung nicht, der VfGH verlangt für die sexuelle Orientierung aber „besonders schwerwiegende Gründe“
**Art:** Ergänzung

**Wortlaut:** Das GlBG verwendet in § 31 und § 17 „ethnische Zugehörigkeit“, das BVG gegen rassische Diskriminierung „der nationalen oder ethnischen Herkunft“. Art 7 Abs 1 B-VG nennt weder Alter noch sexuelle Orientierung; Art 14 EMRK nennt sie nicht ausdrücklich, er endet mit „im sonstigen Status“. Art 14 EMRK nennt aber „Rasse“, „nationaler oder sozialer Herkunft“ und „Zugehörigkeit zu einer nationalen Minderheit“; das Wort „ethnisch“ steht dort nicht.

**Rechtsprechung:** VfGH G230/2021: besonders schwerwiegende Gründe auch bei der sexuellen Orientierung („am Geschlecht oder an der sexuellen Orientierung anknüpfende Differenzierung“, Art 14 EMRK), deren Verbot der VfGH als „ein wesentlicher Inhalt der einschlägigen Diskriminierungsverbote des Art7 Abs1 Satz 2 B-VG ebenso wie des Art14 EMRK“ bezeichnet; für Art 7 Abs 1 B-VG nennt der Rechtssatz „besonders schwerwiegende Gründe“ für „die nach dem Geschlecht und der sexuellen Orientierung differenzierende Regelung des §144 ABGB“, also zusammen mit dem Geschlecht. Dass die sexuelle Orientierung allein ein Merkmal des Satzes 2 ist oder den strengen Maßstab nach Art 7 Abs 1 B-VG trägt, ist nicht entschieden (die Entscheidungen G258-259/2017 tragen es nicht, siehe oben). LG für ZRS Wien 36R45/22t (Instanzgericht): „ethnische Zugehörigkeit“ ersetze „Rasse und ethnische Herkunft“ ohne Einschränkung des Anwendungsbereichs gegenüber der Richtlinie. Keine Entscheidung eines Höchstgerichts, die „Zugehörigkeit“ und „Herkunft“ des BVG gleichsetzt, wurde gelesen; die Gleichsetzung ist eine **Lesart** des Modells. LG für ZRS Wien 34R217/23y (RWZ0000235): Art 7 B-VG ja, GlBG nein bei derselben Preisgestaltung (siehe `GlBG.Guetter`).

**Modell:** `bvgMerkmal` ordnet „ethnische Zugehörigkeit“ der „ethnischen Herkunft“ zu, „Religion oder Weltanschauung“ dem „Bekenntnis“ (Lesart: die Weltanschauung nennt Art 7 nicht), und gibt für Alter, sexuelle Orientierung und die Rechte nach § 5a keines an (`none`).
`none` heißt nicht „erlaubt“: Dann prüft `BVG.Gleichheit.pruefe` am allgemeinen Gleichheitssatz (Satz 1) und bleibt offen (`ohne_bvg_merkmal_nie_erlaubt`). `emrkAnknuepfung` führt Alter und die Rechte nach § 5a als `sonstigerStatus` mit der Wertung „offen“, die sexuelle Orientierung als `Anknuepfung.sexuelleOrientierung` (Status `ja`, strenger Maßstab, G230/2021; seit 11. 12. 2026, vorher `sonstigerStatus .offen`) und die ethnische Zugehörigkeit als `Anknuepfung.ethnischeHerkunft` (Status `ja`, strenger Maßstab wie die „Rasse“, EGMR-Urteile Rn 56 und Rn 43 im Original gelesen und VfGH E2977/2021; seit 11. 12. 2026, vorher `sonstigerStatus .offen`; Issues #607 und #781; `ethnische_herkunft_emrk_streng`). Die Zuordnung der GlBG-Merkmals „ethnische Zugehörigkeit“ zu dem des EGMR („ethnic origin“) bleibt eine **Lesart** (die Gleichsetzung von „Zugehörigkeit“ und „Herkunft“ sagt kein gelesenes Urteil). Bei Art 7 B-VG gilt `bvgMerkmal` unverändert. Bei der sexuellen Orientierung gilt der strenge Maßstab nur für Art 14 EMRK; nach Art 7 B-VG bleibt sie ohne Merkmal und wird nur nach Satz 1 geprüft (`sexuelle_orientierung_emrk_streng`: gleiche Eingaben, bei Art 14 EMRK `erlaubt .besondersSchwerwiegend`, bei Art 7 B-VG `erlaubt .sachlich`). Bei der ethnischen Herkunft haben beide Modelle ein Merkmal (B-VG: `BVG.Gleichheit.Merkmal.ethnischeHerkunft`, EMRK: `EMRK.Diskriminierung.Anknuepfung.ethnischeHerkunft`); `ethnische_herkunft_emrk_streng`. Das ist keine Aussage, dass Art 7 B-VG den strengen Maßstab nicht kennt, sondern dass der Rechtssatz ihn für die sexuelle Orientierung allein nicht trägt.

## Befunde

* **Die Zuordnung ist eine Lesart (`ethnisch_ist_ethnische_herkunft`, `religion_ist_bekenntnis`):** Geschlecht entspricht genau (`geschlecht_in_beiden_listen`); ethnische Zugehörigkeit und Religion oder Weltanschauung nur nach der Lesart, die Weltanschauung ohne Beleg.
* **Die ethnische Herkunft ist bei Art 14 EMRK ein Status mit strengem Maßstab (`ethnische_herkunft_emrk_streng`):** Seit 11. 12. 2026 ist sie nicht mehr `sonstigerStatus .offen`, sondern `Anknuepfung.ethnischeHerkunft` (EGMR: Diskriminierung wegen der ethnischen Herkunft ist eine Form der Rassendiskriminierung; im Original gelesen). Bei bejahter Rechtfertigung `erlaubt .besondersSchwerwiegend`, bei verneinter `verboten`, bei offener `offen .rechtfertigung`; vorher in allen drei Fällen `offen .status`. Art 7 B-VG ist unverändert (`bvgMerkmal`).
* **Alter und sexuelle Orientierung stehen nicht im Wortlaut der B-VG-Liste (`alter_kein_bvg_merkmal`):** Das Modell prüft sie deshalb nur nach Satz 1 (Art 2 StGG, nur für Staatsbürger): Für Nichtstaatsbürger ist die Gleichheitsprüfung dann `nichtBetroffen` (`keinStaatsbuerger`), nicht „erlaubt“. Bei der **sexuellen Orientierung geht der VfGH weiter** (G230/2021: strenger Maßstab bei Art 14 EMRK, bei Art 7 Abs 1 B-VG zusammen mit dem Geschlecht); das Modell bildet das für Art 14 EMRK seit 11. 12. 2026 ab (`sexuelle_orientierung_emrk_streng`), für Art 7 B-VG nicht, weil der Rechtssatz sie dort nicht allein trägt (siehe Spannungen). Das GlBG schützt diese Merkmale trotzdem, auch gegenüber Privaten.
* **Die Übertragung entscheidet nichts (`uebertragung_entscheidet_nie`):** Die Sachverhalte, die diese Brücke baut, tragen nur Merkmal, Unterscheidung und Vergleichbarkeit. Rechtfertigung, „alleiniger Grund“, Staatsbürger-Vorrecht und Art 14 bleiben offen, das Ergebnis ist nie `erlaubt` oder `verboten`. Dass das GlBG „wegen“ sagt und das BVG „aus dem alleinigen Grund“, wird nicht gleichgesetzt.
* **Geschlecht hat in B-VG und EMRK denselben strengen Maßstab (`geschlecht_strenger_massstab`):** Ist die Rechtfertigung bejaht, ist die Differenzierung in beiden Modellen nur mit „besonders schwerwiegenden Gründen“ erlaubt.
* **Die Güterregeln gehören zur Gleichheit:** Die Merkmale des Teils III (`Guetter.Merkmal`) haben alle eine EMRK-Anknüpfung und, soweit sie in der B-VG-Liste stehen, ein B-VG-Merkmal (`guetter_merkmale_zugeordnet`). Dass das GlBG nur zwei Merkmale für Güter kennt (Geschlecht, ethnische Zugehörigkeit), ist kein Maßstab der Verfassung.

**Annahmen:** Alle Rechtfertigungs- und Vergleichbarkeitswertungen sind Eingaben des Aufrufers.

## Nicht modelliert

* **Der Adressat:** Art 7 B-VG, das BVG gegen rassische Diskriminierung und Art 14 EMRK binden den Staat (Gesetzgeber, Vollziehung); das GlBG bindet **Private** (Arbeitgeber, Anbieter). Die Brücke vergleicht nur die Merkmale. Ob und wie die Grundrechte zwischen Privaten wirken (Drittwirkung), steht hier nicht.
* Das Unionsrecht (Richtlinien 2000/43/EG und 2004/113/EG, Charta der Grundrechte), die Prüfung am Gleichheitssatz im Einzelnen, der Rang der Normen und die Frage, ob das GlBG Staatsangehörigkeit erfasst (siehe `GlBG.Guetter`, dort als Lesart).
* Art 14 EMRK mit dem Protokoll Nr. 12; die Rechtsprechung des EGMR zu den Merkmalen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GlBG.Verfassung

open Grundlagen.Wertung

/-! ## Die Zuordnung der Merkmale -/

/-- Das B-VG-Merkmal (`BVG.Gleichheit.Merkmal`), das einem Merkmal des GlBG entspricht, soweit es eines gibt. `none` heißt „kein Merkmal der Liste“, **nicht** „erlaubt“.
    Geschlecht entspricht genau; „ethnische Zugehörigkeit“ ist als „ethnische Herkunft“ gelesen (Lesart), „Religion oder Weltanschauung“ als „Bekenntnis“ (Lesart, die Weltanschauung nennt Art 7 nicht). -/
def bvgMerkmal : Tatbestaende.Merkmal → Option BVG.Gleichheit.Merkmal
  | .geschlecht => some .geschlecht
  | .ethnischeZugehoerigkeit => some .ethnischeHerkunft
  | .religionOderWeltanschauung => some .bekenntnis
  | .familienrechte | .alter | .sexuelleOrientierung => none

/-- Die Anknüpfung nach Art 14 EMRK (`EMRK.Diskriminierung.Anknuepfung`) für ein Merkmal des GlBG. Geschlecht und Religion sind genannt (die Weltanschauung ebenso unter den „sonstigen Anschauungen“, mit
    demselben Maßstab, `weltanschauung_gleicher_massstab`); die sexuelle Orientierung ist eine eigene Anknüpfung mit dem strengen Maßstab (VfGH G230/2021, `sexuelle_orientierung_emrk_streng`); die ethnische Zugehörigkeit ist als
    ethnische Herkunft eine eigene Anknüpfung mit dem strengen Maßstab (EGMR, VfGH E2977/2021, `ethnische_herkunft_emrk_streng`; Lesart der Gleichsetzung von „Zugehörigkeit“ und „Herkunft“); alles andere ist ein
    „sonstiger Status“ mit der offenen Wertung, ob es einer ist. -/
def emrkAnknuepfung : Tatbestaende.Merkmal → EMRK.Diskriminierung.Anknuepfung
  | .geschlecht => .genannt .geschlecht
  | .religionOderWeltanschauung => .genannt .religion
  | .sexuelleOrientierung => .sexuelleOrientierung
  | .ethnischeZugehoerigkeit => .ethnischeHerkunft
  | .familienrechte | .alter => .sonstigerStatus .offen

/-- Der Sachverhalt nach Art 7 B-VG und dem BVG gegen rassische Diskriminierung für eine Unterscheidung nach einem Merkmal des GlBG. Übertragen werden nur Staatsbürgerschaft, Unterscheidung und Vergleichbarkeit;
    Rechtfertigung, alleiniger Grund, Staatsbürger-Vorrecht und Art 14 bleiben offen. -/
def bvgSachverhalt (m : Tatbestaende.Merkmal) (staatsbuerger differenziert : Bool) (vergleichbar : Wertung) : BVG.Gleichheit.Sachverhalt :=
  { staatsbuerger := staatsbuerger, anknuepfung := bvgMerkmal m, differenziert := differenziert, vergleichbar := vergleichbar }

/-- Der Sachverhalt nach Art 14 EMRK für eine Unterscheidung nach einem Merkmal des GlBG. Das Konventionsrecht, die Vergleichbarkeit und die Rechtfertigung geben die Aufrufer an (Voreinstellung offen). -/
def emrkSachverhalt (m : Tatbestaende.Merkmal) (konventionsrecht : Wertung) (differenziert : Bool) (vergleichbar : Wertung) : EMRK.Diskriminierung.Sachverhalt :=
  { konventionsrecht := konventionsrecht, anknuepfung := emrkAnknuepfung m, differenziert := differenziert, vergleichbar := vergleichbar }

/-- Ist das Ergebnis eine Entscheidung (`erlaubt` oder `verboten`)? -/
def BVG.entschieden : BVG.Gleichheit.Ergebnis → Bool
  | .erlaubt _ | .verboten _ => true
  | .nichtBetroffen _ | .offen _ => false

/-- Ist das Ergebnis eine Entscheidung (`erlaubt` oder `verboten`)? -/
def EMRK.entschieden : EMRK.Diskriminierung.Ergebnis → Bool
  | .erlaubt _ | .verboten => true
  | .nichtBetroffen _ | .offen _ => false

/-! ## Sätze -/

/-- **Geschlecht steht in beiden Listen:** Das Geschlecht des GlBG ist das Geschlecht des Art 7 Abs 1 Satz 2 B-VG und das genannte Geschlecht des Art 14 EMRK. -/
theorem geschlecht_in_beiden_listen :
    bvgMerkmal .geschlecht = some .geschlecht ∧ emrkAnknuepfung .geschlecht = .genannt .geschlecht := by
  decide

/-- **Lesart: ethnische Zugehörigkeit ist ethnische Herkunft:** Das GlBG sagt „Zugehörigkeit“, das BVG „Herkunft“. Dass beides dasselbe ist, folgt aus keiner gelesenen Entscheidung eines Höchstgerichts; das LG für ZRS Wien (36R45/22t) setzt das GlBG-Merkmal mit „Rasse“ und „ethnischer Herkunft“ der Richtlinie gleich (siehe Spannungen). -/
theorem ethnisch_ist_ethnische_herkunft :
    bvgMerkmal .ethnischeZugehoerigkeit = some .ethnischeHerkunft ∧ BVG.Gleichheit.Merkmal.herkunft .ethnischeHerkunft = .bvg := by
  decide

/-- **Lesart: Religion oder Weltanschauung ist Bekenntnis:** Art 7 nennt das Bekenntnis, nicht die Weltanschauung. -/
theorem religion_ist_bekenntnis :
    bvgMerkmal .religionOderWeltanschauung = some .bekenntnis ∧ BVG.Gleichheit.Merkmal.herkunft .bekenntnis = .satz2 := by
  decide

/-- **Alter, sexuelle Orientierung und die Rechte nach § 5a nennt der Wortlaut des B-VG nicht:** `none`, also nur Satz 1; ein Nichtstaatsbürger ist dann `nichtBetroffen` (`keinStaatsbuerger`), nicht „erlaubt“, ein Staatsbürger offen. Bei der sexuellen Orientierung sagt der VfGH in G230/2021 mehr (siehe Spannungen); der Satz beweist nur das Verhalten des Modells. -/
theorem alter_kein_bvg_merkmal :
    bvgMerkmal .alter = none ∧ bvgMerkmal .sexuelleOrientierung = none ∧ bvgMerkmal .familienrechte = none ∧
    BVG.Gleichheit.pruefe (bvgSachverhalt .alter false true .ja) = .nichtBetroffen .keinStaatsbuerger ∧
    BVG.Gleichheit.pruefe (bvgSachverhalt .sexuelleOrientierung false true .ja) = .nichtBetroffen .keinStaatsbuerger ∧
    BVG.Gleichheit.pruefe (bvgSachverhalt .alter true true .ja) = .offen .rechtfertigung := by
  decide

/-- **Ohne B-VG-Merkmal nie „erlaubt“:** Bei Alter, sexueller Orientierung und den Rechten nach § 5a entscheidet die Brücke nichts; ohne Rechtfertigung ist das Ergebnis `nichtBetroffen` oder `offen`. -/
theorem ohne_bvg_merkmal_nie_erlaubt (m : Tatbestaende.Merkmal) (h : bvgMerkmal m = none) (sb d : Bool) (v : Wertung) :
    BVG.entschieden (BVG.Gleichheit.pruefe (bvgSachverhalt m sb d v)) = false := by
  cases m <;> simp [bvgMerkmal] at h <;> cases sb <;> cases d <;> cases v <;> decide

/-- **Die Übertragung entscheidet nie:** Für jedes Merkmal des GlBG ist das Ergebnis nach B-VG ebenso wie nach Art 14 EMRK (mit offener Rechtfertigung) weder `erlaubt` noch `verboten`; es ist `nichtBetroffen`
    oder `offen`. Auch die Rechtfertigung, der alleinige Grund, das Staatsbürger-Vorrecht und Art 14 sind offen. -/
theorem uebertragung_entscheidet_nie (m : Tatbestaende.Merkmal) (sb d : Bool) (v k : Wertung) :
    BVG.entschieden (BVG.Gleichheit.pruefe (bvgSachverhalt m sb d v)) = false ∧
    EMRK.entschieden (EMRK.Diskriminierung.pruefe (emrkSachverhalt m k d v)) = false := by
  cases m <;> cases sb <;> cases d <;> cases v <;> cases k <;> decide

/-- **Geschlecht: derselbe strenge Maßstab in B-VG und EMRK:** Ist die Rechtfertigung bejaht, ist die Differenzierung nach dem Geschlecht in beiden Modellen nur mit besonders schwerwiegenden Gründen erlaubt; bei verneinter
    Rechtfertigung ist sie verboten. -/
theorem geschlecht_strenger_massstab :
    BVG.Gleichheit.pruefe { bvgSachverhalt .geschlecht true true .ja with rechtfertigung := .ja } = .erlaubt .besondersSchwerwiegend ∧
    BVG.Gleichheit.pruefe { bvgSachverhalt .geschlecht true true .ja with rechtfertigung := .nein } = .verboten .satz2 ∧
    EMRK.Diskriminierung.pruefe { emrkSachverhalt .geschlecht .ja true .ja with rechtfertigung := .ja } = .erlaubt .besondersSchwerwiegend ∧
    EMRK.Diskriminierung.pruefe { emrkSachverhalt .geschlecht .ja true .ja with rechtfertigung := .nein } = .verboten := by
  decide

/-- **Weltanschauung: derselbe Maßstab wie Religion:** „Religion“ und „sonstige Anschauungen“ sind genannte Merkmale mit dem strengen Maßstab; das Modell mit „Religion“ gilt für beide. -/
theorem weltanschauung_gleicher_massstab :
    (EMRK.Diskriminierung.Anknuepfung.genannt .religion).massstab = (EMRK.Diskriminierung.Anknuepfung.genannt .sonstigeAnschauung).massstab ∧
    emrkAnknuepfung .religionOderWeltanschauung = .genannt .religion := by
  decide

/-- **Sexuelle Orientierung: streng bei Art 14 EMRK, nur Satz 1 bei Art 7 B-VG (VfGH G230/2021):** Mit bejahter Rechtfertigung ist die Differenzierung nach Art 14 EMRK nur mit besonders
    schwerwiegenden Gründen erlaubt (`erlaubt .besondersSchwerwiegend`), bei verneinter Rechtfertigung verboten. Nach Art 7 B-VG hat die sexuelle Orientierung kein Merkmal (`bvgMerkmal = none`); die Prüfung geht nach Satz 1
    (bei bejahter Rechtfertigung `erlaubt .sachlich`, bei verneinter `verboten .satz1`). Der Unterschied ist nicht „Art 7 B-VG ist milder“, sondern: G230/2021 trägt den strengen Maßstab für die sexuelle Orientierung allein nur bei
    Art 14 EMRK, bei Art 7 Abs 1 B-VG nur zusammen mit dem Geschlecht. Ob er dort auch allein gilt, ist nicht entschieden. -/
theorem sexuelle_orientierung_emrk_streng :
    emrkAnknuepfung .sexuelleOrientierung = .sexuelleOrientierung ∧
    EMRK.Diskriminierung.pruefe { emrkSachverhalt .sexuelleOrientierung .ja true .ja with rechtfertigung := .ja } = .erlaubt .besondersSchwerwiegend ∧
    EMRK.Diskriminierung.pruefe { emrkSachverhalt .sexuelleOrientierung .ja true .ja with rechtfertigung := .nein } = .verboten ∧
    EMRK.Diskriminierung.pruefe (emrkSachverhalt .sexuelleOrientierung .ja true .ja) = .offen .rechtfertigung ∧
    EMRK.Diskriminierung.pruefe { emrkSachverhalt .sexuelleOrientierung .nein true .ja with rechtfertigung := .ja } = .nichtBetroffen .keinKonventionsrecht ∧
    bvgMerkmal .sexuelleOrientierung = none ∧
    BVG.Gleichheit.pruefe { bvgSachverhalt .sexuelleOrientierung true true .ja with rechtfertigung := .ja } = .erlaubt .sachlich ∧
    BVG.Gleichheit.pruefe { bvgSachverhalt .sexuelleOrientierung true true .ja with rechtfertigung := .nein } = .verboten .satz1 := by
  decide

/-- **Ethnische Herkunft: streng bei Art 14 EMRK (EGMR, VfGH E2977/2021), Art 7 B-VG unverändert:** Mit bejahter Rechtfertigung ist die Differenzierung nach Art 14 EMRK nur mit besonders schwerwiegenden Gründen erlaubt
    (`erlaubt .besondersSchwerwiegend`), bei verneinter Rechtfertigung verboten, bei offener offen; ohne Konventionsrecht `nichtBetroffen`. Das Ergebnis ist dasselbe wie bei der „Rasse“. Das B-VG-Merkmal bleibt die ethnische Herkunft (Lesart,
    `ethnisch_ist_ethnische_herkunft`). Der strengere Satz des EGMR (keine Rechtfertigung bei ausschließlicher oder entscheidender Anknüpfung) steckt nicht im Maßstab, sondern in der Wertung `rechtfertigung` des Aufrufers. -/
theorem ethnische_herkunft_emrk_streng :
    emrkAnknuepfung .ethnischeZugehoerigkeit = .ethnischeHerkunft ∧
    EMRK.Diskriminierung.pruefe { emrkSachverhalt .ethnischeZugehoerigkeit .ja true .ja with rechtfertigung := .ja } = .erlaubt .besondersSchwerwiegend ∧
    EMRK.Diskriminierung.pruefe { emrkSachverhalt .ethnischeZugehoerigkeit .ja true .ja with rechtfertigung := .nein } = .verboten ∧
    EMRK.Diskriminierung.pruefe (emrkSachverhalt .ethnischeZugehoerigkeit .ja true .ja) = .offen .rechtfertigung ∧
    EMRK.Diskriminierung.pruefe { emrkSachverhalt .ethnischeZugehoerigkeit .nein true .ja with rechtfertigung := .ja } = .nichtBetroffen .keinKonventionsrecht ∧
    EMRK.Diskriminierung.pruefe (emrkSachverhalt .ethnischeZugehoerigkeit .ja true .ja) = EMRK.Diskriminierung.pruefe (emrkSachverhalt .geschlecht .ja true .ja) ∧
    bvgMerkmal .ethnischeZugehoerigkeit = some .ethnischeHerkunft := by
  decide

/-- **Nicht genannte Merkmale sind „sonstiger Status“ mit offener Wertung:** Für Alter und die Rechte nach § 5a bleibt Art 14 EMRK an der Statusfrage offen, auch wenn
    ein Konventionsrecht betroffen und die Rechtfertigung bejaht ist (die Statusfrage entscheidet das Modell nicht). -/
theorem sonstiger_status_bleibt_offen (m : Tatbestaende.Merkmal) (h : emrkAnknuepfung m = .sonstigerStatus .offen) :
    EMRK.Diskriminierung.pruefe { emrkSachverhalt m .ja true .ja with rechtfertigung := .ja } = .offen .status := by
  cases m <;> simp [emrkAnknuepfung] at h <;> decide

/-- **Die Zuordnung der nicht genannten Merkmale ist festgelegt:** Alter und die Rechte nach § 5a sind „sonstiger Status“ mit der offenen Wertung (der Satz davor setzt diese Zuordnung nur voraus, er legt sie nicht fest). -/
theorem alter_familienrechte_sonstiger_status :
    emrkAnknuepfung .alter = .sonstigerStatus .offen ∧ emrkAnknuepfung .familienrechte = .sonstigerStatus .offen := by
  decide

/-- **Alle Merkmale des Teils III sind zugeordnet:** Geschlecht und ethnische Zugehörigkeit haben je ein B-VG-Merkmal und eine EMRK-Anknüpfung (beide Lesart bei der ethnischen Zugehörigkeit); die Zuordnung geht über
    `Guetter.Merkmal.alsTatbestandsmerkmal`. -/
theorem guetter_merkmale_zugeordnet (m : Guetter.Merkmal) :
    (bvgMerkmal m.alsTatbestandsmerkmal).isSome = true := by
  cases m <;> decide

/-- **Die Staatsangehörigkeit ist nur über eine Wertung ein Merkmal des GlBG:** Das Inserat „nur Inländer“ knüpft an die Staatsangehörigkeit an; sie wird dem Merkmal ethnische Zugehörigkeit zugeordnet, aber nur so weit, wie die Wertung
    `w` es bejaht (`Guetter.Anknuepfung.vorliegt`; `Guetter.inlaender_inserat_ausgaenge`). Ob das B-VG-Merkmal der „nationalen oder ethnischen Herkunft“ sie erfasst, ist nicht gelesen; die Brücke entscheidet es nicht. -/
theorem staatsangehoerigkeit_nur_ueber_wertung (w : Wertung) :
    (Guetter.Anknuepfung.staatsangehoerigkeit w).dasMerkmal = .ethnischeZugehoerigkeit ∧ (Guetter.Anknuepfung.staatsangehoerigkeit w).vorliegt = w := by
  exact ⟨rfl, rfl⟩

end AustrianLawLean.GlBG.Verfassung

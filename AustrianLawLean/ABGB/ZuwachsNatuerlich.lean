import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Natürlicher Zuwachs: Früchte, Tiernutzungen, Inseln, verlassenes Flussbett, Anspülung (§§ 404 bis 412 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweites Hauptstück, Viertes Hauptstück „Von Erwerbung des Eigenthumes durch Zuwachs“: § 404 (`NOR12018132`), § 405 (`NOR12018133`), § 406 (`NOR12018134`), § 407 (`NOR12018135`), § 408 (`NOR12018136`), § 409 (`NOR12018137`), § 410 (`NOR12018138`), § 411 (`NOR12018139`) und § 412 (`NOR12018140`), alle unverändert seit 1. Jänner 1812. Die Uferbefestigung (§ 413) steht in `ABGB.Uferbefestigung`, der künstliche Zuwachs (§§ 414 bis 420) in `ABGB.Verarbeitung` und `ABGB.BauAufFremdem`, das Miteigentum in `ABGB.Miteigentum`.

Zitate:
* **§ 404 ABGB:** „Zuwachs heißt alles, was aus einer Sache entsteht, oder neu zu derselben kommt, ohne daß es dem Eigenthümer von jemand Andern übergeben worden ist. Der Zuwachs wird durch Natur, durch Kunst, oder durch beyde zugleich bewirkt.“
* **§ 405 ABGB:** „Die natürlichen Früchte eines Grundes, nähmlich solche Nutzungen, die er, ohne bearbeitet zu werden, hervorbringt, als: Kräuter, Schwämme und dergleichen, wachsen dem Eigenthümer des Grundes, so wie alle Nutzungen, welche aus einem Thiere entstehen, dem Eigenthümer des Thieres zu.“
* **§ 406 ABGB:** „Der Eigenthümer eines Thieres, welches durch das Thier eines andern befruchtet wird, ist diesem keinen Lohn schuldig, wenn er nicht bedungen worden ist.“
* **§ 407 ABGB:** „Wenn in der Mitte eines Gewässers eine Insel entsteht, so sind die Eigenthümer der nach der Länge derselben an beyden Ufern liegenden Grundstücke ausschließend befugt, die entstandene Insel in zwey gleichen Theilen sich zuzueignen, und nach Maß der Länge ihrer Grundstücke unter sich zu theilen. Entsteht die Insel auf der einen Hälfte des Gewässers, so hat der Eigenthümer des nähern Uferlandes allein darauf Anspruch. Inseln auf schiffbaren Flüssen bleiben dem Staate vorbehalten.“
* **§ 408 ABGB:** „Werden bloß durch die Austrocknung des Gewässers, oder durch desselben Theilung in mehrere Arme, Inseln gebildet, oder Grundstücke überschwemmt; so bleiben die Rechte des vorigen Eigenthumes unverletzt.“
* **§ 409 ABGB:** „Wenn ein Gewässer sein Beet verläßt, so haben vor Allem die Grundbesitzer, welche durch den neuen Lauf des Gewässers Schaden leiden, das Recht, aus dem verlassenen Beete oder dessen Werthe entschädigt zu werden.“
* **§ 410 ABGB:** „Außer dem Falle einer solchen Entschädigung gehört das verlassene Beet, so wie von einer entstandenen Insel verordnet wird, den angränzenden Uferbesitzern.“
* **§ 411 ABGB:** „Das Erdreich, welches ein Gewässer unmerklich an ein Ufer anspühlt, gehört dem Eigenthümer des Ufers.“
* **§ 412 ABGB:** „Wird aber ein merklicher Erdtheil durch die Gewalt des Flusses an ein fremdes Ufer gelegt; so verliert der vorige Besitzer sein Eigenthumsrecht darauf nur in dem Falle, wenn er es in einer Jahresfrist nicht ausübt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 404 (1 Treffer), § 405 (6), § 406 (0), § 407 (2), § 408 (1), § 409 (2), § 410 (5), § 411 (2), § 412 (2); alle Treffer gelesen. Nicht abgefragt: VwGH und VfGH.
* **§ 404, OGH RS0030886** (`ECLI:AT:OGH0002:1977:RS0030886`, 2 Ob 549/77): Wird das auf der gemeinsamen Liegenschaft errichtete Wohnhaus durch Zubau auf Kosten eines Eigentümers vergrößert, müsse der Ausbau »als Zuwachs an der gemeinschaftlichen Liegenschaft behandelt werden«; Vereinbarungen über die Aufteilung der Erträgnisse blieben verbindlich. Nicht modelliert (Wohnungseigentum).
* **§ 405, OGH RS0010213** (`ECLI:AT:OGH0002:1976:RS0010213`, zuletzt 1 Ob 506/94): »Der redliche Besitzer hat für die abgetrennten Früchte dem Eigentümer der Muttersache keinerlei Ersatz zu leisten. Insbesonders ist auch ein Anspruch nach § 1041 ABGB hinsichtlich des Wertes dieser Früchte ausgeschlossen.« **RS0010223** (`ECLI:AT:OGH0002:1976:RS0010223`, 6 Ob 682/76): »Der Grundsatz, daß sich nach der Abtrennung das Eigentum an der Muttersache im Eigentum an der Frucht fortsetzt, wird u.a. durch den Eigentumserwerb des redlichen Besitzers gem § 330 ABGB eingeschränkt.« Das trägt `redlicherBesitzer` in `zuwachs405`. **RS0009832:** »Vor der Absonderung sind Früchte nicht sonderrechtsfähig.« **RS0009831:** Auch das nach forstwirtschaftlichen Grundsätzen nicht schlagbare geschlägerte Holz falle unter den Begriff Naturalfrüchte. **RS0099595:** Verfallserkenntnisse erstreckten sich auch auf die Früchte der für verfallen erklärten Sachen (Hunde). **RS0012147:** Negatorienklage und Dienstbarkeit, betrifft § 523, nicht verwertet.
* **§ 407, OGH RS0011038** (`ECLI:AT:OGH0002:1959:RS0011038`, 1 Ob 177/59): »Bloß durch Austrocknung des Gewässers oder durch dessen Teilung in mehrere Arme entstandene Inseln oder überschwemmte Grundstücke lassen die Rechte des vorigen Eingetümers unverletzt.« Das ist der Wortlaut des § 408 (`bleibtEigentum408`). **RS0011047:** »§ 411 ABGB findet auf Teiche und Seen keine Anwendung.« Das RIS führt ihn zu den §§ 407 bis 413.
* **§ 409, OGH RS0012010** (`ECLI:AT:OGH0002:1952:RS0012010`, 2 Ob 645/52): »Eigentumserwerb am verlassenen Flußbett.« (nur Überschrift, kein Inhalt; nicht verwertet).
* **§ 410, OGH RS0011043** (`ECLI:AT:OGH0002:1968:RS0011043`, zuletzt 2004): »§ 410 ABGB wurde durch § 4 WRG 1934 bezüglich der öffentlichen Gewässer derogiert. § 4 Abs 1 zweiter Satz WRG 1934 und WRG 1959 enthalten eine widerlegbare Vermutung.« **RS0011042** (`ECLI:AT:OGH0002:1993:RS0011042`, 1 Ob 3/93): »Die Anwendbarkeit des § 410 ABGB setzt eine Änderung des Gewässerlaufes durch Naturgewalt voraus.« Siehe Spannungen. **RS0011045, RS0011046** (Doppelveräußerung, Vorkaufsrecht): gelesen; sie sind zu § 410 geführt, betreffen aber nicht seinen Inhalt; nicht verwertet.
* **§ 411, OGH RS0123534** (`ECLI:AT:OGH0002:2008:RS0123534`, zuletzt 1 Ob 100/13g): »Bei öffentlichem Wassergut im Sinne des § 4 Abs 1 oder Abs 4 WRG bleibt für einen originären Eigentumserwerb nach § 411 ABGB kein Raum.« Siehe Spannungen.
* **§ 412, OGH RS0132874** (`ECLI:AT:OGH0002:2019:RS0132874`, 6 Ob 107/19g): An der Verbindlichkeit der Naturgrenze sei bei nicht im Grenzkataster eingetragenen Grundstücken festzuhalten, auch wenn Bodenbewegungen zu einer großflächigen Verschiebung der Erdoberfläche führen. Nicht modelliert.
* **§ 406:** keine Rechtssätze im RIS (0 Treffer).

## Spannungen

### § 410: Das verlassene Beet gehört nach der Rechtsprechung den Uferbesitzern nur bei Änderung des Laufs durch Naturgewalt und nicht bei öffentlichen Gewässern
**Art:** Einschränkung

**Wortlaut:** § 410 „Außer dem Falle einer solchen Entschädigung gehört das verlassene Beet, so wie von einer entstandenen Insel verordnet wird, den angränzenden Uferbesitzern.“ (`NOR12018138`)

**Rechtsprechung:** OGH RS0011043: »§ 410 ABGB wurde durch § 4 WRG 1934 bezüglich der öffentlichen Gewässer derogiert. § 4 Abs 1 zweiter Satz WRG 1934 und WRG 1959 enthalten eine widerlegbare Vermutung.« OGH RS0011042: »Die Anwendbarkeit des § 410 ABGB setzt eine Änderung des Gewässerlaufes durch Naturgewalt voraus.«

**Modell:** `beetUferbesitzer410` hat zwei Lesarten (`Lesart410`). Nach dem Wortlaut gehört das Beet den angrenzenden Uferbesitzern; nach der Rechtsprechung nur bei Änderung des Laufs durch Naturgewalt, und bei öffentlichen Gewässern steht die Zuordnung auf `offen`, weil `beetUferbesitzer410` die Vermutung des § 4 WRG (`WRG.Wassergut4.stellung`) nicht rechnet. Die Lesarten gehen genau dann auseinander, wenn keine Naturgewalt vorliegt oder das Gewässer öffentlich ist (`lesarten410_weichen_ab_gdw`).

### § 411: Die Anspülung erfasst nach der Rechtsprechung weder Teiche und Seen noch öffentliches Wassergut
**Art:** Einschränkung

**Wortlaut:** § 411 „Das Erdreich, welches ein Gewässer unmerklich an ein Ufer anspühlt, gehört dem Eigenthümer des Ufers.“ (`NOR12018139`)

**Rechtsprechung:** OGH RS0011047: »§ 411 ABGB findet auf Teiche und Seen keine Anwendung.« OGH RS0123534: »Bei öffentlichem Wassergut im Sinne des § 4 Abs 1 oder Abs 4 WRG bleibt für einen originären Eigentumserwerb nach § 411 ABGB kein Raum.«

**Modell:** `uferEigentuemerErwirbt411` hat zwei Lesarten (`Lesart411`). Der Wortlaut spricht von „ein Gewässer“ ohne Unterscheidung; nach der Rechtsprechung entfällt der Erwerb bei Teichen und Seen und bei öffentlichem Wassergut. Die Lesarten gehen genau dann auseinander, wenn die Anspülung unmerklich ist und entweder ein Teich oder See oder öffentliches Wassergut vorliegt (`lesarten411_weichen_ab_gdw`). Der Rechtssatz RS0011047 nennt den Grund nicht; die Entscheidungstexte sind nicht gelesen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 405 „ohne bearbeitet zu werden“: Früchte, die der Grund erst durch Bearbeitung hervorbringt, erfasst der Wortlaut nicht; das Modell gibt dafür keinen Eigentümer an (`zuwachs405` liefert `none`, Ausgang „nicht geregelt“).
* § 406 „wenn er nicht bedungen worden ist“: Wer „bedungen“ hat (die Höhe des Lohns) sagt der Wortlaut nicht; das Modell nimmt den bedungenen Lohn als Parameter (`lohn406`).
* § 407 „in zwey gleichen Theilen“: Bei ungerader Fläche sind zwei gleiche Teile nicht möglich; das Modell weist jedem Ufer die abgerundete Hälfte zu und führt den Rest als ungeteilt (`haelfte407`, `ungeteilterRest407`). Wer den Rest erhält, sagt der Wortlaut nicht.
* § 407 „nach Maß der Länge ihrer Grundstücke“: Ob die Länge der Uferlinie oder der Grundstücksseite gemeint ist, sagt der Wortlaut nicht; das Modell nimmt die Längen als Parameter (`anteilGrundstueck407`).
* § 407 „Inseln auf schiffbaren Flüssen bleiben dem Staate vorbehalten“: „Vorbehalten“ heißt nach dem Wortlaut nicht, dass der Staat sie erwirbt; das Modell führt den Ausgang „Staat vorbehalten“ (`Zuordnung407.staatVorbehalten`) und sagt nichts zum Erwerb.
* § 409 „aus dem verlassenen Beete oder dessen Werthe entschädigt zu werden“: Das Modell nimmt die Entschädigung als durch den Wert des Beetes begrenzt (der Anspruch richtet sich auf das Beet oder seinen Wert); eine weitergehende Entschädigung folgt aus § 409 nicht.
* § 412 „in einer Jahresfrist“: Der Wortlaut nennt den Beginn der Frist nicht; das Modell nimmt den Tag der Anlandung als Beginn (`fristEnde412`). Wie der Eigentümer sein Recht „ausübt“, sagt der Wortlaut nicht; das Modell nimmt den Zeitpunkt der Ausübung als Tatsache der Eingabe.

## Befunde

* **§ 405: Früchte eines unbearbeiteten Grundes wachsen dem Grundeigentümer zu, Nutzungen eines Tieres dem Tiereigentümer; bearbeitete Früchte regelt § 405 nicht; ein redlicher Besitzer erwirbt die abgetrennten Früchte (RS0010223) (`zuwachs405`, `zuwachs405_gdw`, `bearbeitet_nicht_geregelt`, `redlicher_besitzer_erwirbt_fruechte`).**
* **§ 406: Kein Lohn für die Befruchtung, außer er ist bedungen (`lohn406`, `ohne_bedingung_kein_lohn`, `bedungener_lohn_geschuldet`).**
* **§§ 407, 408: Eine in der Mitte eines Gewässers neu entstandene Insel gehört je zur Hälfte den Uferseiten, nach Länge geteilt; auf einer Hälfte dem näheren Ufer; auf schiffbaren Flüssen ist sie dem Staat vorbehalten, im öffentlichen Wassergut dem Bund (§ 4 Abs 5 WRG, `WRG.Wassergut4.insel`); entsteht sie durch Austrocknung, Teilung oder Überschwemmung, bleiben die alten Rechte (`insel407`, `neubildung_mitte`, `neubildung_halbe`, `schiffbar_staat_vorbehalten`, `bleibtEigentum408`, `austrocknung_bleibt`, `anteilGrundstueck407`, `zwei_haelften_und_rest`, `anteil_hoechstens_haelfte`, `ganze_uferlaenge_ganze_haelfte`).**
* **§§ 409, 410: Die Grundbesitzer, die durch den neuen Lauf Schaden leiden, werden vorrangig aus dem Beet oder seinem Wert entschädigt; der Rest gehört den Uferbesitzern (`entschaedigung409`, `rest410`, `entschaedigung_und_rest_ergeben_wert`, `ohne_schaden_ganzer_wert_an_ufer`, `schaden_ueber_wert_kein_rest`).**
* **§ 411: Unmerklich angespültes Erdreich gehört dem Uferbesitzer (`uferEigentuemerErwirbt411`, `lesarten411_weichen_ab_gdw`).**
* **§ 412: Der vorige Besitzer verliert das Eigentum an einem merklichen Erdteil nur, wenn er es nicht in einem Jahr ausübt (`folge412`, `rechtzeitig_behalten`, `verspaetet_verliert`, `frist_laeuft`, `nicht_merklich_nicht_anwendbar`).**

**Annahmen:** (1) „Unmerklich“, „merklich“ und die Abgrenzung der Beete sind Tatsachen oder Wertungen der Eingabe (`unmerklich` ist `Wertung`, ohne Voreinstellung; alles andere Tatsachen). (2) Die Anspruchsberechtigung in § 409 ist an die Schadenshöhe und den Beetwert in Cent gebunden; die Bewertung ist nicht modelliert. (3) § 412 rechnet die Jahresfrist wie § 902 Abs 2 ABGB (`Datum.plusJahre`); die Rechtsfolge tritt mit Ablauf des letzten Tages ein (siehe `ABGB.Fund`). Die Frist verlangt eine Handlung (die Ausübung), darum rückt ein Ende an einem Samstag, Sonntag oder Feiertag nach § 903 Satz 3 ABGB und Art 5 EuFrÜb auf den nächsten Werktag, am Karfreitag ist das offen (`Grundlagen.MaterielleFrist`); auch Hemmung und Unterbrechung sind nur als Behauptung geführt. Eine Entscheidung dazu fand sich nicht, beides ist eine Folgerung aus der Regel für alle materiellen Fristen (Suche 22. 12. 2026, Justiz, Volltext ‚§ 412 ABGB‘). (4) Die Ausnahme zu § 405 für den redlichen Besitzer gilt im Modell nur für natürliche Früchte des Grundes (RS0010223 nennt „die Frucht“); für Tiernutzungen ist sie nicht gelesen. (5) Das öffentliche Wassergut wird hier nur als Tatsache `oeffentlich` geführt; § 4 WRG steht in `WRG.Wassergut4`. Entsteht im öffentlichen Wassergut eine Insel neu, ist sie nach § 4 Abs 5 WRG dem Bund vorbehalten (`WRG.Wassergut4.insel`); `insel407` rechnet nur die §§ 407, 408 ABGB.

## Nicht modelliert

* § 404 (Begriff des Zuwachses: Zuwachs durch Natur, Kunst oder beides; nur zitiert, keine Rechenregel), der Eigentumserwerb am Zuwachs durch den redlichen Besitzer im Einzelnen (§§ 330 ff), die Sonderrechtsfähigkeit der Früchte (RS0009832), Verfall (RS0099595), Zubauten im Wohnungseigentum (RS0030886), § 4 WRG und das öffentliche Wassergut (siehe `WRG.Wassergut4`), die Naturgrenzen im Grenzkataster (RS0132874) und die Regeln über die Uferbefestigung (§ 413).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 404 bis 412 ABGB (natürlicher Zuwachs: Früchte, Tiernutzungen, Inseln, verlassenes Beet, Anspülung, Jahresfrist), OGH RS0010223, RS0011038, RS0011042, RS0011043, RS0011047, RS0123534 | `zuwachs405_gdw`, `redlicher_besitzer_erwirbt_fruechte`, `austrocknung_bleibt`, `entschaedigung_und_rest_ergeben_wert`, `lesarten410_weichen_ab_gdw`, `lesarten411_weichen_ab_gdw`, `rechtzeitig_behalten`, `verspaetet_verliert`

namespace AustrianLawLean.ABGB.ZuwachsNatuerlich

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist inFristMitHemmung bis_zum_ende_mit_hemmung ohne_hemmung)
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## §§ 405, 406: Früchte, Tiernutzungen, Lohn -/

/-- Woraus die Nutzung entsteht (§ 405). -/
inductive Fruchtquelle where
  /-- Ein Grund, der sie ohne Bearbeitung hervorbringt (Kräuter, Schwämme). -/
  | unbearbeiteterGrund
  /-- Ein Tier. -/
  | tier
  /-- Ein Grund, der sie erst durch Bearbeitung hervorbringt (Kulturfrüchte). -/
  | bearbeiteterGrund
  deriving DecidableEq, Repr

/-- Wem der Zuwachs nach § 405 zuwächst. -/
inductive Erwerber405 where
  /-- Der Eigentümer des Grundes. -/
  | grundeigentuemer
  /-- Der Eigentümer des Tieres. -/
  | tiereigentuemer
  /-- Der redliche Besitzer des Grundes (RS0010223). -/
  | redlicherBesitzer
  deriving DecidableEq, Repr

/-- § 405 mit RS0010223: Wem wachsen die Nutzungen zu? `none`: Der Fall ist von § 405 nicht geregelt (bearbeiteter Grund). `redlicherBesitzer`: Ein redlicher Besitzer des Grundes ist im Besitz und die Früchte wurden abgetrennt; er erwirbt
    sie nach der Rechtsprechung (nur bei Früchten des Grundes). -/
def zuwachs405 (q : Fruchtquelle) (redlicherBesitzer : Bool) : Option Erwerber405 :=
  match q with
  | .unbearbeiteterGrund => if redlicherBesitzer then some .redlicherBesitzer else some .grundeigentuemer
  | .tier => some .tiereigentuemer
  | .bearbeiteterGrund => none

/-- **Befund (§ 405):** Die Früchte des unbearbeiteten Grundes wachsen dem Grundeigentümer zu, die Nutzungen des Tieres dem Tiereigentümer, jeweils solange kein redlicher Besitzer erwirbt. -/
theorem zuwachs405_gdw :
    zuwachs405 .unbearbeiteterGrund false = some .grundeigentuemer ∧ zuwachs405 .tier false = some .tiereigentuemer ∧
    zuwachs405 .tier true = some .tiereigentuemer := by
  decide

/-- **Befund (§ 405 „ohne bearbeitet zu werden“):** Früchte eines bearbeiteten Grundes regelt § 405 nicht, mit oder ohne redlichen Besitzer. -/
theorem bearbeitet_nicht_geregelt (b : Bool) : zuwachs405 .bearbeiteterGrund b = none := by
  cases b <;> rfl

/-- **Befund (RS0010223):** Ein redlicher Besitzer des unbearbeiteten Grundes erwirbt die abgetrennten Früchte, nicht der Grundeigentümer. -/
theorem redlicher_besitzer_erwirbt_fruechte :
    zuwachs405 .unbearbeiteterGrund true = some .redlicherBesitzer ∧ zuwachs405 .unbearbeiteterGrund true ≠ some .grundeigentuemer := by
  decide

/-- § 406: Der Lohn, den der Eigentümer eines befruchteten Tieres dem Eigentümer des befruchtenden Tieres schuldet: nur der bedungene (`bedungen`: der vereinbarte Betrag in Cent, falls ein Lohn bedungen wurde). -/
def lohn406 (bedungen : Option Nat) : Nat :=
  bedungen.getD 0

/-- **Befund (§ 406 „keinen Lohn schuldig“):** Ist kein Lohn bedungen, ist keiner geschuldet. -/
theorem ohne_bedingung_kein_lohn : lohn406 none = 0 := rfl

/-- **Befund (§ 406 „wenn er nicht bedungen worden ist“):** Ist ein Lohn bedungen, ist genau er geschuldet. -/
theorem bedungener_lohn_geschuldet (n : Nat) : lohn406 (some n) = n := rfl

/-! ## §§ 407, 408: Inseln -/

/-- Die Ufer eines Gewässers. -/
inductive Ufer where
  /-- Das linke Ufer. -/
  | links
  /-- Das rechte Ufer. -/
  | rechts
  deriving DecidableEq, Repr

/-- Wie die Insel entstanden ist (§§ 407, 408). -/
inductive Entstehung where
  /-- Neu entstanden (§ 407). -/
  | neubildung
  /-- Durch Austrocknung des Gewässers (§ 408). -/
  | austrocknung
  /-- Durch Teilung des Gewässers in mehrere Arme (§ 408). -/
  | teilungInArme
  /-- Grundstücke wurden überschwemmt (§ 408). -/
  | ueberschwemmung
  deriving DecidableEq, Repr

/-- Wo die Insel entstanden ist (§ 407). -/
inductive Lage where
  /-- In der Mitte des Gewässers. -/
  | mitte
  /-- Auf der einen Hälfte, näher an dem Ufer. -/
  | naeher (ufer : Ufer)
  deriving DecidableEq, Repr

/-- Wem die Insel nach §§ 407, 408 zuzuordnen ist. -/
inductive Zuordnung407 where
  /-- Die Eigentümer der Ufergrundstücke beider Ufer, je zur Hälfte (§ 407 Satz 1). -/
  | beideUfer
  /-- Der Eigentümer des näheren Uferlandes allein (§ 407 Satz 2). -/
  | einUfer (ufer : Ufer)
  /-- Dem Staat vorbehalten (§ 407 Satz 3). -/
  | staatVorbehalten
  /-- Die Rechte des vorigen Eigentümers bleiben unverletzt (§ 408). -/
  | bisherigerEigentuemer
  deriving DecidableEq, Repr

/-- §§ 407, 408: Die Zuordnung der Insel. Ist sie auf einem schiffbaren Fluss entstanden (`schiffbarerFluss`), bleibt sie dem Staat vorbehalten; entsteht sie durch Austrocknung, Teilung oder Überschwemmung, bleiben die alten Rechte
    (§ 408); sonst Mitte oder näheres Ufer (§ 407). -/
def insel407 (e : Entstehung) (l : Lage) (schiffbarerFluss : Bool) : Zuordnung407 :=
  match e with
  | .neubildung =>
    if schiffbarerFluss then .staatVorbehalten
    else (match l with
          | .mitte => .beideUfer
          | .naeher u => .einUfer u)
  | _ => .bisherigerEigentuemer

/-- **Befund (§ 407 Satz 1):** Eine neue Insel in der Mitte eines nicht schiffbaren Gewässers gehört den Eigentümern beider Ufer. -/
theorem neubildung_mitte : insel407 .neubildung .mitte false = .beideUfer := rfl

/-- **Befund (§ 407 Satz 2):** Eine neue Insel auf der einen Hälfte gehört dem Eigentümer des näheren Ufers allein. -/
theorem neubildung_halbe (u : Ufer) : insel407 .neubildung (.naeher u) false = .einUfer u := rfl

/-- **Befund (§ 407 Satz 3):** Auf schiffbaren Flüssen bleibt eine neue Insel dem Staat vorbehalten, wo immer sie liegt. -/
theorem schiffbar_staat_vorbehalten (l : Lage) : insel407 .neubildung l true = .staatVorbehalten := by
  cases l <;> rfl

/-- § 408: Bleiben die Rechte des vorigen Eigentums unverletzt? Bei Austrocknung, Teilung in Arme und Überschwemmung ja, bei Neubildung nein. -/
def bleibtEigentum408 : Entstehung → Bool
  | .neubildung => false
  | .austrocknung => true
  | .teilungInArme => true
  | .ueberschwemmung => true

/-- **Befund (§ 408):** Entsteht die Insel nur durch Austrocknung, Teilung in Arme oder Überschwemmung, bleiben die Rechte des vorigen Eigentums, in jeder Lage und auch auf schiffbaren Flüssen. -/
theorem austrocknung_bleibt (e : Entstehung) (l : Lage) (s : Bool) :
    (bleibtEigentum408 e = true ↔ e ≠ .neubildung) ∧ (e ≠ .neubildung → insel407 e l s = .bisherigerEigentuemer) := by
  cases e <;> simp [bleibtEigentum408, insel407]

/-- § 407: Die Hälfte einer Insel von `flaeche` (etwa in Quadratmetern), abgerundet. Bei ungerader Fläche bleibt ein Rest ungeteilt (siehe Wortlautfragen). -/
def haelfte407 (flaeche : Nat) : Nat := flaeche / 2

/-- Der bei ungerader Fläche ungeteilte Rest. -/
def ungeteilterRest407 (flaeche : Nat) : Nat := flaeche % 2

/-- **Befund (§ 407 „in zwey gleichen Theilen“):** Zwei Hälften und der Rest ergeben die ganze Fläche; der Rest ist höchstens eins. -/
theorem zwei_haelften_und_rest (f : Nat) : 2 * haelfte407 f + ungeteilterRest407 f = f ∧ ungeteilterRest407 f ≤ 1 := by
  simp only [haelfte407, ungeteilterRest407]
  omega

/-- § 407 „nach Maß der Länge ihrer Grundstücke“: Der Anteil eines Grundstücks mit `laenge` an der Hälfte seines Ufers, wenn die Grundstücke dieses Ufers zusammen `summe` lang sind (abgerundet, ohne Länge null). -/
def anteilGrundstueck407 (flaeche laenge summe : Nat) : Nat :=
  haelfte407 flaeche * laenge / summe

/-- **Befund (§ 407 „nach Maß der Länge“):** Kein Grundstück bekommt mehr als die Hälfte seines Ufers. -/
theorem anteil_hoechstens_haelfte (f l s : Nat) (h : l ≤ s) : anteilGrundstueck407 f l s ≤ haelfte407 f := by
  unfold anteilGrundstueck407
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm s]
  exact Nat.mul_le_mul_left _ h

/-- **Befund (§ 407, Grenze):** Ein Grundstück, das das ganze Ufer einnimmt, bekommt die ganze Hälfte; ein Grundstück der Länge null nichts. -/
theorem ganze_uferlaenge_ganze_haelfte (f s : Nat) (h : 0 < s) :
    anteilGrundstueck407 f s s = haelfte407 f ∧ anteilGrundstueck407 f 0 s = 0 := by
  unfold anteilGrundstueck407
  exact ⟨Nat.mul_div_cancel _ h, by simp⟩

/-! ## §§ 409, 410: Verlassenes Beet -/

/-- § 409: Die Entschädigung der Grundbesitzer, die durch den neuen Lauf Schaden leiden (`schaden`), aus dem Beet oder seinem Wert (`beetWert`): der Schaden, höchstens der Wert des Beetes (Annahme, siehe Wortlautfragen). -/
def entschaedigung409 (schaden beetWert : Nat) : Nat := min schaden beetWert

/-- § 410 „Außer dem Falle einer solchen Entschädigung“: Der Wert des Beetes, der nach der Entschädigung bleibt und den angrenzenden Uferbesitzern gehört. -/
def rest410 (schaden beetWert : Nat) : Nat := beetWert - entschaedigung409 schaden beetWert

/-- **Befund (§§ 409, 410):** Entschädigung und Rest ergeben den Wert des Beetes; nichts geht verloren und nichts kommt hinzu. -/
theorem entschaedigung_und_rest_ergeben_wert (s w : Nat) : entschaedigung409 s w + rest410 s w = w := by
  simp only [entschaedigung409, rest410]
  omega

/-- **Befund (§ 410, Grenze):** Ohne Schaden gehört das ganze Beet den Uferbesitzern. -/
theorem ohne_schaden_ganzer_wert_an_ufer (w : Nat) : rest410 0 w = w := by
  simp [rest410, entschaedigung409]

/-- **Befund (§ 409 „vor Allem“, Grenze):** Ist der Schaden mindestens so groß wie der Wert des Beetes, bekommen die Uferbesitzer nichts; liegt er um eins darunter, einen Cent. -/
theorem schaden_ueber_wert_kein_rest (s w : Nat) (h : w ≤ s) : rest410 s w = 0 := by
  simp only [rest410, entschaedigung409]
  omega

/-- Die Lesarten zu § 410 (siehe Spannungen im Dateikopf). -/
inductive Lesart410 where
  /-- Wortlaut. -/
  | wortlaut
  /-- OGH RS0011042 und RS0011043. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 410 mit RS0011042 und RS0011043: Gehört das verlassene Beet den angrenzenden Uferbesitzern (außerhalb der Entschädigung nach § 409)? Wortlaut: ja. Rechtsprechung: nein ohne Änderung des Laufs durch Naturgewalt; bei öffentlichem
    Gewässer `offen` (widerlegbare Vermutung des § 4 WRG, hier nicht gerechnet, siehe `WRG.Wassergut4.stellung`), sonst ja. -/
def beetUferbesitzer410 (l : Lesart410) (naturgewalt oeffentlich : Bool) : Wertung :=
  match l with
  | .wortlaut => ja
  | .rechtsprechung => if !naturgewalt then nein else if oeffentlich then offen else ja

/-- **Befund (Spannung Einschränkung):** Die Lesarten gehen genau dann auseinander, wenn keine Naturgewalt vorliegt oder das Gewässer öffentlich ist. -/
theorem lesarten410_weichen_ab_gdw (n o : Bool) :
    beetUferbesitzer410 .wortlaut n o ≠ beetUferbesitzer410 .rechtsprechung n o ↔ (n = false ∨ o = true) := by
  cases n <;> cases o <;> decide

/-! ## § 411: Anspülung -/

/-- Art des Gewässers (RS0011047). -/
inductive Gewaesserart where
  /-- Ein fließendes Gewässer. -/
  | fliessend
  /-- Ein Teich oder See. -/
  | teichOderSee
  deriving DecidableEq, Repr

/-- Die Lesarten zu § 411 (siehe Spannungen im Dateikopf). -/
inductive Lesart411 where
  /-- Wortlaut. -/
  | wortlaut
  /-- OGH RS0011047 und RS0123534. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 411 mit RS0011047 und RS0123534: Erwirbt der Eigentümer des Ufers das Erdreich, das ein Gewässer unmerklich anspült (`unmerklich`, Wertung)? Wortlaut: wenn unmerklich. Rechtsprechung: nicht bei Teichen und Seen und
    nicht bei öffentlichem Wassergut (`oeffentlich`). -/
def uferEigentuemerErwirbt411 (l : Lesart411) (unmerklich : Wertung) (art : Gewaesserart) (oeffentlich : Bool) : Wertung :=
  match l with
  | .wortlaut => unmerklich
  | .rechtsprechung => if art = .teichOderSee || oeffentlich then nein else unmerklich

/-- **Befund (Spannung Einschränkung):** Bei unmerklicher Anspülung gehen die Lesarten genau dann auseinander, wenn ein Teich oder See oder öffentliches Wassergut vorliegt (und die Unmerklichkeit nicht verneint ist). -/
theorem lesarten411_weichen_ab_gdw (u : Wertung) (a : Gewaesserart) (o : Bool) :
    uferEigentuemerErwirbt411 .wortlaut u a o ≠ uferEigentuemerErwirbt411 .rechtsprechung u a o ↔
      ((a = .teichOderSee ∨ o = true) ∧ u ≠ nein) := by
  cases u <;> cases a <;> cases o <;> decide

/-! ## § 412: Abgerissenes Land -/

/-- Folge für den vorigen Besitzer eines durch die Gewalt des Flusses an ein fremdes Ufer gelegten Erdteils. -/
inductive Folge412 where
  /-- § 412 greift nicht (der Erdteil ist nicht merklich oder nicht durch die Gewalt des Flusses angelegt). -/
  | nichtAnwendbar
  /-- Die Jahresfrist läuft noch und das Recht ist noch nicht ausgeübt. -/
  | fristLaeuft
  /-- Der vorige Besitzer hat sein Recht rechtzeitig ausgeübt und behält das Eigentum. -/
  | behaeltEigentum
  /-- Ob die Frist noch läuft oder gewahrt ist, ist nicht geklärt (Ende am Karfreitag, behauptete Hemmung oder Unterbrechung). -/
  | offen
  /-- Die Frist ist ohne Ausübung abgelaufen: Der vorige Besitzer verliert das Eigentum. -/
  | verliertEigentum
  deriving DecidableEq, Repr

/-- Rechnerisches Ende der Jahresfrist des § 412, gerechnet ab dem Tag der Anlandung (`beginn`) wie § 902 Abs 2 ABGB (derselbe Tag des nächsten Jahres). -/
def fristEnde412 (beginn : Datum) : Datum := beginn.plusJahre 1

/-- § 412: Die Folge am Tag `heute`. `merklich`: Ein merklicher Erdteil wurde durch die Gewalt des Flusses an ein fremdes Ufer gelegt; `ausuebung`: der Tag, an dem der vorige Besitzer sein Eigentumsrecht ausgeübt hat (`none`: noch nicht). Fällt das Ende auf einen Samstag, Sonntag oder Feiertag, genügt der nächste Werktag, am Karfreitag ist das `offen` (Folgerung, Annahme 3). `hemmungBehauptet`: Ist eine Hemmung oder Unterbrechung behauptet, ist nach dem Ende `offen`, was sonst verloren wäre. -/
def folge412 (k : Fristkalender) (merklich : Bool) (beginn : Datum) (ausuebung : Option Datum) (heute : Datum) (hemmungBehauptet : Bool) :
    Folge412 :=
  if !merklich then .nichtAnwendbar
  else
    let gewahrt := match ausuebung with
      | some a => inFristMitHemmung k (fristEnde412 beginn) a hemmungBehauptet
      | none => .nein
    match gewahrt, inFristMitHemmung k (fristEnde412 beginn) heute hemmungBehauptet with
    | .ja, _ => .behaeltEigentum
    | .offen, _ => .offen
    | .nein, .ja => .fristLaeuft
    | .nein, .offen => .offen
    | .nein, .nein => .verliertEigentum

/-- **Befund (§ 412 „nur in dem Falle, wenn er es in einer Jahresfrist nicht ausübt“, Grenze beidseitig):** Wer sein Recht spätestens am letzten Tag der Frist ausübt, behält das Eigentum. -/
theorem rechtzeitig_behalten (k : Fristkalender) (b a t : Datum) (h : Bool) (ha : Datum.le a (fristEnde412 b) = true) :
    folge412 k true b (some a) t h = .behaeltEigentum := by
  simp [folge412, bis_zum_ende_mit_hemmung k _ _ h ha]

/-- **Befund (§ 412, Grenze beidseitig):** Wer sein Recht erst nach der Frist ausübt, verliert das Eigentum, sobald sie abgelaufen ist; ohne Ausübung ebenso. Die Frist ist abgelaufen, wenn auch der nächste Werktag nach einem freien Endtag vorbei ist (`inFrist` ist `nein`). -/
theorem verspaetet_verliert (k : Fristkalender) (b a t : Datum) (ha : inFrist k (fristEnde412 b) a = .nein)
    (ht : inFrist k (fristEnde412 b) t = .nein) :
    folge412 k true b (some a) t false = .verliertEigentum ∧ folge412 k true b none t false = .verliertEigentum := by
  simp [folge412, ohne_hemmung, ha, ht]

/-- **Befund (§ 412):** Bis zum letzten Tag der Frist läuft sie noch, wenn nicht ausgeübt wurde. -/
theorem frist_laeuft (k : Fristkalender) (b t : Datum) (h : Bool) (ht : Datum.le t (fristEnde412 b) = true) :
    folge412 k true b none t h = .fristLaeuft := by
  simp [folge412, bis_zum_ende_mit_hemmung k _ _ h ht]

/-- **Befund (§ 412 „merklicher Erdtheil“):** Ist der Erdteil nicht merklich (oder nicht durch die Gewalt des Flusses angelegt), ist § 412 nicht anwendbar, auch wenn die Jahresfrist abgelaufen ist (dann gilt § 411). -/
theorem nicht_merklich_nicht_anwendbar (k : Fristkalender) (b : Datum) (a : Option Datum) (t : Datum) (h : Bool) :
    folge412 k false b a t h = .nichtAnwendbar := rfl

/-- **Beispiele (§ 412):** Angelandet am 10. 3. 2026: Fristende ist Mittwoch, der 10. 3. 2027. Ausübung am Endtag: behält; am Tag danach: verloren, mit behaupteter Hemmung offen; ohne Ausübung am Endtag: Frist läuft, am Tag danach: verloren. -/
theorem beispiele_412 :
    folge412 (argKalender .offen) true ⟨2026, 3, 10⟩ (some ⟨2027, 3, 10⟩) ⟨2027, 5, 1⟩ false = .behaeltEigentum ∧
    folge412 (argKalender .offen) true ⟨2026, 3, 10⟩ (some ⟨2027, 3, 11⟩) ⟨2027, 3, 11⟩ false = .verliertEigentum ∧
    folge412 (argKalender .offen) true ⟨2026, 3, 10⟩ (some ⟨2027, 3, 11⟩) ⟨2027, 3, 11⟩ true = .offen ∧
    folge412 (argKalender .offen) true ⟨2026, 3, 10⟩ none ⟨2027, 3, 10⟩ false = .fristLaeuft ∧
    folge412 (argKalender .offen) true ⟨2026, 3, 10⟩ none ⟨2027, 3, 11⟩ false = .verliertEigentum := by
  decide +kernel

/-- **Beispiele (§ 412, freier Endtag):** Angelandet am 9. 5. 2026, Ende am Sonntag, 9. 5. 2027: am Montag läuft die Frist noch, eine Ausübung am Montag wahrt sie, am Dienstag ist das Recht verloren. Angelandet am 26. 3. 2026, Ende am Karfreitag, 26. 3. 2027: am Dienstag nach Ostern offen (mit und ohne Ausübung), am Mittwoch verloren. -/
theorem freie_tage_412 :
    folge412 (argKalender .offen) true ⟨2026, 5, 9⟩ none ⟨2027, 5, 10⟩ false = .fristLaeuft ∧
    folge412 (argKalender .offen) true ⟨2026, 5, 9⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 6, 1⟩ false = .behaeltEigentum ∧
    folge412 (argKalender .offen) true ⟨2026, 5, 9⟩ none ⟨2027, 5, 11⟩ false = .verliertEigentum ∧
    folge412 (argKalender .offen) true ⟨2026, 3, 26⟩ none ⟨2027, 3, 30⟩ false = .offen ∧
    folge412 (argKalender .offen) true ⟨2026, 3, 26⟩ (some ⟨2027, 3, 30⟩) ⟨2027, 6, 1⟩ false = .offen ∧
    folge412 (argKalender .offen) true ⟨2026, 3, 26⟩ none ⟨2027, 3, 31⟩ false = .verliertEigentum := by
  decide +kernel

/-- **Beispiele (§§ 405 bis 411):** Ein Beet im Wert von 100 000 Cent, Schaden 30 000 Cent: Entschädigung 30 000, Rest 70 000; Schaden 150 000: Entschädigung 100 000, Rest 0. Eine Insel von 1001 Quadratmetern: je Hälfte 500, ein Rest. -/
theorem beispiele_409_410 :
    entschaedigung409 30000 100000 = 30000 ∧ rest410 30000 100000 = 70000 ∧
    entschaedigung409 150000 100000 = 100000 ∧ rest410 150000 100000 = 0 ∧
    haelfte407 1001 = 500 ∧ ungeteilterRest407 1001 = 1 ∧ anteilGrundstueck407 1000 300 600 = 250 ∧
    beetUferbesitzer410 .rechtsprechung true false = ja ∧ beetUferbesitzer410 .rechtsprechung false false = nein ∧
    beetUferbesitzer410 .rechtsprechung true true = offen := by
  decide

end AustrianLawLean.ABGB.ZuwachsNatuerlich

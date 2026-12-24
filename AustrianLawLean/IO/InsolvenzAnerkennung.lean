import AustrianLawLean.IO.InsolvenzInternational
import AustrianLawLean.IO.RechtsstreitVerjaehrung

/-!
# Anerkennung ausländischer Insolvenzverfahren (§§ 240 bis 242 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 240 (`NOR40194039`), § 241 (`NOR40041885`), § 242 (`NOR40194057`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: örtliche Zuständigkeit (§ 63) in `IO.Insolvenzgericht`, Unterbrechung von Prozessen (§§ 7, 231) in `IO.RechtsstreitVerjaehrung` und `IO.InsolvenzAnwendbaresRecht`, Verfahren aus der EU (§§ 218, 220a) in `IO.InsolvenzInternational`, Banken und Versicherungen (§ 250) in `IO.InsolvenzBanken`.

Diese Paragraphen gelten für Verfahren, die die europäische Insolvenzverordnung (EuInsVO) nicht erfasst, etwa aus der Schweiz.

* **§ 240 Abs 1 und 2:** Ein ausländisches Verfahren wird anerkannt, wenn der Mittelpunkt der Interessen des Schuldners dort liegt und das Verfahren „in den Grundzügen einem österreichischen vergleichbar ist“. Nicht anerkannt wird es, soweit in Österreich ein Verfahren eröffnet ist oder das Ergebnis den „Grundwertungen der österreichischen Rechtsordnung offensichtlich widerspricht“.
* **§ 240 Abs 3:** Ein Verfahren in Österreich bleibt trotzdem möglich.
* **§ 240 Abs 4:** Entscheidungen zur Durchführung des Verfahrens müssen in Österreich erst „für vollstreckbar erklärt“ werden.
* **§ 241:** Der ausländische Verwalter darf in Österreich, was er zu Hause darf, aber keine „Zwangsmittel“ anwenden und nicht über Streitigkeiten entscheiden. Er weist sich mit einer Urkunde aus.
* **§ 242:** Hat der Schuldner hier eine Niederlassung, muss der ausländische Verwalter die öffentliche Bekanntmachung beantragen. Bei einer Niederlassung oder einem Grundstück muss er die Eintragung „im Grundbuch bzw. Firmenbuch“ beantragen. Für Nachteile durch ein Versäumnis ist er „verantwortlich“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 240 1/1, §§ 241, 242 je 0; VwGH zur KO: § 240 4, sonst je 0; VfGH je 0. Dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 21/22d, 5 Ob 186/24z, 1 Ob 78/24p, 7 Ob 135/24i, 8 ObS 17/07v, OLG Wien 13 R 29/25t, 6 R 162/25z.

* **OGH 8 Ob 21/22d** (2022) und **5 Ob 186/24z** (2025): Der Schweizer Konkurs ist vergleichbar und wird anerkannt. Ein österreichischer Prozess des Schuldners ist deshalb unterbrochen (§ 7), auch im Rechtsmittelverfahren. Endet der Konkurs, geht der Prozess erst nach einem Antrag und einem Beschluss weiter (5 Ob 186/24z). Ebenso **OLG Wien 13 R 29/25t** (2025).
* **VwGH 2013/15/0062** (2014, zur KO): Die Anerkennung braucht kein eigenes Verfahren; jede Behörde und jedes Gericht prüft sie als Vorfrage.
* **OGH 1 Ob 78/24p** und **7 Ob 135/24i** (2024, Curaçao): Ob ein Verfahren von dort anerkannt wird, ist offen geblieben. Ein Antrag auf Eröffnung genügt nicht (1 Ob 78/24p). In 7 Ob 135/24i ließ der OGH erst erheben, ob und wann eröffnet wurde.
* **OGH 8 ObS 17/07v, RS0122686** (zur KO, 2007): Liegen die Voraussetzungen des § 240 Abs 1 vor, ist für das Insolvenz-Ausfallgeld (heute Insolvenz-Entgelt) kein völkerrechtlicher Vertrag nötig. Das betraf eine Fassung des IESG, die einen solchen Vertrag noch verlangte.
* **OLG Wien 6 R 162/25z** (2025, russisches Verfahren, nebenbei gesagt): Ein ausländisches Verfahren hindert das österreichische nicht.

**Materialien** (Auslegungshilfe): ErläutRV 33 BlgNR XXII. GP: Die Anerkennung ‚erfolgt – wie beispielsweise auch die Anerkennung eines Feststellungs- oder Gestaltungsurteils – ipso iure‘. Dass der andere Staat österreichische Verfahren anerkennt, ist nicht nötig. Eine ausländische Schuldbefreiung wird nur anerkannt, wenn sie mit den österreichischen Wegen vergleichbar ist, etwa bei der Mitsprache der Gläubiger. Gläubiger können die Anerkennung beenden, indem sie in Österreich ein Verfahren eröffnen lassen.

## Befunde

* **Ein österreichisches Verfahren schlägt das ausländische** (`io_anerkennung_inlaendisches_verfahren`): Vermögen in Österreich genügt dafür.
* **Der Schweizer Konkurs stoppt den Prozess in Wien** (`io_anerkennung_prozess`), auch wenn er nicht in Österreich bekannt gemacht wurde.
* **Muss statt kann** (`io_anerkennung_bekanntmachung`): Nach § 242 ist der Antrag Pflicht. Der Verwalter aus einem EU-Staat kann ihn nach § 220a stellen.

## Auslegung

* **Gleichbehandlung:** Werden österreichische Gläubiger schlechter behandelt als einheimische, ist das Verfahren im Modell nicht vergleichbar. Das Gesetz nennt sie als wichtigsten Punkt („insbesondere“).
* **„Soweit“** (Abs 2): Das Modell beantwortet die Frage für eine bestimmte Wirkung. Ein österreichisches Verfahren, das nur einen Teil des Vermögens erfasst, verdrängt die Anerkennung nur in diesem Umfang; das ist nicht gerechnet.
* **Grundbuch und Firmenbuch** (§ 242 Abs 2): Das Modell ordnet das Grundbuch dem Grundstück und das Firmenbuch der Niederlassung zu („bzw.“).
* **Exekution** (§ 240 Abs 4): Das Gesetz sagt nur, was die Bewilligung voraussetzt. Fehlt die nötige Vollstreckbarerklärung, ist die Exekution ausgeschlossen. Ist sie da oder gehört die Urkunde nicht zu den genannten, antwortet das Modell `nichtGeregelt`: Dann entscheidet die Exekutionsordnung.
* **Antrag des Verwalters** (§ 242 Abs 3): Widerspricht der Schuldner nicht, prüft das Modell trotzdem, ob das Verfahren anzuerkennen ist, weil Abs 1 das voraussetzt.
* **Haftung nach § 242 Abs 4:** Das Gesetz nennt kein Verschulden. Das Modell antwortet wie bei § 220a: ohne nachgewiesenes Verschulden `offen`.

## Zeitlicher Bereich

* §§ 240 und 241 gelten für Verfahren, die nach dem 30. Juni 2003 eröffnet wurden (Art VI BGBl I 36/2003, `NOR40041896`). Die Funktionen dazu fragen das nicht ab, sie setzen ein solches Verfahren voraus.
* § 242 gilt so, wenn das ausländische Verfahren nach dem 25. Juni 2017 eröffnet wurde (§ 278 Abs 9, `NOR40194075`). Für ältere antworten die Funktionen zu § 242 `none`.

## Nicht modelliert

* Verfahren der Vollstreckbarerklärung (§§ 409 bis 416 EO), Folgen der Anerkennung für Insolvenz-Entgelt, welche Verfahren welcher Staaten vergleichbar sind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 240 bis 242 IO (Anerkennung ausländischer Insolvenzverfahren, ausländischer Verwalter, Bekanntmachung und Eintragung), OGH 8 Ob 21/22d, 5 Ob 186/24z, 1 Ob 78/24p, RS0122686, VwGH 2013/15/0062, OLG Wien 6 R 162/25z | `io_anerkennung_voraussetzungen`, `io_anerkennung_inlaendisches_verfahren`, `io_anerkennung_prozess`, `io_anerkennung_exekution`, `io_anerkennung_befugnisse`, `io_anerkennung_ausweis`, `io_anerkennung_bekanntmachung`, `io_anerkennung_streit`, `io_anerkennung_haftung`

namespace AustrianLawLean.IO.InsolvenzAnerkennung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Insolvenzgericht (Orte)
open AustrianLawLean.IO.RechtsstreitVerjaehrung (Streit)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn)

/-! ## Anerkennung (§ 240) -/

/-- Ein Insolvenzverfahren in einem Staat, für den die EuInsVO nicht gilt. -/
structure Verfahren where
  /-- Ein Gericht oder eine Behörde hat es eröffnet; ein Antrag genügt nicht. -/
  eroeffnet : Bool
  /-- Der Mittelpunkt der hauptsächlichen Interessen des Schuldners liegt dort. -/
  mittelpunktDort : Wertung
  /-- Es ist in den Grundzügen einem österreichischen vergleichbar. -/
  vergleichbar : Wertung
  /-- Österreichische Gläubiger werden dort wie einheimische behandelt. -/
  gleichbehandlung : Wertung
  /-- In Österreich ist ein Insolvenzverfahren eröffnet oder sind einstweilige Vorkehrungen angeordnet. -/
  verfahrenInOesterreich : Bool
  /-- Das Ergebnis würde den Grundwertungen der österreichischen Rechtsordnung offensichtlich widersprechen. -/
  gegenGrundwertungen : Wertung
  deriving DecidableEq, Repr

/-- § 240 Abs 1 und 2 mit 1 Ob 78/24p: Wird das Verfahren mit seinen Wirkungen und Entscheidungen in Österreich anerkannt?
    * @key p240/abs1/satz1
    * @key p240/abs1/z1
    * @key p240/abs1/z2
    * @key p240/abs2/satz1
    * @key p240/abs2/z1
    * @key p240/abs2/z2
    * @nicht-modelliert p240/abs3: Ein österreichisches Verfahren bleibt möglich; ob das Gericht zuständig ist, sagt § 63 (`io_anerkennung_inlaendisches_verfahren`). -/
def Verfahren.anerkannt (v : Verfahren) : Wertung :=
  if !v.eroeffnet || v.verfahrenInOesterreich then .nein
  else v.mittelpunktDort.und (v.vergleichbar.und (v.gleichbehandlung.und v.gegenGrundwertungen.nicht))

/-- Ein Schweizer Konkurs über eine Firma mit Sitz und Leitung in Zürich. -/
def schweiz : Verfahren := ⟨true, .ja, .ja, .ja, false, .nein⟩

/-- Fehlt eine Voraussetzung, wird nicht anerkannt. Ob das Verfahren eines anderen Staates vergleichbar ist, kann offen sein. -/
theorem io_anerkennung_voraussetzungen :
    schweiz.anerkannt = .ja ∧ ({ schweiz with eroeffnet := false }).anerkannt = .nein ∧ ({ schweiz with mittelpunktDort := .nein }).anerkannt = .nein ∧ ({ schweiz with vergleichbar := .nein }).anerkannt = .nein ∧ ({ schweiz with vergleichbar := .offen }).anerkannt = .offen ∧ ({ schweiz with gleichbehandlung := .nein }).anerkannt = .nein ∧ ({ schweiz with gegenGrundwertungen := .ja }).anerkannt = .nein := by
  decide

/-- Hat der Schuldner in Österreich nur ein Grundstück in Bregenz, ist trotz des Schweizer Konkurses ein Verfahren dort möglich. Ist es eröffnet, endet die Anerkennung. -/
theorem io_anerkennung_inlaendisches_verfahren :
    Insolvenzgericht.zustaendig (⟨[], [], [], ["Bregenz"]⟩ : Orte String) = some (.vermoegen, ["Bregenz"]) ∧ schweiz.anerkannt = .ja ∧ ({ schweiz with verfahrenInOesterreich := true }).anerkannt = .nein := by
  decide

/-- § 231 mit § 7 und 8 Ob 21/22d: Ist ein Prozess, der bei der Eröffnung in Österreich läuft, durch das ausländische Verfahren unterbrochen? -/
def Verfahren.unterbricht (v : Verfahren) (s : Streit) : Wertung := if RechtsstreitVerjaehrung.unterbrochen s then v.anerkannt else .nein

/-- Die Klage gegen die Schweizer Firma auf Zahlung steht still. Ein Streit, der die Masse nicht betrifft, läuft weiter, ebenso der Prozess, wenn die Firma die Insolvenz erst beantragt hat. -/
theorem io_anerkennung_prozess :
    schweiz.unterbricht .anmeldeforderung = .ja ∧ schweiz.unterbricht .aktivprozess = .ja ∧ schweiz.unterbricht .schuldnerprozess = .nein ∧ ({ schweiz with eroeffnet := false }).unterbricht .anmeldeforderung = .nein ∧ ({ schweiz with vergleichbar := .offen }).unterbricht .anmeldeforderung = .offen := by
  decide

/-- Eine Urkunde aus dem ausländischen Verfahren, mit der jemand in Österreich Exekution führen will. -/
inductive Urkunde where
  /-- Sie ist nötig, um das Verfahren durchzuführen, etwa der Auftrag an den Schuldner, eine Sache herauszugeben. `vollstreckbar`: Sie ist im anderen Staat vollstreckbar. `erklaert`: Sie ist für Österreich für vollstreckbar erklärt. -/
  | zurDurchfuehrung (vollstreckbar erklaert : Bool)
  /-- Eine andere, etwa ein Auszug aus dem Anmeldungsverzeichnis. -/
  | andere
  deriving DecidableEq, Repr

/-- § 240 Abs 4: Scheitert die Exekution daran, dass die Vollstreckbarerklärung fehlt? `ausgeschlossen`: ja. `nichtGeregelt`: § 240 steht nicht im Weg; ob sie bewilligt wird, sagt die Exekutionsordnung, bei anderen Urkunden nach §§ 406 ff.
    * @key p240/abs4/satz1
    * @key p240/abs4/z1
    * @key p240/abs4/z2
    * @key p240/abs4/z3
    * @key p240/abs4/s1/satz1
    * @key p240/abs4/s1/satz2 -/
def Verfahren.exekution (v : Verfahren) : Urkunde → Ausgang
  | .andere => .nichtGeregelt
  | .zurDurchfuehrung vollstreckbar erklaert =>
    if !vollstreckbar || erklaert then .nichtGeregelt else ausschlussWenn v.anerkannt

/-- Der Auftrag des Schweizer Gerichts, eine Sache herauszugeben, braucht die Vollstreckbarerklärung, auch wenn das Verfahren anerkannt ist. Für einen Auszug aus dem Verzeichnis oder eine Urkunde, die dort nicht vollstreckbar ist, gelten die allgemeinen Regeln. -/
theorem io_anerkennung_exekution :
    schweiz.exekution (.zurDurchfuehrung true true) = .nichtGeregelt ∧ schweiz.exekution (.zurDurchfuehrung true false) = .ausgeschlossen ∧ schweiz.exekution (.zurDurchfuehrung false false) = .nichtGeregelt ∧ schweiz.exekution .andere = .nichtGeregelt ∧ ({ schweiz with mittelpunktDort := .nein }).exekution (.zurDurchfuehrung true false) = .nichtGeregelt ∧ ({ schweiz with vergleichbar := .offen }).exekution (.zurDurchfuehrung true true) = .nichtGeregelt ∧ ({ schweiz with vergleichbar := .offen }).exekution (.zurDurchfuehrung true false) = .offen := by
  decide

/-! ## Der ausländische Verwalter (§ 241) -/

/-- Was der ausländische Verwalter oder sein Vertreter in Österreich tun will. -/
inductive Handlung where
  /-- Etwas, das weder Zwang noch Entscheidung ist, etwa Vermögen verkaufen. `zuHause`: Er darf es in dem Staat, in dem das Verfahren eröffnet wurde. `oesterreichischesRecht`: Er hält sich dabei an das österreichische Recht. -/
  | gewoehnlich (zuHause oesterreichischesRecht : Wertung)
  /-- Zwang anwenden, etwa eine Tür aufbrechen lassen. -/
  | zwang
  /-- Selbst über einen Streit entscheiden. -/
  | streitEntscheiden
  deriving DecidableEq, Repr

/-- § 241 Abs 1 und 2: Darf er das, wenn das Verfahren anerkannt ist?
    * @key p241/abs1
    * @key p241/abs2/satz1
    * @key p241/abs2/satz2 -/
def Handlung.erlaubt : Handlung → Wertung
  | .gewoehnlich zuHause oesterreichischesRecht => zuHause.und oesterreichischesRecht
  | .zwang | .streitEntscheiden => .nein

/-- Er darf das Lager in Wien verkaufen, wenn er es zu Hause dürfte und die österreichischen Regeln einhält. Zwang braucht ein österreichisches Gericht. -/
theorem io_anerkennung_befugnisse : (Handlung.gewoehnlich .ja .ja).erlaubt = .ja ∧ (Handlung.gewoehnlich .nein .ja).erlaubt = .nein ∧ (Handlung.gewoehnlich .ja .nein).erlaubt = .nein ∧ (Handlung.gewoehnlich .offen .ja).erlaubt = .offen ∧ Handlung.zwang.erlaubt = .nein ∧ Handlung.streitEntscheiden.erlaubt = .nein := by
  decide

/-- Womit er sich ausweist. -/
inductive Ausweis where
  /-- Mit einer beglaubigten Abschrift der Entscheidung, mit der er bestellt wurde. -/
  | beglaubigteAbschrift
  /-- Mit einer anderen Bescheinigung des Gerichts oder der Behörde, die ihn bestellt hat. -/
  | bescheinigung
  /-- Mit etwas anderem, etwa einer einfachen Kopie. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 241 Abs 3: Hat er sich ausgewiesen? `uebersetzung`: Er hat eine Übersetzung ins Deutsche vorgelegt.
    * @key p241/abs3 -/
def ausgewiesen (a : Ausweis) (uebersetzungVerlangt uebersetzung : Bool) : Bool := a ≠ .anderes && (!uebersetzungVerlangt || uebersetzung)

/-- Eine einfache Kopie genügt nicht. Eine Übersetzung braucht er nur, wenn sie jemand verlangt. -/
theorem io_anerkennung_ausweis : ausgewiesen .beglaubigteAbschrift false false = true ∧ ausgewiesen .bescheinigung true true = true ∧ ausgewiesen .beglaubigteAbschrift true false = false ∧ ausgewiesen .anderes false true = false := by
  decide

/-! ## Bekanntmachung und Eintragung (§ 242) -/

/-- Wo die Eröffnung in Österreich stehen soll. -/
inductive Ort where
  /-- In der Insolvenzdatei (Abs 1). -/
  | insolvenzdatei
  /-- Im Grundbuch (Abs 2). -/
  | grundbuch
  /-- Im Firmenbuch (Abs 2). -/
  | firmenbuch
  deriving DecidableEq, Repr

/-- § 242 Abs 1 und 2: Kommt eine Eintragung an diesem Ort in Betracht? -/
def Ort.betroffen (niederlassung grundstueck : Bool) : Ort → Bool
  | .insolvenzdatei | .firmenbuch => niederlassung
  | .grundbuch => grundstueck

/-- § 278 Abs 9: Gelten §§ 242 und 251 in der heutigen Fassung? `eroeffnung`: Tag der Eröffnung im Ausland. -/
def heutigeFassung (eroeffnung : Datum) : Bool := Datum.lt ⟨2017, 6, 25⟩ eroeffnung

/-- § 242 Abs 1 und 2 mit § 278 Abs 9: Muss der ausländische Verwalter den Antrag stellen? `eroeffnung`: Tag der Eröffnung im Ausland. `niederlassung`, `grundstueck`: Der Schuldner hat so etwas in Österreich.
    * @key p242/abs1
    * @key p242/abs2/satz1
    * @nicht-modelliert p242/abs2/satz2: Das Grundbuchs- oder Firmenbuchgericht trägt ein.
    * @nicht-modelliert p242/abs5: Das Handelsgericht Wien macht auf Antrag die Fortführung des Unternehmens bekannt. -/
def Verfahren.antragNoetig (v : Verfahren) (eroeffnung : Datum) (niederlassung grundstueck : Bool) (o : Ort) : Option Ausgang :=
  if !heutigeFassung eroeffnung then none
  else some (if o.betroffen niederlassung grundstueck then folgeWenn v.anerkannt else .nichtGeregelt)

/-- Die Zürcher Firma hat ein Büro in Wien: Insolvenzdatei und Firmenbuch. Hat sie nur ein Grundstück, genügt das Grundbuch. -/
theorem io_anerkennung_bekanntmachung :
    let a := schweiz.antragNoetig ⟨2027, 3, 1⟩
    [Ort.insolvenzdatei, .grundbuch, .firmenbuch].map (a true false) = [some .besteht, some .nichtGeregelt, some .besteht] ∧ [Ort.insolvenzdatei, .grundbuch, .firmenbuch].map (a false true) = [some .nichtGeregelt, some .besteht, some .nichtGeregelt] ∧
    ({ schweiz with mittelpunktDort := .nein }).antragNoetig ⟨2027, 3, 1⟩ true true .grundbuch = some .nichtGeregelt ∧ ({ schweiz with vergleichbar := .offen }).antragNoetig ⟨2027, 3, 1⟩ true true .grundbuch = some .offen ∧ schweiz.antragNoetig ⟨2017, 6, 25⟩ true true .grundbuch = none ∧ schweiz.antragNoetig ⟨2017, 6, 26⟩ true true .grundbuch = some .besteht := by
  decide

/-- § 242 Abs 3: Was mit dem Antrag geschieht. -/
inductive Antwort (σ : Type) where
  /-- Der Antrag scheitert: Es fehlt eine öffentliche Urkunde darüber, dass der Mittelpunkt der Interessen im anderen Staat liegt. -/
  | urkundeFehlt
  /-- Es wird bekannt gemacht oder eingetragen. -/
  | wirdEingetragen
  /-- Der Antrag scheitert: Das ausländische Verfahren ist nicht anzuerkennen. -/
  | nichtAnzuerkennen
  /-- Es ist nicht geklärt, ob das ausländische Verfahren anzuerkennen ist. -/
  | anerkennungOffen
  /-- Weil der Schuldner widerspricht, entscheidet das Gericht nach § 63 in einem dieser Sprengel. -/
  | gericht (sprengel : List σ)
  deriving DecidableEq, Repr

/-- § 242 Abs 1 und 3 mit § 278 Abs 9: Was geschieht mit dem Antrag des Verwalters? `eroeffnung`: Tag der Eröffnung im Ausland. `widerspruch`: Der Schuldner behauptet, das Verfahren sei nicht anzuerkennen.
    * @key p242/abs3/satz1
    * @key p242/abs3/satz2 -/
def Verfahren.antragErledigen {σ : Type} (v : Verfahren) (eroeffnung : Datum) (oeffentlicheUrkunde widerspruch : Bool) (o : Orte σ) : Option (Antwort σ) :=
  if !heutigeFassung eroeffnung then none
  else if !oeffentlicheUrkunde then some .urkundeFehlt
  else if widerspruch then some (.gericht (((Insolvenzgericht.zustaendig o).map (·.2)).getD []))
  else some (match v.anerkannt with
    | .ja => .wirdEingetragen
    | .nein => .nichtAnzuerkennen
    | .offen => .anerkennungOffen)

/-- Nötig ist eine öffentliche Urkunde, etwa der Eröffnungsbeschluss. Wehrt sich der Schuldner, entscheidet das Gericht am Ort der Niederlassung. Läuft in Österreich schon ein Verfahren, hat der Antrag keinen Erfolg. -/
theorem io_anerkennung_streit :
    let o : Orte String := ⟨[], [], ["Wien"], ["Graz"]⟩
    schweiz.antragErledigen ⟨2027, 3, 1⟩ true false o = some .wirdEingetragen ∧ schweiz.antragErledigen ⟨2027, 3, 1⟩ true true o = some (.gericht ["Wien"]) ∧ schweiz.antragErledigen ⟨2027, 3, 1⟩ false true o = some .urkundeFehlt ∧ ({ schweiz with verfahrenInOesterreich := true }).antragErledigen ⟨2027, 3, 1⟩ true false o = some .nichtAnzuerkennen ∧ ({ schweiz with vergleichbar := .offen }).antragErledigen ⟨2027, 3, 1⟩ true false o = some .anerkennungOffen ∧ schweiz.antragErledigen ⟨2017, 6, 25⟩ true false o = none ∧ schweiz.antragErledigen ⟨2017, 6, 26⟩ true false o = some .wirdEingetragen := by
  decide

/-- § 242 Abs 4: Haftet der ausländische Verwalter, weil er den Antrag an diesem Ort nicht gestellt hat? `schaden`: Jemand hat dadurch einen Vermögensnachteil. `verschulden`: Ihn trifft daran ein Verschulden.
    * @key p242/abs4 -/
def Verfahren.haftet (v : Verfahren) (eroeffnung : Datum) (niederlassung grundstueck : Bool) (o : Ort) (schaden verschulden : Wertung) : Option Ausgang :=
  if !heutigeFassung eroeffnung then none
  else some (if o.betroffen niederlassung grundstueck then InsolvenzInternational.haftet v.anerkannt schaden verschulden else .nichtGeregelt)

/-- Die Zürcher Firma hat ein Grundstück in Graz, und der Verwalter lässt den Konkurs nicht im Grundbuch eintragen: Wer dadurch Schaden hat, kann ihn ersetzt verlangen. Ohne Verschulden ist es nicht geklärt. Beim Firmenbuch musste er ohne Niederlassung nichts beantragen. -/
theorem io_anerkennung_haftung :
    let h := schweiz.haftet ⟨2027, 3, 1⟩ false true
    h .grundbuch .ja .ja = some .besteht ∧ h .grundbuch .ja .nein = some .offen ∧ h .grundbuch .nein .ja = some .nichtGeregelt ∧ h .firmenbuch .ja .ja = some .nichtGeregelt ∧ ({ schweiz with mittelpunktDort := .nein }).haftet ⟨2027, 3, 1⟩ false true .grundbuch .ja .ja = some .nichtGeregelt ∧ schweiz.haftet ⟨2017, 6, 25⟩ false true .grundbuch .ja .ja = none := by
  decide

end AustrianLawLean.IO.InsolvenzAnerkennung

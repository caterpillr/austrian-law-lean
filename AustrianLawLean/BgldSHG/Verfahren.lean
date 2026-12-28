import AustrianLawLean.BgldSHG.Anspruch
import AustrianLawLean.Grundlagen.Fristende

/-!
# Burgenland: Ruhen, Antrag, Zuständigkeit, Verfahren, Beschwerde und Neubemessung (§§ 21, 38, 39, 42, 43, 48 Bgld. SHG 2024)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung zum 25. Dezember 2026, CC BY 4.0. Burgenländisches Sozialhilfegesetz 2024 (Gesetzesnummer `20001460`).
Dokumentnummern: § 21 (`LBG40026463`), § 38 (`LBG40026480`), § 39 (`LBG40026481`), § 42 (`LBG40026484`), § 43 (`LBG40026485`),
§ 48 (`LBG40026490`).

Zitate (wörtlich, Auszüge):
* **§ 21 Abs 1 Z 1** (`LBG40026463`): „Das Ruhen tritt ab dem zweiten Tag der stationären Aufnahme ein und endet mit dem Tag der
  Entlassung“
* **§ 21 Abs 1 Z 3** (`LBG40026463`): „bei einem länger als eine Woche dauernden Auslandsaufenthalt“
* **§ 21 Abs 2** (`LBG40026463`): „Für den Zeitraum von maximal 90 Tagen sind zweckgebundene Leistungen wie Mietkosten und ein
  notwendiger Beheizungszuschuss weiterzugewähren.“
* **§ 38 Abs 1** (`LBG40026480`): „gilt als ursprünglich richtig eingebracht.“
* **§ 42 Abs 2** (`LBG40026484`): „spätestens jedoch binnen drei Monaten ab Vollständigkeit des Vorliegens der Entscheidungsgrundlagen“
* **§ 43 Abs 2** (`LBG40026485`): „Beschwerden können innerhalb von vier Wochen bei der zuständigen Behörde eingebracht werden.“
* **§ 48 Abs 5** (`LBG40026490`): „tritt die Neubemessung erst mit 1. Juli 2025 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz gilt seit 1. Oktober 2024 (§ 51 Abs 1). Nach § 48 Abs 7 (`BgldSHG.Ansprueche.rueckerstattung`) gilt für Kostenersatz,
Rückerstattung und Einstellung zu Leistungen davor weiter das alte Recht. `hoechstfristGewahrt` antwortet für einen Tag davor mit
`none`; die Ruhensfunktionen rechnen mit Tagen und kennen kein Gesetzesdatum.

## Befunde

* **Strafhaft ruht nur, wo schon kein Anspruch besteht (`strafhaft_ruht_nie_mit_anspruch`):** § 21 Abs 1 Z 2 lässt bei mehr als sechs
  Monaten ruhen, § 6 Abs 6 Z 4 schließt schon ab sechs Monaten aus. Das gilt für die unbedingte Freiheitsstrafe; die mit
  Freiheitsentziehung verbundene vorbeugende Maßnahme nennt nur § 21, dort behält das Ruhen einen eigenen Anwendungsbereich.
* **Die Neubemessung schadet frühestens ab 1. Juli 2025 (`minderung_nie_vor_juli`).**

## Lesarten

* § 21 Abs 1 Z 1: Der erste Tag ist der Aufnahmetag (nicht ruhend), das Ruhen beginnt am zweiten. Ob der Entlassungstag noch ruht,
  sagt ‚endet mit dem Tag der Entlassung‘ nicht (`offen`).
* § 21 Abs 1 Z 3: ‚länger als eine Woche‘ heißt mehr als sieben Tage. Ab welchem Tag dann ruht (ab dem ersten oder ab dem achten),
  sagt der Text nicht; die Funktion gibt nur an, ob der Tatbestand vorliegt.
* § 21 Abs 2: Die 90 Tage zählen vom ersten Tag des Ruhens.
* § 48 Abs 3 und 7: Abs 3 nennt Zuerkennung, Weitergewährung, Erhöhung und Kürzung; Einstellung, Kostenersatz und Rückerstattung zu
  früher gewährten Leistungen führt Abs 7 dem alten Recht zu.
* § 39 Abs 1 Z 2 nennt die stationäre Pflege nicht ausdrücklich; sie fällt hier nur als Förderung im Weg ‚vertraglicher Kostenersätze‘
  an die Landesregierung (`zustaendig`).
* § 42 Abs 2: Die drei Monate laufen ab Vollständigkeit; ein Ende an einem freien Tag rückt (§ 33 AVG, § 37 verweist auf das AVG) oder
  nicht (Höchstfrist der Behörde), das Modell rechnet beides (`offen` dazwischen).
* § 43 Abs 2: Die vier Wochen laufen ab der Zustellung des Bescheides (§ 7 Abs 4 VwGVG, nicht modelliert); ein freies Ende rückt
  nach § 33 AVG. Ob der Postlauf zählt (§ 33 Abs 3 AVG), ist Sache der Eingabe: `eingebracht` ist der maßgebliche Tag.
* § 48 Abs 4: ‚ab Inkrafttreten‘ und die sechs Monate rechnen vom 1. Oktober 2024.

## Rechtsprechung

Abgefragt (28. 12. 2026, RIS): VwGH zur Norm ‚SHG Bgld 2024‘ und VfGH mit den Suchworten ‚Burgenland Sozialhilfegesetz 2024‘: keine
Entscheidung zu §§ 21, 38, 39, 42, 43 oder 48 gefunden.

## Nicht modelliert

* § 21 Abs 1 Z 2 (vorbeugende Maßnahme mit Freiheitsentziehung: ‚verurteilt‘ ist eine Eingabe in Monaten), § 22 bis § 26
  (`BgldSHG.Ersatz`, `BgldSHG.Ansprueche`), § 25 (Verweis auf das Sozialversicherungsrecht).
* § 38 Abs 4 (Formblatt, Ordnungsvorschrift), Abs 5 (Angaben und Nachweise).
* § 40 (Mitwirkung), § 41 (Vorfragen), § 44 bis § 46 (Amtshilfe, Datenschutz, Verbot der Pfändung), § 43 Abs 1 und 3 (Gericht,
  Revision).
* § 48 Abs 1, 2 und 8 (Bescheide, Beirat, Vereinbarungen gelten fort).
-/

-- Modultabelle: §§ 21, 38, 39, 42, 43, 48 Bgld. SHG 2024 (Ruhen, Antrag, Zuständigkeit, Fristen, Beschwerde, Neubemessung) | `strafhaft_ruht_nie_mit_anspruch`, `minderung_nie_vor_juli`

namespace AustrianLawLean.BgldSHG.Verfahren

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.BgldSHG.Ansprueche (gilt)
open AustrianLawLean.BgldSHG.Anspruch (Leistung Person persoenlichBerechtigt musterPerson)

/-! ## § 21: Ruhen der Hilfe zum Lebensunterhalt -/

/-- § 21 Abs 1 Z 1: Ruht der Anspruch am `tag` wegen eines stationären Aufenthalts, für dessen Kosten ein Sozialversicherungsträger, der
    Bund oder ein Sozialhilfeträger aufkommt? Ab dem zweiten Tag, bis zur Entlassung; der Entlassungstag ist `offen`. Trägt keiner von
    ihnen die Kosten, ruht nach dieser Ziffer nichts; sonst ist eine Aufnahme vor dem Jahr 2000 `offen` (`Datum.toTag` zählt erst ab 2000).
    @key 20001460/p21/abs1/satz1
    @key 20001460/p21/abs1/z1 -/
def ruhtStationaer (aufnahme entlassung tag : Datum) (kostenTragen : Bool) : Wertung :=
  if !kostenTragen then .nein
  else if aufnahme.jahr < 2000 then .offen
  else if tag.toTag < aufnahme.toTag + 1 then .nein
  else if tag.toTag < entlassung.toTag then .ja
  else if tag.toTag = entlassung.toTag then .offen
  else .nein

/-- § 21 Abs 1 Z 2: Verbüßung einer Strafe von *mehr als* sechs Monaten wegen Vorsatztaten (`monate` volle Monate und `tage` darüber). Das Ruhen
    gilt nur für die Dauer der Verbüßung in einer Anstalt: nur für diese Zeit aufrufen (die Funktion hat dafür keine Eingabe).
    @key 20001460/p21/abs1/z2 -/
def ruhtStrafhaft (monate tage : Nat) : Bool := decide (6 < monate) || (monate == 6 && decide (0 < tage))

/-- § 21 Abs 1 Z 3: Auslandsaufenthalt von mehr als einer Woche, außer er ist im Interesse der Gesundheit oder zur Erlangung einer
    Erwerbstätigkeit nachweislich notwendig.
    @key 20001460/p21/abs1/z3 -/
def ruhtAusland (tage : Nat) (notwendigNachweislich : Wertung) : Wertung :=
  if decide (7 < tage) then Wertung.nicht notwendigNachweislich else .nein

/-- § 21 Abs 2: Zweckgebundene Leistungen (Miete, Heizung) sind während des Ruhens höchstens 90 Tage weiterzugewähren; für den
    Personenkreis des § 16 gilt die Grenze nicht. `tagDesRuhens` zählt ab 1.
    @key 20001460/p21/abs2
    @nicht-modelliert 20001460/p21/abs3: Schutz des Unterhalts Angehöriger, ohne Rechenregel -/
def zweckgebundenWeiter (tagDesRuhens : Nat) (paragraph16Person : Bool) : Bool :=
  paragraph16Person || decide (tagDesRuhens ≤ 90)

/-! ## §§ 38 und 39: Antrag und Zuständigkeit -/

/-- § 38 Abs 1: Wird der Antrag bei der Gemeinde oder einer unzuständigen Behörde eingebracht, gilt er als ursprünglich richtig
    eingebracht: maßgebend ist der Tag, an dem er dort einlangt.
    @key 20001460/p38/abs1 -/
def antragstag (einlangenDort einlangenRichtig : Datum) (beiGemeindeOderUnzustaendig : Bool) : Datum :=
  if beiGemeindeOderUnzustaendig then einlangenDort else einlangenRichtig

/-- § 38 Abs 3: Wer den Antrag stellen kann. -/
inductive Antragsteller where
  | selbst (entscheidungsfaehig : Bool)
  | vertreterOderBevollmaechtigter
  | haushaltsangehoerige (zweifelAnVertretung : Bool)
  | erwachsenenvertreter (imAufgabenbereich : Bool)
  deriving DecidableEq, Repr

/-- § 38 Abs 3: Antragsrecht. Bei Haushaltsangehörigen (lit b) heißt `false` nur, dass sie ohne Nachweis der Bevollmächtigung nicht
    stellen können; mit nachgewiesener Vollmacht gilt lit a (`vertreterOderBevollmaechtigter`).
    @key 20001460/p38/abs3
    @nicht-modelliert 20001460/p38/abs2: Pflicht zum Tätigwerden von Amts wegen, ohne Rechenregel
    @nicht-modelliert 20001460/p38/abs4: Verwendung des Formblatts bei der Antragstellung, ohne genannte Rechtsfolge
    @nicht-modelliert 20001460/p38/abs5: erforderliche Angaben und Nachweise des Antrags, Aufzählung ohne genannte Rechtsfolge -/
def antragsberechtigt : Antragsteller → Bool
  | .selbst e => e
  | .vertreterOderBevollmaechtigter => true
  | .haushaltsangehoerige z => !z
  | .erwachsenenvertreter a => a

/-- § 39: die sachlich zuständige Behörde. -/
inductive Behoerde where
  | landesregierung
  | bezirksverwaltungsbehoerde
  deriving DecidableEq, Repr

/-- § 39 Abs 1 und 2: Die Landesregierung für die Förderung nach § 17, die Förderung von Pflegeleistungen (teilstationäre Betreuung,
    vertragliche Kostenersätze, Hauskrankenpflege, Wundmanagement, Kurzzeitpflege) und die Frauen- und Sozialhäuser; sonst die
    Bezirksverwaltungsbehörde. `foerderungPflege` sagt, ob es um die Förderung von Pflegeleistungen geht (mobil, teilstationär,
    stationär im Weg vertraglicher Kostenersätze, Kurzzeitpflege).
    @key 20001460/p39/abs1
    @key 20001460/p39/abs2
    @nicht-modelliert 20001460/p39/abs3: örtliche Zuständigkeit nach Wohnsitz, Aufenthalt und Anlass
    @nicht-modelliert 20001460/p39/abs4: Fortdauer der Zuständigkeit -/
def zustaendig (l : Leistung) (foerderungPflege : Bool) : Behoerde :=
  match l with
  | .betreuungsfoerderung | .frauenSozialhaus => .landesregierung
  | .pflegeTeilstationaer | .kurzzeitpflege | .pflegeMobil | .pflegeStationaer => if foerderungPflege then .landesregierung else .bezirksverwaltungsbehoerde
  | _ => .bezirksverwaltungsbehoerde

/-! ## § 42: Beginn, Entscheidungspflicht, Neubemessung, Bescheid -/

/-- § 42 Abs 1: Frühester Tag, ab dem die Leistung zu gewähren ist: erste Antragstellung oder amtswegige Einleitung. Bei §§ 15 und 16
    (Unterbringung, Sucht) begrenzt der Absatz nicht (`none`).
    @key 20001460/p42/abs1 -/
def fruehesterTag (l : Leistung) (antragOderEinleitung : Datum) : Option Datum :=
  match l with
  | .unterbringung | .sucht => none
  | _ => some antragOderEinleitung

/-- § 42 Abs 2: Entscheidung über Leistungen mit Rechtsanspruch spätestens drei Monate ab Vollständigkeit der Unterlagen. `ja` bis zum
    rechnerischen Tag, `nein` nach dem verschobenen, dazwischen `offen`. Geprüft wird nur die Höchstfrist: Entschieden werden muss
    schon ‚ohne unnötigen Aufschub‘, das sagt `ja` nicht; `none` ohne Rechtsanspruch oder vor dem 1. Oktober 2024.
    @key 20001460/p42/abs2 -/
def hoechstfristGewahrt (l : Leistung) (vollstaendig bescheid : Datum) : Option Wertung :=
  if gilt vollstaendig && Anspruch.rechtsanspruch l then
    some (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate vollstaendig 3) bescheid)
  else none

/-- § 42 Abs 3 Satz 1: Erfordert eine bestehende soziale Notlage eine sofortige Leistung (Wertung), ist vor Abschluss des
    Ermittlungsverfahrens zu gewähren: `ja`; sonst `offen` (der Satz verbietet eine frühere Leistung nicht).
    @key 20001460/p42/abs3 -/
def sofortleistungPflicht : Wertung → Wertung
  | .ja => .ja
  | _ => .offen

/-- § 42 Abs 3 Satz 2: Die vorläufigen Leistungen werden auf die zugesprochenen angerechnet.
    @key 20001460/p42/abs3 -/
def vorschussAnrechnungCent (vorschussCent zugesprochenCent : Nat) : Nat := zugesprochenCent - vorschussCent

/-- § 42 Abs 4: Bei Änderung der Voraussetzungen wird von Amts wegen neu bemessen, fällt eine weg, eingestellt. -/
inductive Folge where
  | keine
  | neuBemessen
  | einstellen
  deriving DecidableEq, Repr

/-- § 42 Abs 4.
    @key 20001460/p42/abs4 -/
def neubemessungsFolge (aenderung voraussetzungWeggefallen : Bool) : Folge :=
  if voraussetzungWeggefallen then .einstellen else if aenderung then .neuBemessen else .keine

/-- § 42 Abs 6: die Art der Entscheidung. -/
inductive Entscheidungsart where
  | zuerkennungOderNichtgewaehrung
  | einmaligGedeckt
  | erhoehungKuerzungEinstellung
  | rueckerstattungOderErsatz
  deriving DecidableEq, Repr

/-- § 42 Abs 5 und 6: Ist ein schriftlicher Bescheid zu erlassen? Bei Leistungen mit Rechtsanspruch und bei Rückerstattung und Ersatz
    immer; bei einmaligen gedeckten Leistungen und bei Erhöhung, Kürzung und Einstellung nur, wenn es innerhalb von zwei Monaten
    verlangt wird (`verlangtInZweiMonaten`: die Frist ab Leistungserbringung bzw. Änderung ist eingehalten). Ohne Rechtsanspruch
    ordnet der Text nichts an (`none`, außer Rückerstattung und Ersatz).
    @key 20001460/p42/abs5
    @key 20001460/p42/abs6 -/
def bescheidPflicht (art : Entscheidungsart) (hatRechtsanspruch verlangtInZweiMonaten : Bool) : Option Bool :=
  match art with
  | .rueckerstattungOderErsatz => some true
  | .zuerkennungOderNichtgewaehrung => if hatRechtsanspruch then some true else none
  | .einmaligGedeckt | .erhoehungKuerzungEinstellung => if hatRechtsanspruch then some verlangtInZweiMonaten else none

/-- § 42 Abs 6: Frist zum Verlangen des Bescheides: zwei Monate ab Leistungserbringung oder Änderung.
    @key 20001460/p42/abs6 -/
def bescheidVerlangenRechtzeitig (ab verlangt : Datum) : Wertung :=
  rechtzeitigAvgOderArt5 (Datum.plusMonate ab 2) verlangt

/-! ## § 43: Beschwerde -/

/-- § 43 Abs 2: Die Beschwerde ist binnen vier Wochen ab der Zustellung rechtzeitig. Vor der Zustellung sagt der Text nichts (`offen`). Für Beschwerden zu Kostenersatz, Rückerstattung oder
    Einstellung von vor dem 1. Oktober 2024 gewährten Leistungen gilt nach § 48 Abs 7 altes Recht; das prüft die Funktion nicht.
    @key 20001460/p43/abs2
    @nicht-modelliert 20001460/p43/abs1: Beschwerderecht und Unwirksamkeit eines Verzichts, ohne Rechenregel
    @nicht-modelliert 20001460/p43/abs3: Landesverwaltungsgericht und Revision -/
def beschwerdeRechtzeitig (zustellung eingebracht : Datum) : Wertung :=
  if Datum.lt eingebracht zustellung then .offen
  else Wertung.ofBool (Datum.le eingebracht (fristendeAvg33 (Datum.plusTage zustellung 28)))

/-- § 43 Abs 2 Satz 2: Beschwerden gegen Bescheide über die **Zuerkennung** von Leistungen haben keine aufschiebende Wirkung; das Gericht
    kann den Ausschluss aufheben. Für andere Bescheide (Einstellung, Kürzung, Rückerstattung) sagt die Stelle nichts (`none`). Altfälle nach § 48 Abs 7 sind nicht erfasst.
    @key 20001460/p43/abs2 -/
def aufschiebendeWirkung (zuerkennungsbescheid gerichtHebtAuf : Bool) : Option Bool :=
  if zuerkennungsbescheid then some gerichtHebtAuf else none

/-! ## § 48: Übergang vom Bgld. SHG 2000 -/

/-- § 48 Abs 3 und 7: die Art des beim Inkrafttreten offenen Verfahrens. -/
inductive Verfahrensart where
  | zuerkennungWeitergewaehrungErhoehungKuerzung
  | kostenersatzRueckerstattungEinstellung
  deriving DecidableEq, Repr

/-- § 48 Abs 3 und 7: Gilt auf ein beim Inkrafttreten nicht rechtskräftig abgeschlossenes Verfahren neues Recht? Zuerkennung,
    Weitergewährung, Erhöhung und Kürzung im 3. Hauptstück: ja (Abs 3). Kostenersatz, Rückerstattung und Einstellung zu vor dem
    Inkrafttreten gewährten Leistungen: nein (Abs 7). Sonst `none`.
    @key 20001460/p48/abs3
    @key 20001460/p48/abs7 -/
def neuesRechtAufOffenesVerfahren (art : Verfahrensart) (rechtskraeftigAbgeschlossen drittesHauptstueck leistungVorInkrafttreten : Bool) :
    Option Bool :=
  if rechtskraeftigAbgeschlossen then none else
  match art with
  | .zuerkennungWeitergewaehrungErhoehungKuerzung => if drittesHauptstueck then some true else none
  | .kostenersatzRueckerstattungEinstellung => if leistungVorInkrafttreten then some false else none

/-- § 48 Abs 4: Die Neubemessungsbescheide sind binnen sechs Monaten (ab 1. Oktober 2024) zu erlassen; das rechnerische Ende ist der
    1. April 2025.
    @key 20001460/p48/abs4 -/
def neubemessungsFristEnde : Datum := Datum.plusMonate ⟨2024, 10, 1⟩ 6

/-- § 48 Abs 4 bis 6: Das Ergebnis der Neubemessung im Vergleich zur bisherigen Leistung. -/
inductive Vergleich where
  | niedriger
  | gleich
  | hoeher
  deriving DecidableEq, Repr

/-- § 48 Abs 5 und 6: Ab wann wirkt die Neubemessung? Minderung oder Einstellung erst ab 1. Juli 2025, eine höhere Leistung rückwirkend
    ab dem Inkrafttreten; für gleiche Höhe ordnet der Text keinen Tag an (`none`).
    @key 20001460/p48/abs5
    @key 20001460/p48/abs6 -/
def neubemessungWirksamAb : Vergleich → Option Datum
  | .niedriger => some ⟨2025, 7, 1⟩
  | .hoeher => some ⟨2024, 10, 1⟩
  | .gleich => none

/-! ## Beispiele -/

example : ruhtStationaer ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 1⟩ true = .nein ∧
    ruhtStationaer ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 2⟩ true = .ja ∧
    ruhtStationaer ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ true = .ja ∧
    ruhtStationaer ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ true = .offen ∧
    ruhtStationaer ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 11⟩ true = .nein ∧
    ruhtStationaer ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 5⟩ false = .nein := by decide +kernel

example : ruhtStrafhaft 6 0 = false ∧ ruhtStrafhaft 6 1 = true ∧ ruhtStrafhaft 7 0 = true ∧ ruhtAusland 7 .nein = .nein ∧ ruhtAusland 8 .nein = .ja ∧
    ruhtAusland 8 .ja = .nein ∧ ruhtAusland 8 .offen = .offen ∧ zweckgebundenWeiter 90 false = true ∧
    zweckgebundenWeiter 91 false = false ∧ zweckgebundenWeiter 200 true = true := by
  decide

example : antragstag ⟨2026, 3, 1⟩ ⟨2026, 3, 9⟩ true = ⟨2026, 3, 1⟩ ∧ antragstag ⟨2026, 3, 1⟩ ⟨2026, 3, 9⟩ false = ⟨2026, 3, 9⟩ ∧
    antragsberechtigt (.selbst true) = true ∧ antragsberechtigt (.selbst false) = false ∧
    antragsberechtigt (.haushaltsangehoerige false) = true ∧ antragsberechtigt (.haushaltsangehoerige true) = false ∧
    antragsberechtigt (.erwachsenenvertreter false) = false ∧ antragsberechtigt .vertreterOderBevollmaechtigter = true := by decide

example : zustaendig .betreuungsfoerderung false = .landesregierung ∧ zustaendig .frauenSozialhaus false = .landesregierung ∧
    zustaendig .kurzzeitpflege true = .landesregierung ∧ zustaendig .kurzzeitpflege false = .bezirksverwaltungsbehoerde ∧
    zustaendig .pflegeMobil true = .landesregierung ∧ zustaendig .pflegeMobil false = .bezirksverwaltungsbehoerde ∧
    zustaendig .unterbringung true = .bezirksverwaltungsbehoerde ∧
    fruehesterTag .lebensunterhalt ⟨2026, 3, 1⟩ = some ⟨2026, 3, 1⟩ ∧ fruehesterTag .unterbringung ⟨2026, 3, 1⟩ = none := by decide

-- Vollständig am 2. Februar 2026: drei Monate bis Samstag, 2. Mai 2026 (verschoben: Montag, 4. Mai).
example : hoechstfristGewahrt .bestattung ⟨2026, 2, 2⟩ ⟨2026, 5, 2⟩ = some .ja ∧
    hoechstfristGewahrt .bestattung ⟨2026, 2, 2⟩ ⟨2026, 5, 4⟩ = some .offen ∧
    hoechstfristGewahrt .bestattung ⟨2026, 2, 2⟩ ⟨2026, 5, 5⟩ = some .nein ∧
    hoechstfristGewahrt .lebensunterhalt ⟨2026, 2, 2⟩ ⟨2026, 3, 1⟩ = none ∧
    hoechstfristGewahrt .bestattung ⟨2024, 9, 30⟩ ⟨2024, 10, 1⟩ = none := by decide +kernel

example : sofortleistungPflicht .ja = .ja ∧ sofortleistungPflicht .offen = .offen ∧ sofortleistungPflicht .nein = .offen ∧
    vorschussAnrechnungCent 30000 100000 = 70000 ∧ neubemessungsFolge true false = .neuBemessen ∧
    neubemessungsFolge false true = .einstellen ∧ neubemessungsFolge false false = .keine := by decide

example : bescheidPflicht .zuerkennungOderNichtgewaehrung true false = some true ∧
    bescheidPflicht .zuerkennungOderNichtgewaehrung false true = none ∧
    bescheidPflicht .einmaligGedeckt true false = some false ∧ bescheidPflicht .einmaligGedeckt false true = none ∧ bescheidPflicht .erhoehungKuerzungEinstellung true true = some true ∧
    bescheidPflicht .rueckerstattungOderErsatz false false = some true := by decide

-- Leistung am 2. März 2026: zwei Monate bis Samstag, 2. Mai, verschoben auf Montag, 4. Mai.
example : bescheidVerlangenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = .ja ∧
    bescheidVerlangenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ = .nein := by decide +kernel

-- Zustellung am 6. März 2026: vier Wochen bis Freitag, 3. April (Karfreitag), verschoben auf Dienstag, 7. April.
example : beschwerdeRechtzeitig ⟨2026, 3, 6⟩ ⟨2026, 4, 7⟩ = .ja ∧ beschwerdeRechtzeitig ⟨2026, 3, 6⟩ ⟨2026, 4, 8⟩ = .nein ∧
    beschwerdeRechtzeitig ⟨2026, 3, 6⟩ ⟨2026, 3, 5⟩ = .offen := by
  decide +kernel

example : aufschiebendeWirkung true false = some false ∧ aufschiebendeWirkung true true = some true ∧
    aufschiebendeWirkung false false = none ∧
    neuesRechtAufOffenesVerfahren .zuerkennungWeitergewaehrungErhoehungKuerzung false true true = some true ∧
    neuesRechtAufOffenesVerfahren .zuerkennungWeitergewaehrungErhoehungKuerzung true true true = none ∧
    neuesRechtAufOffenesVerfahren .zuerkennungWeitergewaehrungErhoehungKuerzung false false true = none ∧
    neuesRechtAufOffenesVerfahren .kostenersatzRueckerstattungEinstellung false true true = some false ∧
    neuesRechtAufOffenesVerfahren .kostenersatzRueckerstattungEinstellung false true false = none := by decide

example : neubemessungsFristEnde = ⟨2025, 4, 1⟩ ∧ neubemessungWirksamAb .niedriger = some ⟨2025, 7, 1⟩ ∧
    neubemessungWirksamAb .hoeher = some ⟨2024, 10, 1⟩ ∧ neubemessungWirksamAb .gleich = none := by decide

/-! ## Sätze -/

/-- **§ 21 Abs 1 Z 2 gegen § 6 Abs 6 Z 4:** Wo die Strafhaft das Ruhen auslöst, besteht schon kein Anspruch. -/
theorem strafhaft_ruht_nie_mit_anspruch (p : Person) (tag : Datum) (tage : Nat) (h : ruhtStrafhaft p.strafhaftMonate tage = true)
    (hg : gilt tag = true) : persoenlichBerechtigt p tag = some .nein := by
  unfold ruhtStrafhaft at h
  exact Anspruch.sechs_monate_ohne_anspruch p tag (by simp at h; omega) hg

/-- **§ 48 Abs 5:** Genau die Minderung wirkt erst ab dem 1. Juli 2025 oder später. -/
theorem minderung_nie_vor_juli (v : Vergleich) : v = .niedriger ↔ (neubemessungWirksamAb v).any (Datum.le ⟨2025, 7, 1⟩) = true := by
  cases v <;> decide

/-- **§ 21 Abs 1 Z 1:** Am Aufnahmetag und davor ruht nie etwas. -/
theorem vor_dem_zweiten_tag_kein_ruhen (a e t : Datum) (k : Bool) (h : t.toTag ≤ a.toTag)
    (h2000 : 2000 ≤ a.jahr) : ruhtStationaer a e t k = .nein := by
  unfold ruhtStationaer
  split
  · rfl
  · rw [ite_eq_right (show ¬ a.jahr < 2000 by omega)]
    simp [show t.toTag < a.toTag + 1 by omega]

example : persoenlichBerechtigt { musterPerson with strafhaftMonate := 7 } ⟨2026, 1, 1⟩ = some .nein :=
  strafhaft_ruht_nie_mit_anspruch _ _ 0 (by decide) (by decide)
example : Vergleich.niedriger = .niedriger ↔ (neubemessungWirksamAb .niedriger).any (Datum.le ⟨2025, 7, 1⟩) = true :=
  minderung_nie_vor_juli .niedriger
example : ruhtStationaer ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 1⟩ true = .nein :=
  vor_dem_zweiten_tag_kein_ruhen _ _ _ _ (Nat.le_refl _) (by decide)
example : ruhtStationaer ⟨1999, 12, 1⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 5⟩ true = .offen ∧
    ruhtStationaer ⟨1999, 12, 1⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 5⟩ false = .nein := by decide

end AustrianLawLean.BgldSHG.Verfahren

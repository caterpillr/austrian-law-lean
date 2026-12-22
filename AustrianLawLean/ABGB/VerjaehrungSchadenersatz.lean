import AustrianLawLean.ABGB.Verjaehrung
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Verjährung des Schadenersatzanspruchs: Kenntnis, Erkundigung, dreißig Jahre, Minderjährige (§§ 1489, 1494 Abs 2 und 3, 1503 Abs 14 ABGB)

Fassung: RIS, geltende Fassung am 6. Dezember 2026, CC BY 4.0. ABGB § 1489 (`NOR12019236`), § 1494
(`NOR40217803`, geltend seit 1. Jänner 2020 durch BGBl I Nr 105/2019), § 1503 (`NOR40279769`). Eine
Abfrage von § 1489 und § 1494 mit `--datum 2029-01-01` liefert dieselben Dokumentnummern; eine
angekündigte Änderung gibt es im RIS nicht. Fristrechnung und Anerkenntnis stehen in `ABGB.Verjaehrung`;
dieses Modul baut darauf auf (gleiche Datumsrechnung nach § 902 Abs 2).

Zitate:
* **§ 1489 ABGB:** „Jede Entschädigungsklage ist in drei Jahren von der Zeit an verjährt, zu welcher der
  Schade und die Person des Beschädigers dem Beschädigten bekannt wurde, der Schade mag durch
  Übertretung einer Vertragspflicht oder ohne Beziehung auf einen Vertrag verursacht worden sein. Ist
  dem Beschädigten der Schade oder die Person des Beschädigers nicht bekannt geworden oder ist der Schade
  aus einer oder mehreren gerichtlich strafbaren Handlungen, die nur vorsätzlich begangen werden können
  und mit mehr als einjähriger Freiheitsstrafe bedroht sind, entstanden, so erlischt das Klagerecht nur
  nach dreißig Jahren.“
* **§ 1494 Abs 2 ABGB:** „Gegen eine minderjährige Person beginnt die Ersitzungs- und Verjährungszeit so
  lange nicht zu laufen, als sie keinen gesetzlichen Vertreter hat oder ihr gesetzlicher Vertreter an der
  Wahrnehmung ihrer Rechte gehindert ist. Unabhängig davon beginnt die Frist nach § 1489 Satz 2 zweiter
  Fall vor Vollendung des achtzehnten Lebensjahres des Geschädigten nicht zu laufen.“
* **§ 1494 Abs 3 ABGB:** „Die einmal angefangene Ersitzungs- oder Verjährungszeit läuft zwar fort; sie
  kann aber nie früher als zwei Jahre nach Wegfall der Hindernisse enden.“
* **§ 1503 Abs 14 ABGB (Übergangsrecht):** „§ 1494 Abs. 2 in der Fassung dieses Bundesgesetzes tritt mit
  01.01.2020 in Kraft und ist auf alle Schadenersatzansprüche anzuwenden, die zu diesem Zeitpunkt noch nicht
  verjährt sind.“

## Rechtsprechung

Abgefragt: `ris.py judikatur "ABGB §1489"` und `"ABGB §1494"` beim OGH (Justiz); die Entscheidungstexte
wurden im RIS selbst gelesen.
* **RS0034951** (Norm § 1489 II B, D): »Die Verjährungsfrist des § 1489 ABGB beginnt mit dem Zeitpunkte zu
  laufen, in dem dem Geschädigten sowohl der Schaden und die Person des Schädigers als auch die
  Schadensursache bekannt geworden ist.« Das präzisiert die „Kenntnis“ des Wortlauts (der Sachverhalt, der
  den Anspruch begründet, gehört dazu: RS0034524 unten, Kausalzusammenhang RS0034366); es ist die enge Lesart
  (nur Schaden und Schädiger), die dahinter zurückbleibt. Keine Spannung; die fiktive Kenntnis bei Erkundigung
  steht unter `## Spannungen`.
* **RS0034524**: »Die Kenntnis des Sachverhaltes, der den Grund des Entschädigungsanspruches darstellt,
  beginnt erst, wenn dem Beschädigten der Sachverhalt soweit bekannt wurde, dass er eine Klage mit
  Aussicht auf Erfolg anstellen hätte können.«
* **RS0034327** (Erkundigungsobliegenheit): »Wenn der Geschädigte die für die erfolgversprechende
  Anspruchsverfolgung notwendigen Voraussetzungen ohne nennenswerte Mühe in Erfahrung bringen kann, gilt
  die Kenntnisnahme schon als in dem Zeitpunkt erlangt, in welchem sie ihm bei angemessener Erkundigung
  zuteil geworden wäre. Dabei ist auf die Umstände des konkreten Falles abzustellen. Die
  Erkundigungspflicht des Geschädigten darf nicht überspannt werden.« Entscheidungstext **OGH 1 Ob 535/90,
  4. April 1990**: „Nur wenn der Geschädigte diese für die erfolgversprechende Anspruchsverfolgung notwendige Voraussetzungen ohne nennenswerte Mühe in Erfahrung bringen könnte, gilt die Kenntnisnahme schon als in dem Zeitpunkt erlangt, in welchem sie den Berechtigten bei angemessener Erkundigung zuteil geworden wäre“. Ob die Erkundigung »ohne nennenswerte Mühe« möglich war, ist Wertung: im Modell
  der Parameter `Wissen.beiErkundigung`. **RS0113916**: »Bei der Frage des Ausmaßes der Erkundungspflicht des
  Geschädigten über den die Verjährungsfrist auslösenden Sachverhalt kommt es immer auf die Umstände des
  Einzelfalles an«.
* **RS0083144** (Verstärkter Senat **OGH 1 Ob 621/95, 19. Dezember 1995**): »Die kurze Verjährung von
  Ersatzansprüchen (§ 1489 erster Satz ABGB) beginnt nicht vor dem tatsächlichen Eintritt des Schadens zu
  laufen.« Im Modell: Kenntnis nie vor `schadenseintritt`.
* **RS0034502**: »Der Beginn des Ablaufs der dreißigjährigen Verjährungsfrist ist unabhängig davon, wann der
  Schaden selbst eingetreten ist sowie ob und wann der Geschädigte davon Kenntnis erlangt hat.« Dazu
  **RS0133416** (Entscheidungstext **OGH 4 Ob 178/20k, 26. November 2020**, Verstärkung der ständigen Rechtsprechung): »Auf den Zeitpunkt des Schadenseintritts kommt es nicht an. Mit Ablauf dieser langen, objektiven Verjährungsfrist ist der späteste Zeitpunkt für die Geltendmachung des Ersatzanspruchs verstrichen.« Aus dem Entscheidungstext (Randzahl 16) (`ECLI:AT:OGH0002:2022:E130533`): »Daraus, dass diese Bestimmung die
  Schadensverursachung als Anknüpfungspunkt wählt, folgt gleichzeitig, dass die 30-jährige
  Verjährungsfrist mit der schadensverursachenden Handlung zu laufen beginnt.« Das stützt sich nach dem
  Gericht schon auf den Wortlaut; deshalb keine Spannung.
* **RS0034432**: »Verjährung von Ansprüchen aus einer oder mehreren gerichtlichen strafbaren Handlungen,
  die nur vorsätzlich begangen werden können und mit mehr als einjähriger Freiheitsstrafe bedroht sind,
  erst in dreißig Jahren, ohne daß hiezu eine strafgerichtliche Verurteilung erforderlich wäre.«
* **RS0034456**: »Für den Beginn der Verjährungsfrist ist der Beklagte beweispflichtig.« **RS0034647**: »Wer sich auf eine Hemmung der Verjährung beruft, muss auch nachweisen, dass zufolge eines konkreten
  Sachverhaltes eine solche Hemmung eingetreten ist.« (Beweislast, im Modell nicht abgebildet.)
* **RS0126098** (Norm § 1494): »Im Fall der Ablaufhemmung kann ein Recht unabhängig von bereits
  verstrichenen Fristen nicht vor Ablauf eines bestimmten Zeitraums nach Wegfall des Hindernisses
  verjähren.« **RS0122386** beschreibt § 1494 noch nach der Fassung vor 1. Juli 2018 („Satz 1“ und „Satz 2“);
  die Unterscheidung zwischen Beginnhemmung und Ablaufhemmung gilt auch in Abs 2 und 3 der heutigen Fassung.

## Spannungen

### Die fiktive Kenntnis bei zumutbarer Erkundigung steht nicht im Wortlaut des § 1489
**Art:** Ergänzung

**Wortlaut:** § 1489 Satz 1 ABGB „[…] von der Zeit an verjährt, zu welcher der Schade und die Person des Beschädigers dem Beschädigten bekannt wurde […]“ (`NOR12019236`)

**Rechtsprechung:** OGH RS0034327: „Wenn der Geschädigte die für die erfolgversprechende Anspruchsverfolgung notwendigen Voraussetzungen ohne nennenswerte Mühe in Erfahrung bringen kann, gilt die Kenntnisnahme schon als in dem Zeitpunkt erlangt, in welchem sie ihm bei angemessener Erkundigung zuteil geworden wäre.“ Dagegen RS0034686 (zur Person des Ersatzpflichtigen): „Die bloße Möglichkeit der Kenntnis genügt nicht“; die Rechtsprechung sieht keinen Widerspruch, weil die Fiktion nur bei Erkundigung „ohne nennenswerte Mühe“ eingreift.

**Modell:** Das Modell folgt RS0034327 (`kenntnis`, `Wissen.beiErkundigung`, `Wissen.zeitpunkt`). Die Kenntnis der Ursache (RS0034951) ist nur Präzisierung der Kenntnis des Sachverhalts, keine Spannung; `wortlaut_strenger_als_rechtsprechung` zeigt, was die enge Lesart (nur Schaden und Schädiger, `kenntnisWortlaut`) ergäbe: Frist bis 15. September 2026 statt 6. Dezember 2026.

## Befunde

* **Dreißig Jahre sind eine Höchstgrenze (`ende_hoechstens_dreissig_jahre`):** Ohne Hemmung endet die
  Klagefrist nie später als 30 Jahre nach der schädigenden Handlung, auch wenn die Kenntnis erst spät
  eintritt (`hoechstfrist_beispiel`: Kenntnis 2045, Handlung 2005, Ende 2035).
* **Spätere Kenntnis endet die Frist nie früher (`spaetere_kenntnis_nie_frueher`):** Bei gleicher Handlung und gleichem Hindernis, ohne
  Vorsatzstraftat und mit Kenntnis ab 2000.
* **Keine kurze Frist bei Vorsatzstraftat (`vorsatzstraftat_ohne_kurze_frist`):** Bei Schaden aus einer nur
  vorsätzlich begehbaren Straftat mit mehr als einjähriger Strafdrohung gibt es nur die 30 Jahre.
* **Neu seit 2020, auch für Altfälle (`satz2_beginn_nicht_vor_18`, `satz2_altfall`):** Für diese Taten beginnt
  die 30-Jahres-Frist nicht vor dem 18. Geburtstag des Geschädigten (§ 1494 Abs 2 Satz 2); das gilt nach
  § 1503 Abs 14 auch für Ansprüche, die am 1. Jänner 2020 noch nicht verjährt waren.
* **Unbekanntes Alter bei Vorsatzstraftat (`unbekannt_grenzen_beidseitig`):** Bei Vorsatzstraftat mit
  anwendbarem § 1494 Abs 2 Satz 2 und unbekanntem Alter (`AlterBeiHandlung.unbekannt`) liegt das Ende der
  langen Frist zwischen 30 Jahren ab der Handlung und 30 Jahren ab 18 Jahren nach der Handlung (jeweils mit
  Ablaufhemmung): davor `.ja`, dazwischen `.offen`, danach `.nein`.
* **Freier Endtag und behauptete Hemmung (`klageRechtzeitig_beispiele`, `klageRechtzeitig_nie_strenger`):** Endet die Frist an einem
  Samstag, Sonntag oder Feiertag, genügt die Klage am nächsten Werktag. Ist eine Hemmung oder Unterbrechung behauptet
  (§§ 1494 bis 1497 ABGB, Vergleichsgespräche), ist die Klage nach dem Ende `offen`, nicht verspätet.
* **Kenntnis nie vor dem Schaden (`kenntnis_nicht_vor_schadenseintritt`) und Erkundigung nie später
  (`erkundigung_nie_spaeter`):** Die Frist beginnt nicht vor dem Eintritt des Schadens (RS0083144); die
  Erkundigungsobliegenheit zieht den Zeitpunkt nur vor, nie nach hinten.

**Annahmen:** (1) Die Daten liegen ab dem Jahr 2000 (Tageszählung `Grundlagen.Datum`). (2) Ob die
Erkundigung „ohne nennenswerte Mühe“ möglich war, gibt der Aufrufer vor (`beiErkundigung`). (3) Nach
Anerkenntnis und Klage siehe `ABGB.Verjaehrung` und `ABGB.VerjaehrungHemmung`. `rechtzeitig` rechnet nur bis zum rechnerischen Ende;
`klageRechtzeitig` verschiebt es an einem freien Tag (§ 903 Satz 3 ABGB, auch für Verjährungsfristen: RS0017550; Art 5 EuFrÜb,
`Grundlagen.Fristende`) und lässt eine abgelaufene Frist `offen`, wenn eine Hemmung oder Unterbrechung behauptet ist. (4) Die
Ablaufhemmung nach Abs 3 und die Beginnhemmung nach Abs 2 Satz 1 und Abs 1 gibt der Aufrufer als
`hindernis` vor, wie in `ABGB.Verjaehrung` (`Hindernis.keines`, `Hindernis.dauertAn`, `Hindernis.weggefallen`).

## Nicht modelliert

* Beweislast (RS0034456, RS0034647), Ausmaß der Erkundigung im Einzelnen, Teilschäden und Folgeschäden
  (neuer Lauf für Spätschäden, nur Feststellungsinteresse), Dauerschäden, Verjährung bei Mehrheit von
  Schädigern, Rückgriff (§ 896), Kenntnis des Rechtsnachfolgers oder Vertreters, Amtshaftung (`AHG.Haftung`).
* Ob eine Tat eine gerichtlich strafbare Handlung dieser Art ist (Parameter `vorsatzstraftat`; eine
  Verurteilung ist nach RS0034432 nicht nötig).
* Anerkenntnis der 30-Jahres-Frist (RS0032394 nennt nur die dreijährige).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1489, 1494 Abs 2 und 3, 1503 Abs 14 ABGB, OGH RS0034951, RS0034327, RS0083144, RS0034502, RS0133416 | `wortlaut_strenger_als_rechtsprechung`, `ende_hoechstens_dreissig_jahre`, `satz2_altfall`, `vorsatzstraftat_ohne_kurze_frist`, `unbekannt_grenzen_beidseitig`, `spaetere_kenntnis_nie_frueher`, `klageRechtzeitig_nie_strenger`

namespace AustrianLawLean.ABGB.VerjaehrungSchadenersatz

open AustrianLawLean.AVG.Fristen

/-! ## Kenntnis -/

/-- Der spätere von zwei Tagen. -/
def spaeter (a b : Datum) : Datum := if a.toTag ≤ b.toTag then b else a

/-- Wissen des Geschädigten um einen der drei Umstände (Schaden, Schädiger, Ursache): `tatsaechlich` ist der
    Tag der wirklichen Kenntnis (§ 1489 Satz 1), `beiErkundigung` der Tag, an dem er sie bei angemessener
    Erkundigung ohne nennenswerte Mühe erlangt hätte (RS0034327). Die Wertung „ohne nennenswerte Mühe“ trifft
    der Aufrufer, indem er das Feld füllt oder leer lässt. -/
structure Wissen where
  /-- Tag der tatsächlichen Kenntnis, `none`: nie bekannt geworden. -/
  tatsaechlich : Option Datum := none
  /-- Tag, an dem die Kenntnis bei angemessener Erkundigung zuteil geworden wäre. -/
  beiErkundigung : Option Datum := none
  deriving DecidableEq, Repr

/-- Maßgeblicher Tag der Kenntnis: der frühere von tatsächlicher und fiktiver Kenntnis (RS0034327). -/
def Wissen.zeitpunkt (w : Wissen) : Option Datum :=
  match w.tatsaechlich, w.beiErkundigung with
  | some a, some b => some (if b.toTag < a.toTag then b else a)
  | some a, none => some a
  | none, some b => some b
  | none, none => none

/-- Alter des Geschädigten im Zeitpunkt der Handlung (für § 1494 Abs 2 Satz 2 ABGB). -/
inductive AlterBeiHandlung where
  /-- Der Geschädigte war bei der Handlung bereits volljährig (oder ist keine natürliche Person). -/
  | volljaehrig
  /-- Der Geburtstag des Geschädigten ist bekannt. -/
  | geborenAm (d : Datum)
  /-- Das Alter bei der Handlung ist nicht bekannt (bei Vorsatzstraftat mit anwendbarem § 1494 Abs 2 Satz 2
      liegt der Beginn der 30-Jahres-Frist zwischen der Handlung und höchstens 18 Jahren danach). -/
  | unbekannt
  deriving DecidableEq, Repr

/-- Sachverhalt einer Schadenersatzforderung für die Verjährung. -/
structure Fall where
  /-- Tag der schadensverursachenden Handlung (Beginn der 30 Jahre, RS0034502). -/
  handlung : Datum
  /-- Tag des tatsächlichen Eintritts des Schadens (RS0083144). -/
  schadenseintritt : Datum
  /-- Wissen um den Schaden. -/
  schaden : Wissen := {}
  /-- Wissen um die Person des Schädigers (§ 1489 Satz 1). -/
  schaediger : Wissen := {}
  /-- Wissen um die Schadensursache (RS0034951). -/
  ursache : Wissen := {}
  /-- § 1489 Satz 2 zweiter Fall: Schaden aus einer nur vorsätzlich begehbaren Straftat mit mehr als
      einjähriger Freiheitsstrafe. -/
  vorsatzstraftat : Bool := false
  /-- Alter des Geschädigten im Zeitpunkt der Handlung (für § 1494 Abs 2 Satz 2, Pflichtfeld). -/
  geburt : AlterBeiHandlung
  /-- Hindernis nach § 1494 Abs 3 (Ablaufhemmung: keines, dauert noch an, oder weggefallen am Datum `d`; Pflichtfeld). -/
  hindernis : Verjaehrung.Hindernis
  deriving DecidableEq, Repr

/-- Beginn der kurzen Frist nach der engen Lesart des § 1489 Satz 1: der spätere Tag der Kenntnis von Schaden
    und Schädiger, nie vor dem Eintritt des Schadens. Ohne Ursache und ohne Erkundigung; nur für den
    Vergleich mit der Rechtsprechung. -/
def kenntnisWortlaut (f : Fall) : Option Datum :=
  match f.schaden.tatsaechlich, f.schaediger.tatsaechlich with
  | some a, some b => some (spaeter (spaeter a b) f.schadenseintritt)
  | _, _ => none

/-- Beginn der kurzen Frist nach der Rechtsprechung: Schaden, Schädiger und Ursache bekannt (RS0034951), je mit
    Erkundigung (RS0034327), nie vor dem Eintritt des Schadens (RS0083144); `none`: noch nicht bekannt. -/
def kenntnis (f : Fall) : Option Datum :=
  match f.schaden.zeitpunkt, f.schaediger.zeitpunkt, f.ursache.zeitpunkt with
  | some a, some b, some c => some (spaeter (spaeter (spaeter a b) c) f.schadenseintritt)
  | _, _, _ => none

/-! ## Die Fristen -/

/-- Ablaufhemmung nach § 1494 Abs 3 ABGB auf ein Grundfristende `g`: bei `keines` unverändert, bei
    `weggefallen w` nie früher als zwei Jahre nach `w`, bei `dauertAn` unbestimmt (`none`). -/
def mitAblaufhemmung (h : Verjaehrung.Hindernis) (g : Tag) : Option Tag :=
  match h with
  | .keines => some g
  | .weggefallen w => some (max g (Verjaehrung.endeNach 2 w))
  | .dauertAn => none

/-- Grundfristende der kurzen Frist (§ 1489 Satz 1: drei Jahre ab Kenntnis, vor Ablaufhemmung). `none`:
    Die kurze Frist läuft nicht (Schaden, Schädiger oder Ursache nicht bekannt oder Satz 2 zweiter Fall). -/
def kurzGrundEnde (f : Fall) : Option Tag :=
  if f.vorsatzstraftat then none
  else (kenntnis f).map (Verjaehrung.endeNach 3)

/-- Übergangsrecht § 1503 Abs 14: § 1494 Abs 2 Satz 2 gilt für Schadenersatzansprüche, die am 1. Jänner
    2020 noch nicht verjährt waren, gerechnet nach der alten Frist (30 Jahre ab der Handlung). -/
def satz2Anwendbar (f : Fall) : Bool :=
  decide (tagNr 2020 1 1 ≤ Verjaehrung.endeNach 30 f.handlung)

/-- Beginn der 30 Jahre: die Handlung (RS0034502); bei Vorsatzstraftat eines Minderjährigen nicht vor dem 18.
    Geburtstag (§ 1494 Abs 2 Satz 2, mit Übergangsrecht § 1503 Abs 14). Ist das Alter bei der Handlung
    unbekannt (`AlterBeiHandlung.unbekannt`) und greift Satz 2, steht der genaue Beginn nicht fest (`none`;
    er liegt zwischen `f.handlung` und `plusJahre f.handlung 18`). -/
def langBeginn (f : Fall) : Option Datum :=
  match f.vorsatzstraftat, f.geburt with
  | true, .geborenAm g => some (if satz2Anwendbar f then spaeter f.handlung (plusJahre g 18) else f.handlung)
  | true, .unbekannt => if satz2Anwendbar f then none else some f.handlung
  | _, _ => some f.handlung

/-- Untere und obere Grenze des Grundfristendes (vor Ablaufhemmung nach § 1494 Abs 3). Steht der Beginn der
    langen Frist fest, stimmen beide Grenzen überein; bei Vorsatzstraftat mit `AlterBeiHandlung.unbekannt`
    und anwendbarem § 1494 Abs 2 Satz 2 liegt das Ende der langen Grundfrist zwischen 30 Jahren nach der
    Handlung und 30 Jahren nach `plusJahre f.handlung 18`. -/
def grundEnde (f : Fall) : Tag × Tag :=
  let (langU, langO) :=
    match langBeginn f with
    | some b =>
        let e := Verjaehrung.endeNach 30 b
        (e, e)
    | none =>
        (Verjaehrung.endeNach 30 f.handlung,
         Verjaehrung.endeNach 30 (plusJahre f.handlung 18))
  match kurzGrundEnde f with
  | some k => (min k langU, min k langO)
  | none => (langU, langO)

/-- Ende der kurzen Frist (§ 1489 Satz 1: drei Jahre ab Kenntnis, Fristende nach § 902 Abs 2, mit
    Ablaufhemmung nach § 1494 Abs 3). `none`: Die kurze Frist läuft nicht oder ein Hindernis nach
    § 1494 Abs 3 dauert an. -/
def kurzEnde (f : Fall) : Option Tag :=
  (kurzGrundEnde f).bind (mitAblaufhemmung f.hindernis)

/-- Ende der langen Frist (§ 1489 Satz 2: dreißig Jahre), mit Ablaufhemmung nach § 1494 Abs 3. `none` bei
    fortdauerndem Hindernis (`Hindernis.dauertAn`) oder bei Vorsatzstraftat mit unbekanntem Alter
    (`AlterBeiHandlung.unbekannt`) und anwendbarem § 1494 Abs 2 Satz 2. -/
def langEnde (f : Fall) : Option Tag :=
  (langBeginn f).bind fun b => mitAblaufhemmung f.hindernis (Verjaehrung.endeNach 30 b)

/-- Letzter Tag der Klagefrist: das frühere von kurzem und langem Ende, die kurze Frist nur, wenn sie läuft;
    `none`, wenn ein Hindernis nach § 1494 Abs 3 fortdauert oder der Beginn der langen Frist wegen
    `AlterBeiHandlung.unbekannt` nicht feststeht. -/
def ende (f : Fall) : Option Tag :=
  let (u, o) := grundEnde f
  if u = o then mitAblaufhemmung f.hindernis u else none

/-- Ob die Klage am Tag `klage` noch rechtzeitig ist (`Grundlagen.Wertung.Wertung`; Rechtsfolgen erst mit
    Ablauf des letzten Tages, § 903 Satz 2). Steht das Fristende fest, ist das Ergebnis `.ja` oder `.nein`.
    Bei unbekanntem Alter in einer Vorsatzstraftat (§ 1494 Abs 2 Satz 2) ohne fortdauerndes Hindernis: bis
    zur unteren Grenze (30 Jahre ab Handlung, mit Ablaufhemmung) `.ja`, bis zur oberen Grenze (30 Jahre ab
    `handlung` + 18 Jahre, mit Ablaufhemmung) `.offen`, danach `.nein`. Bei fortdauerndem Hindernis
    (`Hindernis.dauertAn`) bis zur unteren Grundfristgrenze `.ja`, danach `.offen` (nie `.nein`). Die
    Verschiebung nach § 903 Satz 3 rechnet `klageRechtzeitig`. -/
def rechtzeitig (f : Fall) (klage : Tag) : Grundlagen.Wertung.Wertung :=
  let (uGrund, oGrund) := grundEnde f
  match mitAblaufhemmung f.hindernis uGrund, mitAblaufhemmung f.hindernis oGrund with
  | some u, some o =>
      if klage ≤ u then .ja
      else if klage ≤ o then .offen
      else .nein
  | _, _ =>
      if klage ≤ uGrund then .ja else .offen

/-- Ist die Klage am Tag `klage` rechtzeitig, mit der Verschiebung eines freien Endtags (`Fristende.Regel.zivilrecht`)? Wie
    `rechtzeitig`, aber die Klage genügt am nächsten Werktag, am Karfreitag ist das `offen`. `hemmungBehauptet`: Eine Hemmung oder
    Unterbrechung, die der `Fall` nicht enthält (§§ 1494 bis 1497 ABGB, Vergleichsgespräche), ist behauptet; dann ist eine sonst
    abgelaufene Frist `offen`. -/
def klageRechtzeitig (k : Grundlagen.Fristende.Fristkalender) (f : Fall) (klage : Datum) (hemmungBehauptet : Bool) :
    Grundlagen.Wertung.Wertung :=
  let (uGrund, oGrund) := grundEnde f
  let bis (e : Tag) := (Grundlagen.Fristende.Regel.zivilrecht.ende k e).rechtzeitig klage.toTag
  match mitAblaufhemmung f.hindernis uGrund, mitAblaufhemmung f.hindernis oGrund with
  | some u, some o =>
      if bis u = .ja then .ja
      else if bis o = .nein then Grundlagen.MaterielleFrist.neinWirdOffen .nein hemmungBehauptet
      else .offen
  | _, _ => if bis uGrund = .ja then .ja else .offen

/-! ## Sätze -/

theorem spaeter_ge_links (a b : Datum) : a.toTag ≤ (spaeter a b).toTag := by
  by_cases h : a.toTag ≤ b.toTag
  · simp [spaeter, h]
  · simp [spaeter, h]

theorem spaeter_ge_rechts (a b : Datum) : b.toTag ≤ (spaeter a b).toTag := by
  by_cases h : a.toTag ≤ b.toTag
  · simp [spaeter, h]
  · have := Nat.le_of_lt (Nat.lt_of_not_le h)
    simp [spaeter, h, this]

/-- Befund (RS0083144): Die Kenntnis, die die Frist in Lauf setzt, liegt nie vor dem Eintritt des Schadens. -/
theorem kenntnis_nicht_vor_schadenseintritt (f : Fall) (k : Datum) (h : kenntnis f = some k) :
    f.schadenseintritt.toTag ≤ k.toTag := by
  unfold kenntnis at h
  split at h
  · cases h; exact spaeter_ge_rechts _ _
  · cases h

/-- Befund (RS0034327): Die Erkundigung zieht die Kenntnis nur vor. Ist die tatsächliche Kenntnis am Tag `a`,
    liegt der maßgebliche Tag nie nach `a`, auch wenn eine fiktive Kenntnis angegeben ist. -/
theorem erkundigung_nie_spaeter (a : Datum) (b : Option Datum) :
    ∃ z, ({ tatsaechlich := some a, beiErkundigung := b } : Wissen).zeitpunkt = some z ∧
      z.toTag ≤ a.toTag := by
  cases b with
  | none => exact ⟨a, rfl, Nat.le_refl _⟩
  | some b =>
    unfold Wissen.zeitpunkt
    by_cases h : b.toTag < a.toTag
    · exact ⟨b, by simp [h], Nat.le_of_lt h⟩
    · exact ⟨a, by simp [h], Nat.le_refl _⟩

/-- Befund (§ 1489 Satz 2 zweiter Fall): Bei Schaden aus einer Vorsatzstraftat läuft keine kurze Frist. -/
theorem vorsatzstraftat_ohne_kurze_frist (f : Fall) (h : f.vorsatzstraftat = true) : kurzEnde f = none := by
  simp [kurzEnde, kurzGrundEnde, h]

/-- Befund (§ 1489 Satz 2, absolute Höchstfrist): Ohne Hemmung und ohne Vorsatzstraftat endet die Frist
    spätestens 30 Jahre nach der Handlung, egal wann Schaden eintritt oder bekannt wird. -/
theorem ende_hoechstens_dreissig_jahre (f : Fall) (hw : f.hindernis = .keines)
    (hv : f.vorsatzstraftat = false) :
    ∃ e, ende f = some e ∧ e ≤ Verjaehrung.endeNach 30 f.handlung := by
  have hb : langBeginn f = some f.handlung := by simp [langBeginn, hv]
  unfold ende grundEnde
  rw [hb]
  cases kurzGrundEnde f with
  | none =>
      exact ⟨Verjaehrung.endeNach 30 f.handlung, by simp [mitAblaufhemmung, hw], Nat.le_refl _⟩
  | some k =>
      exact ⟨min k (Verjaehrung.endeNach 30 f.handlung), by simp [mitAblaufhemmung, hw], Nat.min_le_right _ _⟩

/-- Wer später Kenntnis hat, dessen drei Jahre enden nicht früher: Das Fristende nach `n` Jahren wächst mit dem Beginn (gültige Daten ab 2000,
    auch am 29. Februar). -/
theorem endeNach_monoton (n : Nat) (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) (ha2 : 2000 ≤ a.jahr)
    (hb2 : 2000 ≤ b.jahr) (h : a.toTag ≤ b.toTag) : Verjaehrung.endeNach n a ≤ Verjaehrung.endeNach n b := by
  have hba : Grundlagen.Datum.lt b a = false := by
    cases hl : Grundlagen.Datum.lt b a with
    | false => rfl
    | true => exact absurd (Grundlagen.Datum.toTag_lt b a hb ha hb2 hl) (Nat.not_lt.mpr h)
  have hf : ∀ d : Datum, d.gueltig = true → Grundlagen.Datum.plusJahre d n =
      ⟨d.jahr + n, d.monat, min d.tag (Grundlagen.Datum.tageImMonat (d.jahr + n) d.monat)⟩ := by
    intro d hd
    simp only [Grundlagen.Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
    have hj : (d.monat - 1 + 12 * n) / 12 = n := by omega
    have hm : (d.monat - 1 + 12 * n) % 12 + 1 = d.monat := by omega
    simp only [Grundlagen.Datum.plusJahre, Grundlagen.Datum.plusMonate, hj, hm]
  have hga := (Grundlagen.Datum.plusMonate_klemmt a (12 * n) ha).1
  have hgb := (Grundlagen.Datum.plusMonate_klemmt b (12 * n) hb).1
  show (Grundlagen.Datum.plusJahre a n).toTag ≤ (Grundlagen.Datum.plusJahre b n).toTag
  cases hl : Grundlagen.Datum.lt (Grundlagen.Datum.plusJahre a n) (Grundlagen.Datum.plusJahre b n) with
  | true => exact Nat.le_of_lt (Grundlagen.Datum.toTag_lt _ _ hga hgb (by rw [hf a ha]; exact Nat.le_add_right_of_le ha2) hl)
  | false =>
    have hgl : Grundlagen.Datum.plusJahre a n = Grundlagen.Datum.plusJahre b n := by
      rw [hf a ha, hf b hb] at hl ⊢
      simp only [Grundlagen.Datum.lt, Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne,
        ne_eq] at hl hba
      have h1 : a.jahr = b.jahr := by omega
      have h2 : a.monat = b.monat := by omega
      rw [h1, h2] at hl ⊢
      have h3 : min a.tag (Grundlagen.Datum.tageImMonat (b.jahr + n) b.monat) =
          min b.tag (Grundlagen.Datum.tageImMonat (b.jahr + n) b.monat) := by omega
      rw [h3]
    rw [hgl]
    exact Nat.le_refl _

/-- Die Ablaufhemmung ändert die Reihenfolge zweier Fristenden nicht. -/
theorem mitAblaufhemmung_monoton (h : Verjaehrung.Hindernis) (u v e e' : Tag) (huv : u ≤ v) (he : mitAblaufhemmung h u = some e)
    (he' : mitAblaufhemmung h v = some e') : e ≤ e' := by
  cases h <;> simp only [mitAblaufhemmung, Option.some.injEq, reduceCtorEq] at he he' <;> subst he he'
  · exact huv
  · exact Nat.max_le.mpr ⟨Nat.le_trans huv (Nat.le_max_left _ _), Nat.le_max_right _ _⟩

/-- Befund (§ 1489 Satz 1): Eine spätere Kenntnis endet die Frist nie früher. Zwei Fälle mit derselben Handlung und demselben Hindernis, ohne
    Vorsatzstraftat: Ist die Kenntnis im zweiten nicht früher als im ersten (oder noch gar nicht da), endet auch die Frist nicht früher. -/
theorem spaetere_kenntnis_nie_frueher (f f' : Fall) (a : Datum) (e e' : Tag) (hh : f'.handlung = f.handlung)
    (hw : f'.hindernis = f.hindernis) (hv : f.vorsatzstraftat = false) (hv' : f'.vorsatzstraftat = false)
    (hk : kenntnis f = some a) (ha : a.gueltig = true) (ha2 : 2000 ≤ a.jahr)
    (hk' : ∀ b, kenntnis f' = some b → b.gueltig = true ∧ 2000 ≤ b.jahr ∧ a.toTag ≤ b.toTag)
    (he : ende f = some e) (he' : ende f' = some e') : e ≤ e' := by
  have hg : grundEnde f = (min (Verjaehrung.endeNach 3 a) (Verjaehrung.endeNach 30 f.handlung),
      min (Verjaehrung.endeNach 3 a) (Verjaehrung.endeNach 30 f.handlung)) := by
    simp [grundEnde, langBeginn, kurzGrundEnde, hv, hk]
  simp only [ende, hg, ↓reduceIte] at he
  cases hb : kenntnis f' with
  | none =>
    have hg' : grundEnde f' = (Verjaehrung.endeNach 30 f.handlung, Verjaehrung.endeNach 30 f.handlung) := by
      simp [grundEnde, langBeginn, kurzGrundEnde, hv', hb, hh]
    simp only [ende, hg', ↓reduceIte, hw] at he'
    exact mitAblaufhemmung_monoton _ _ _ _ _ (Nat.min_le_right _ _) he he'
  | some b =>
    obtain ⟨hb1, hb2, hab⟩ := hk' b hb
    have hm := endeNach_monoton 3 a b ha hb1 ha2 hb2 hab
    have hg' : grundEnde f' = (min (Verjaehrung.endeNach 3 b) (Verjaehrung.endeNach 30 f.handlung),
        min (Verjaehrung.endeNach 3 b) (Verjaehrung.endeNach 30 f.handlung)) := by
      simp [grundEnde, langBeginn, kurzGrundEnde, hv', hb, hh]
    simp only [ende, hg', ↓reduceIte, hw] at he'
    exact mitAblaufhemmung_monoton _ _ _ _ _
      (Nat.le_min.mpr ⟨Nat.le_trans (Nat.min_le_left _ _) hm, Nat.min_le_right _ _⟩) he he'

/-- Befund (§ 1494 Abs 3): Solange ein Hindernis andauert (`Hindernis.dauertAn`), steht das Ende nicht fest
    (`ende = none`) und `rechtzeitig` liefert nie `.nein`. -/
theorem dauertAn_nie_nein (f : Fall) (klage : Tag) (hd : f.hindernis = .dauertAn) :
    ende f = none ∧ rechtzeitig f klage ≠ .nein := by
  constructor
  · unfold ende
    simp [mitAblaufhemmung, hd]
  · unfold rechtzeitig
    simp [mitAblaufhemmung, hd]
    split <;> simp

/-- Befund (§ 1494 Abs 2 Satz 2): Bei Vorsatzstraftat und bekanntem Geburtstag beginnt die 30-Jahres-Frist
    nicht vor dem 18. Geburtstag, sofern das neue Recht anwendbar ist (§ 1503 Abs 14). -/
theorem satz2_beginn_nicht_vor_18 (f : Fall) (g : Datum) (hv : f.vorsatzstraftat = true)
    (hg : f.geburt = .geborenAm g) (hs : satz2Anwendbar f = true) :
    ∃ b, langBeginn f = some b ∧ (plusJahre g 18).toTag ≤ b.toTag := by
  refine ⟨spaeter f.handlung (plusJahre g 18), ?_, spaeter_ge_rechts _ _⟩
  simp [langBeginn, hv, hg, hs]

/-- Befund (§ 1503 Abs 14): Ist § 1494 Abs 2 Satz 2 nicht anwendbar (Anspruch schon vor 1. Jänner 2020
    verjährt), beginnt die 30-Jahres-Frist auch bei unbekanntem Alter mit der Handlung. -/
theorem unbekannt_ohne_satz2_ab_handlung (f : Fall) (hv : f.vorsatzstraftat = true)
    (hg : f.geburt = .unbekannt) (hs : satz2Anwendbar f = false) :
    langBeginn f = some f.handlung := by
  simp [langBeginn, hv, hg, hs]

/-- Befund (§ 903 Satz 3): Eine Klage, die bis zum rechnerischen Ende rechtzeitig ist, ist es auch mit der Verschiebung, für jeden
    Kalender. -/
theorem klageRechtzeitig_nie_strenger (k : Grundlagen.Fristende.Fristkalender) (f : Fall) (klage : Datum) (m : Bool)
    (h : rechtzeitig f klage.toTag = .ja) : klageRechtzeitig k f klage m = .ja := by
  have hv : ∀ e : Tag, klage.toTag ≤ e →
      (Grundlagen.Fristende.Regel.zivilrecht.ende k e).rechtzeitig klage.toTag = .ja := fun e he =>
    Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh _ _
      (Nat.le_trans he (Grundlagen.Fristende.ende_frueh_nie_frueher Grundlagen.Fristende.Regel.zivilrecht k e))
  unfold rechtzeitig at h
  unfold klageRechtzeitig
  revert h
  rcases grundEnde f with ⟨u, o⟩
  cases hu : mitAblaufhemmung f.hindernis u <;> cases ho : mitAblaufhemmung f.hindernis o <;>
    simp only [hu, ho] <;> intro h
  all_goals (split at h <;> first | (rename_i hle; simp [hv _ hle]) | (split at h <;> simp at h) | simp at h)

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Schaden und Schädiger am 15. September 2023 bekannt, die Ursache erst durch ein Gutachten am 6. Dezember 2023
    (der Schaden trat am 1. September 2023 ein, die Handlung war im Juni 2022). -/
def wasserschaden : Fall :=
  { handlung := ⟨2022, 6, 1⟩, schadenseintritt := ⟨2023, 9, 1⟩,
    schaden := { tatsaechlich := some ⟨2023, 9, 15⟩ },
    schaediger := { tatsaechlich := some ⟨2023, 9, 15⟩ },
    ursache := { tatsaechlich := some ⟨2023, 12, 6⟩ },
    geburt := .volljaehrig,
    hindernis := .keines }

/-- Nach der engen Lesart (nur Schaden und Schädiger) endete die Frist am 15. September 2026, nach der
    Rechtsprechung (Ursache, RS0034951) am 6. Dezember 2026. -/
theorem wortlaut_strenger_als_rechtsprechung :
    (kenntnisWortlaut wasserschaden).map (fun k => Verjaehrung.endeNach 3 k) = some (tagNr 2026 9 15) ∧
    kurzEnde wasserschaden = some (tagNr 2026 12 6) := by
  decide

/-- Beispiele zu Kenntnis und Erkundigung: Ohne Ursache läuft nichts; wäre die Ursache bei angemessener
    Erkundigung schon am 1. Oktober 2023 zu erfahren gewesen, beginnt die Frist am 1. Oktober 2023; die Kenntnis
    liegt nie vor dem Schadenseintritt (Erkundigung schon im August 2023 ändert nichts). -/
theorem kenntnis_beispiele :
    kenntnis { wasserschaden with ursache := {} } = none ∧
    kenntnis { wasserschaden with ursache := { tatsaechlich := some ⟨2023, 12, 6⟩,
                                                beiErkundigung := some ⟨2023, 10, 1⟩ } }
      = some ⟨2023, 10, 1⟩ ∧
    kenntnis { wasserschaden with ursache := { tatsaechlich := some ⟨2023, 12, 6⟩,
                                                beiErkundigung := some ⟨2023, 8, 1⟩ } }
      = some ⟨2023, 9, 15⟩ ∧
    kurzEnde { wasserschaden with ursache := {} } = none := by
  decide

/-- Beispiel zur Höchstgrenze: Handlung 2005, Schaden und Kenntnis erst 2045. Die kurze Frist reichte bis 2048;
    die 30 Jahre enden 2035. -/
theorem hoechstfrist_beispiel :
    let f : Fall := { handlung := ⟨2005, 3, 1⟩, schadenseintritt := ⟨2045, 1, 10⟩,
                      schaden := { tatsaechlich := some ⟨2045, 1, 10⟩ },
                      schaediger := { tatsaechlich := some ⟨2045, 1, 10⟩ },
                      ursache := { tatsaechlich := some ⟨2045, 1, 10⟩ },
                      geburt := .volljaehrig, hindernis := .keines }
    kurzEnde f = some (tagNr 2048 1 10) ∧ ende f = some (tagNr 2035 3 1) ∧
    rechtzeitig f (tagNr 2035 3 1) = .ja ∧ rechtzeitig f (tagNr 2035 3 2) = .nein := by
  decide

/-- Beispiel zu `Hindernis.dauertAn` im Schadenersatz (§ 1494 Abs 3, beidseitig um das Ende der kurzen und
    der langen Grundfrist): Mit Kenntnis (3 Jahre) am 6. Dezember 2026 `.ja`, am 7. Dezember 2026 `.offen`;
    ohne bekannte Ursache (30 Jahre ab Handlung 1. Juni 2022) am 1. Juni 2052 `.ja`, am 2. Juni 2052 `.offen`;
    bei Vorsatzstraftat eines Minderjährigen (§ 1494 Abs 2 Satz 2, Grundfrist bis 1. Mai 2049) am 1. Mai 2049
    `.ja`, am 2. Mai 2049 `.offen` (nie `.nein`). -/
theorem dauertAn_beidseitig :
    let f : Fall := { wasserschaden with hindernis := .dauertAn }
    let fLang : Fall := { f with ursache := {} }
    let fSatz2 : Fall := { handlung := ⟨2003, 3, 10⟩, schadenseintritt := ⟨2003, 3, 10⟩,
                           vorsatzstraftat := true, geburt := .geborenAm ⟨2001, 5, 1⟩,
                           hindernis := .dauertAn }
    ende f = none ∧
    rechtzeitig f (tagNr 2026 12 6) = .ja ∧
    rechtzeitig f (tagNr 2026 12 7) = .offen ∧
    rechtzeitig fLang (tagNr 2052 6 1) = .ja ∧
    rechtzeitig fLang (tagNr 2052 6 2) = .offen ∧
    satz2Anwendbar fSatz2 = true ∧
    ende fSatz2 = none ∧
    rechtzeitig fSatz2 (tagNr 2049 5 1) = .ja ∧
    rechtzeitig fSatz2 (tagNr 2049 5 2) = .offen ∧
    rechtzeitig wasserschaden (tagNr 2026 12 7) = .nein := by
  decide

/-- Beispiel zu § 1494 Abs 2 Satz 2 und § 1503 Abs 14: Ein Kind (geboren am 1. Mai 2001) wird am 10. März 2003
    durch eine Vorsatzstraftat geschädigt. Die 30 Jahre beginnen am 18. Geburtstag (1. Mai 2019) und enden am
    1. Mai 2049, nach altem Recht am 10. März 2033; ohne Vorsatzstraftat bleibt es bei der Handlung als
    Beginn. -/
theorem satz2_altfall :
    let f : Fall := { handlung := ⟨2003, 3, 10⟩, schadenseintritt := ⟨2003, 3, 10⟩, vorsatzstraftat := true,
                      geburt := .geborenAm ⟨2001, 5, 1⟩, hindernis := .keines }
    satz2Anwendbar f = true ∧ langEnde f = some (tagNr 2049 5 1) ∧
    kurzEnde f = none ∧ ende f = some (tagNr 2049 5 1) ∧
    langEnde { f with vorsatzstraftat := false } = some (tagNr 2033 3 10) := by
  decide

/-- Beidseitige Grenzsätze zu `AlterBeiHandlung.unbekannt` bei Vorsatzstraftat (§ 1494 Abs 2 Satz 2):
    Handlung am 10. März 2003. Ohne Ablaufhemmung: bis 10. März 2033 (30 Jahre) `.ja`, ab 11. März 2033 bis
    10. März 2051 (30 Jahre ab 2021-03-10) `.offen`, ab 11. März 2051 `.nein`. Mit Ablaufhemmung (Wegfall
    am 1. Juni 2035) verschiebt sich die untere Grenze auf 1. Juni 2037, die obere bleibt 10. März 2051. Bei
    fortdauerndem Hindernis (`dauertAn`) bleibt es ab 11. März 2033 auch nach dem 10. März 2051 bei `.offen`.
    Ohne Vorsatzstraftat steht das Fristende trotz unbekanntem Alter fest (10. März 2033). -/
theorem unbekannt_grenzen_beidseitig :
    let f : Fall := { handlung := ⟨2003, 3, 10⟩, schadenseintritt := ⟨2003, 3, 10⟩, vorsatzstraftat := true,
                      geburt := .unbekannt, hindernis := .keines }
    let fWeg : Fall := { f with hindernis := .weggefallen ⟨2035, 6, 1⟩ }
    let fDauert : Fall := { f with hindernis := .dauertAn }
    let fNormal : Fall := { f with vorsatzstraftat := false }
    langBeginn f = none ∧ langEnde f = none ∧ ende f = none ∧
    rechtzeitig f (tagNr 2033 3 10) = .ja ∧
    rechtzeitig f (tagNr 2033 3 11) = .offen ∧
    rechtzeitig f (tagNr 2051 3 10) = .offen ∧
    rechtzeitig f (tagNr 2051 3 11) = .nein ∧
    rechtzeitig fWeg (tagNr 2037 6 1) = .ja ∧
    rechtzeitig fWeg (tagNr 2037 6 2) = .offen ∧
    rechtzeitig fWeg (tagNr 2051 3 10) = .offen ∧
    rechtzeitig fWeg (tagNr 2051 3 11) = .nein ∧
    rechtzeitig fDauert (tagNr 2033 3 10) = .ja ∧
    rechtzeitig fDauert (tagNr 2033 3 11) = .offen ∧
    rechtzeitig fDauert (tagNr 2051 3 11) = .offen ∧
    ende fNormal = some (tagNr 2033 3 10) := by
  decide

/-- Unfall am 14. Juli 2026; Schaden, Schädiger und Ursache sind sofort bekannt. -/
def unfallJuli : Fall :=
  { handlung := ⟨2026, 7, 14⟩, schadenseintritt := ⟨2026, 7, 14⟩,
    schaden := { tatsaechlich := some ⟨2026, 7, 14⟩ },
    schaediger := { tatsaechlich := some ⟨2026, 7, 14⟩ },
    ursache := { tatsaechlich := some ⟨2026, 7, 14⟩ },
    geburt := .volljaehrig,
    hindernis := .keines }

/-- Beispiele zu `klageRechtzeitig`: Kenntnis am 14. Juli 2026, die drei Jahre enden am Samstag, 14. Juli 2029: am Montag, 16. Juli,
    rechtzeitig (ohne Verschiebung nicht), am 17. verjährt, mit behaupteter Hemmung `offen`. Kenntnis am 10. Juni 2024, Ende am
    Donnerstag, 10. Juni 2027: am 10. rechtzeitig, am 11. verjährt. Ist der Schädiger nicht bekannt, endet die Frist 30 Jahre nach der
    Handlung, am Freitag, 14. Juli 2056: an diesem Tag noch rechtzeitig, am 15. nicht. Dauert ein Hindernis an, ist die Klage nach dem
    Ende `offen`. Kenntnis am 26. März 2024, Ende am Karfreitag 2027: am Dienstag nach Ostern `offen`. -/
theorem klageRechtzeitig_beispiele :
    let k := Grundlagen.Fristende.argKalender .offen
    let am (d : Datum) : Fall :=
      { unfallJuli with
        handlung := d, schadenseintritt := d, schaden := { tatsaechlich := some d },
        schaediger := { tatsaechlich := some d }, ursache := { tatsaechlich := some d } }
    klageRechtzeitig k unfallJuli ⟨2029, 7, 16⟩ false = .ja ∧ rechtzeitig unfallJuli (tagNr 2029 7 16) = .nein ∧
    klageRechtzeitig k unfallJuli ⟨2029, 7, 17⟩ false = .nein ∧ klageRechtzeitig k unfallJuli ⟨2029, 7, 17⟩ true = .offen ∧
    klageRechtzeitig k (am ⟨2024, 6, 10⟩) ⟨2027, 6, 10⟩ false = .ja ∧
    klageRechtzeitig k (am ⟨2024, 6, 10⟩) ⟨2027, 6, 11⟩ false = .nein ∧
    klageRechtzeitig k { unfallJuli with schaediger := {} } ⟨2056, 7, 14⟩ false = .ja ∧
    klageRechtzeitig k { unfallJuli with schaediger := {} } ⟨2056, 7, 15⟩ false = .nein ∧
    klageRechtzeitig k { unfallJuli with hindernis := .dauertAn } ⟨2029, 7, 16⟩ false = .ja ∧
    klageRechtzeitig k { unfallJuli with hindernis := .dauertAn } ⟨2029, 7, 17⟩ false = .offen ∧
    klageRechtzeitig k (am ⟨2024, 3, 26⟩) ⟨2027, 3, 30⟩ false = .offen := by
  decide +kernel

end AustrianLawLean.ABGB.VerjaehrungSchadenersatz

import AustrianLawLean.Grundlagen.Kuendigungstermin
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.OoeLVBG.Kuendigung

/-!
# OÖ Landes-Vertragsbedienstetengesetz: Kündigungsgründe, Entlassung, Fristende und weitere Endigungsgründe

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landes-Vertragsbedienstetengesetz, Gesetzesnummer 10000420, Abruf vom 27. Dezember 2026.
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 53 Abs 2 Z 1** (`LOO40022571`): „der Vertragsbedienstete seine Dienstpflichten gröblich verletzt, sofern nicht die Entlassung in Frage kommt“
* **§ 53 Abs 2 Z 7** (`LOO40022571`): „eine Änderung des Arbeitsumfanges, der Organisation des Dienstes oder der Arbeitsbedingungen die Kündigung
  notwendig macht, es sei denn, daß das Dienstverhältnis des Vertragsbediensteten durch die Kündigung in einem Zeitpunkt enden würde, in dem
  er das 50. Lebensjahr vollendet und bereits zehn Jahre in diesem Dienstverhältnis zugebracht hat“
* **§ 53 Abs 2 Z 8** (`LOO40022571`): „der Vertragsbedienstete vor dem Zeitpunkt der Beendigung des Dienstverhältnisses das für Leistungen aus
  dem Versicherungsfall des Alters in der gesetzlichen Pensionsversicherung vorgeschriebene Anfallsalter erreicht hat.“
* **§ 53 Abs 4** (`LOO40022571`): „Bei befristeten Dienstverhältnissen, die entweder zur Vertretung begründet wurden oder für den Abschluss einer
  bestimmten Arbeit oder für mehr als sechs Monate, können die Kündigungsgründe gemäß Abs. 2 Z 1, 2, 3, 4, 4a, 5 und 6 vereinbart werden.“
* **§ 51 Abs 1 Z 7** (`LOO40022570`): „wenn das Dienstverhältnis für länger als sechs Monate eingegangen wurde oder der Vertragsbedienstete
  nur zur Vertretung aufgenommen wurde und jeweils Kündigungsgründe vereinbart wurden, auch durch Kündigung mit Ablauf der Kündigungsfrist“
* **§ 51 Abs 3** (`LOO40022570`), Satz 2: „Eine entgegen § 55 ausgesprochene Entlassung gilt als Kündigung, wenn der angeführte Auflösungsgrund
  einen Kündigungsgrund im Sinn des § 53 Abs. 2 darstellt; liegt auch kein Kündigungsgrund vor, so ist die ausgesprochene Entlassung
  rechtsunwirksam.“
* **§ 51 Abs 5** (`LOO40022570`): „Wiederholte Verlängerungen von jeweils maximal zwölf Monaten sind - sofern an der Aufrechterhaltung des
  Dienstverhältnisses ein wichtiges dienstliches Interesse besteht - bis längstens zur Vollendung des 840. Lebensmonats“
* **§ 51 Abs 6** (`LOO40022570`), Satz 1: „können bei sonstigem Ausschluss nur binnen sechs Monaten nach Ablauf des Tages des Zugangs der
  Beendigungserklärung gerichtlich geltend gemacht werden.“
* **§ 51 Abs 7** (`LOO40022570`): „Abweichend von Abs. 6 kann die Unwirksamkeit einer Entlassung nur binnen einem Monat nach Beendigung des
  Dienstverhältnisses gerichtlich geltend gemacht werden.“
* **§ 54 Abs 1** (`LOO40015981`), Satz 2: „Die Kündigungsfrist endet, wenn sie nach Wochen bemessen ist, mit dem Ablauf einer Woche, wenn sie nach
  Monaten bemessen ist, mit dem Ablauf eines Kalendermonats.“
* **§ 54 Abs 1a** (`LOO40015981`): „gelten die im Abs. 1 genannten Kündigungsfristen nicht, sofern sie dem Dienstgeber die Kündigung zwei Monate
  vor Ablauf der Karenz erklären. Der Dienstgeber kann auf die Einhaltung dieser Frist verzichten.“
* **§ 54 Abs 2** (`LOO40015981`): „wöchentlich mindestens acht Arbeitsstunden zum Aufsuchen eines neuen Dienstpostens ohne Schmälerung des
  Entgelts frei zu geben. Bei Teilzeitbeschäftigung ist mindestens die dem Beschäftigungsausmaß entsprechende Stundenzahl frei zu geben.“
* **§ 55 Abs 2** (`LOO40015982`), Z 5: „der Vertragsbedienstete eine Nebenbeschäftigung betreibt, die dem Anstand widerstreitet oder die ihn an
  der vollständigen oder genauen Erfüllung seiner Dienstpflichten hindert, und er diese Beschäftigung trotz Aufforderung nicht aufgibt“
* **§ 55 Abs 3** (`LOO40015982`): „so gilt das Dienstverhältnis mit dem Zeitpunkt des Eintritts der Rechtskraft des strafgerichtlichen Urteils
  als aufgelöst, sofern es nicht bereits nach Abs. 2 vorzeitig aufgelöst wurde.“
* **§ 84 Abs 3** (`LOO40017122`): „Die Rechtsfolge des § 55 Abs. 3 Z 2 tritt nur ein, wenn sich das Urteil auf eine Tatbegehung, die nach dem
  Zeitpunkt des Inkrafttretens des Oö. Landes- und Gemeinde-Dienstrechtsänderungsgesetzes 2015 liegt, bezieht.“

## Rechtsprechung

* **RS0029273** (OGH; im RIS zu § 27 AngG und § 32 VBG 1948 eingeordnet, nicht zum Oö. LVBG): »Der Dienstgeber ist gehalten, von seinem
  Kündigungsrecht bei sonstigem Verlust desselben unverzüglich nach Kenntnisnahme des die Kündigung rechtfertigenden Sachverhalt durch die
  für den Ausspruch der Kündigung zuständigen Organe Gebrauch zu machen (vgl Arb 6721 und die dort angeführten Entscheidungen).« Und: »Verzögerungen im Ausspruch der Kündigung von Vertragsbediensteten können nur
  insoweit anerkannt werden, als sie in der Sachlage, also in der Natur des Dienstverhältnisses oder sonst in den besonderen Umständen des
  Falles sachlich begründet sind.« (ECLI:AT:OGH0002:1959:RS0029273). Die Übertragung auf das Oö. LVBG ist eine Folgerung, kein Befund
  der Rechtsprechung zu diesem Gesetz. Das Modell rechnet die Unverzüglichkeit nicht; ein Grund, der hier trägt, setzt daher nach dieser
  Folgerung voraus, dass die Kündigung rechtzeitig ausgesprochen wurde.

## Geltungsbeginn

Die Kündigungsgründe prüft `grundAusAm` erst ab 1. 8. 2021. § 51 und § 53 gelten in dieser Fassung seit 1. 8. 2021 (LGBl. Nr. 76/2021), § 54 und § 55 seit 1. 1. 2015. `stichtag`-Funktionen geben davor
`none`. Die Rechtsfolge des § 55 Abs 3 Z 2 knüpft nach § 84 Abs 3 an den Tatzeitpunkt (Eingabe `tatNachInkrafttreten`).

## Befunde

* **Die Kündigungsgründe sind nur Beispiele.** Trägt keine Ziffer, ist der Grund `offen`, nicht „nein“ (`ooeEnde_ziffer_nie_nein_allein`).
* **Befristung mit bestimmter Arbeit unter sechs Monaten: die zwei Bestimmungen decken sich nicht.** § 53 Abs 4 erlaubt die
  Vereinbarung, § 51 Abs 1 Z 7 nennt für die Kündigung nur die Dauer über sechs Monate und die Vertretung (`ooeEnde_bestimmte_arbeit_offen`).
* **Entlassung ohne Entlassungsgrund.** Ist der angeführte Grund ein Kündigungsgrund, wirkt sie als Kündigung, sonst ist sie rechtsunwirksam, beides
  aber erst mit der Feststellung durch das Gericht.

## Nicht modelliert

* Vertragslehrpersonen der Entlohnungsschemata II L: § 71 Oö. LVBG weicht ab (§ 53 Abs 2 Z 7 gilt nicht für Teilbeschäftigte, Frist ein Monat,
  keine freie Zeit zur Stellensuche). Die Funktionen gelten für sie nicht.
* § 51 Abs 1 Z 1 bis 4 und 6, 9 (Tod, Einvernehmen, Übernahme, Richteramt, Abberufung) und § 51 Abs 4, § 51a.
* § 55 Abs 1 (vorzeitige Auflösung befristeter Verhältnisse, vereinbarte Kündigungsmöglichkeit), die Unverzüglichkeit der Entlassung.
* § 51 Abs 6 Satz 2 (Fristbeginn mit der Fälligkeit späterer Ansprüche), Satz 3 (Rückversetzung) und die Verjährung der Ansprüche.
* Ob eine „Woche“ ab dem Zugang oder die Kalenderwoche gemeint ist: `Grundlagen.Kuendigungstermin` rechnet beide.

-/

-- Modultabelle: §§ 51, 53 Abs 2 und 4, 54, 55 Oö. LVBG (Gründe, Entlassungsfolge, Fristende, Klagefristen, Auflösung durch Urteil) | `ooeEnde_bestimmte_arbeit_offen`, `ooeEnde_entlassungFolge_tafel`, `ooeEnde_ziffer7_genau`

namespace AustrianLawLean.OoeLVBG.Beendigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristfunktion argKalender)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Kuendigungstermin

/-! ## § 53 Abs 2: Kündigungsgründe -/

/-- Die Ziffern des § 53 Abs 2 mit den Tatsachen, die der Text nennt. -/
inductive Ziffer where
  /-- Z 1: gröbliche Pflichtverletzung; nicht, wenn die Entlassung in Frage kommt. -/
  | z1 (groeblich : Wertung) (entlassungInFrage : Bool)
  /-- Z 2: geistig oder körperlich ungeeignet. -/
  | z2 (ungeeignet : Wertung)
  /-- Z 3: Arbeitserfolg trotz Ermahnungen nicht erreicht; nicht, wenn die Entlassung in Frage kommt. -/
  | z3 (erfolgFehlt : Wertung) (ermahnt entlassungInFrage : Bool)
  /-- Z 4: vereinbarte Prüfung oder Fortbildung nicht rechtzeitig und mit Erfolg. -/
  | z4 (vereinbart rechtzeitigErfolgreich : Bool)
  /-- Z 4a: Modul 2 nicht (rechtzeitig) abgelegt, außer wichtige Gründe. -/
  | z4a (rechtzeitigErfolgreich : Bool) (wichtigeGruende : Wertung)
  /-- Z 5: handlungsunfähig. -/
  | z5 (handlungsunfaehig : Bool)
  /-- Z 6: Verhalten dem Ansehen oder den Interessen des Dienstes abträglich; nicht, wenn die Entlassung in Frage kommt. -/
  | z6 (abtraeglich : Wertung) (entlassungInFrage : Bool)
  /-- Z 7: Änderung der Organisation oder Arbeitsbedingungen; Ausschluss nach Alter und Dienstzeit beim Ende. -/
  | z7 (aenderungNotwendig : Wertung) (geburt dienstbeginn ende : Datum)
  /-- Z 8: Anfallsalter der Pensionsversicherung am Ende erreicht (`anfall` = Tag, an dem es erreicht wird). -/
  | z8 (anfall ende : Datum)

/-- Vollendet am Ende des Tages `ende` das 50. Lebensjahr? Am Tag vor dem Geburtstag ist es `offen`: mit dessen Ablauf beginnt der
Geburtstag (§ 903 ABGB), der Wortlaut sagt „in einem Zeitpunkt …, in dem“. -/
def hat50 (geburt ende : Datum) : Wertung :=
  if Datum.le (geburt.plusJahre 50) ende then .ja
  else if ende = (geburt.plusJahre 50).vortag then .offen else .nein

/-- Zehn Jahre in diesem Dienstverhältnis zugebracht: erfüllt mit Ablauf des Tages vor dem zehnten Jahrestag des Beginns. -/
def hatZehnJahre (dienstbeginn ende : Datum) : Bool := zehnJahreVoll dienstbeginn ende

/-- Trägt die Ziffer? `nein` heißt nur: diese Ziffer nicht. -/
def traegt : Ziffer → Wertung
  | .z1 g e => if e then .nein else g
  | .z2 u => u
  | .z3 f ermahnt e => if e || !ermahnt then .nein else f
  | .z4 vereinbart ok => if vereinbart && !ok then .ja else .nein
  | .z4a ok gruende => if ok then .nein else match gruende with | .ja => .nein | .nein => .ja | .offen => .offen
  | .z5 h => if h then .ja else .nein
  | .z6 a e => if e then .nein else a
  | .z7 a geburt beginn ende =>
      if hatZehnJahre beginn ende then
        match hat50 geburt ende with
        | .ja => .nein
        | .nein => a
        | .offen => match a with | .nein => .nein | _ => .offen
      else a
  | .z8 anfall ende => if Datum.le anfall ende then .ja else .nein

/-- Liegt ein Kündigungsgrund vor, wenn nur diese Ziffer geltend gemacht wird? Die Aufzählung ist nicht erschöpfend („insbesondere“),
daher ist ein nicht erfüllter Tatbestand `offen`, nicht „nein“. Passt als `grundVorliegend` zu `OoeLVBG.Kuendigung`. -/
def grundAus (z : Ziffer) : Wertung := if traegt z = .ja then .ja else .offen

/-- `grundAus` für eine Kündigung am Tag `stichtag`; vor dem 1. 8. 2021 (frühere Fassung des § 53) `none`. -/
def grundAusAm (stichtag : Datum) (z : Ziffer) : Option Wertung :=
  if Datum.lt stichtag ⟨2021, 8, 1⟩ then none else some (grundAus z)

/-- Die Ziffern, die für befristete Verhältnisse vereinbart werden dürfen: alle außer Z 7 und Z 8. -/
def vereinbarbar : Ziffer → Bool
  | .z7 .. | .z8 .. => false
  | _ => true

/-! ## § 53 Abs 4 und § 51 Abs 1 Z 7: befristete Dienstverhältnisse -/

/-- Ein befristetes Dienstverhältnis. -/
structure Befristet where
  /-- Zur Vertretung begründet. -/
  vertretung : Bool
  /-- Für den Abschluss einer bestimmten Arbeit. -/
  bestimmteArbeit : Bool
  /-- Eingegangen für mehr als sechs Monate. -/
  ueberSechsMonate : Bool
  /-- Kündigungsgründe sind vereinbart. -/
  gruendeVereinbart : Bool

/-- Ist eine Kündigung durch den Dienstgeber überhaupt vorgesehen? `stichtag` = Tag der Kündigung; vor dem 1. 8. 2021 `none` (§ 53 Abs 4 ist neu).
Vertretung oder mehr als sechs Monate: ja. Nur bestimmte Arbeit:
§ 53 Abs 4 erlaubt die Vereinbarung, § 51 Abs 1 Z 7 nennt den Fall nicht, daher `offen`. -/
def befristetKuendbar (stichtag : Datum) (b : Befristet) : Option Wertung :=
  if Datum.lt stichtag ⟨2021, 8, 1⟩ then none else some <|
    if !b.gruendeVereinbart then .nein
    else if b.vertretung || b.ueberSechsMonate then .ja
    else if b.bestimmteArbeit then .offen else .nein

/-- § 53 Abs 4 Satz 2: Ist die Vereinbarung getroffen (und zulässig), kann auch die bzw. der Bedienstete ohne Angabe von Gründen kündigen.
Ohne zulässige Vereinbarung sagt der Text dazu nichts (`none`); ebenso `none` nur bei bestimmter Arbeit bis sechs Monate, weil § 51
Abs 1 Z 7 die Kündigung dort nicht nennt. -/
def bediensteteOhneGrund (stichtag : Datum) (b : Befristet) : Option Bool :=
  if Datum.le ⟨2021, 8, 1⟩ stichtag && b.gruendeVereinbart && (b.vertretung || b.ueberSechsMonate) then some true else none

/-! ## § 55 Abs 2 und § 51 Abs 3: Entlassung -/

/-- Die Ziffern des § 55 Abs 2 mit ihren Tatsachen. -/
inductive Entlassungsziffer where
  /-- Z 1: die Aufnahme erschlichen; die verschwiegenen oder falschen Umstände hätten sie ausgeschlossen. -/
  | z1 (unwahr haetteAusgeschlossen : Bool)
  /-- Z 2: besonders schwere Verletzung oder vertrauensunwürdiges Verhalten. -/
  | z2 (vertrauensunwuerdig : Wertung)
  /-- Z 3: erhebliche Vernachlässigung oder Fernbleiben ohne wichtigen Grund während erheblicher Zeit. -/
  | z3 (erheblich : Wertung)
  /-- Z 4: Weigerung, den Dienst ordnungsgemäß zu versehen oder Anordnungen zu folgen. -/
  | z4 (weigert : Wertung)
  /-- Z 5: anstandswidrige oder hindernde Nebenbeschäftigung, die trotz Aufforderung nicht aufgegeben wird. -/
  | z5 (anstandswidrig hindert : Wertung) (aufgefordert aufgegeben : Bool)
  /-- Z 6: Bescheinigung arglistig beschafft oder missbräuchlich verwendet. -/
  | z6 (missbraucht : Wertung)

/-- Trägt die Ziffer die Entlassung? -/
def traegtEntlassung : Entlassungsziffer → Wertung
  | .z1 u h => if u && h then .ja else .nein
  | .z2 v => v
  | .z3 e => e
  | .z4 w => w
  | .z5 a h gefordert aufgegeben => if !gefordert || aufgegeben then .nein else Wertung.oder a h
  | .z6 m => m

/-- Liegt ein Entlassungsgrund vor? Auch diese Aufzählung ist nicht erschöpfend. -/
def entlassungsgrundAus (z : Entlassungsziffer) : Wertung := if traegtEntlassung z = .ja then .ja else .offen

/-- Folge einer ausgesprochenen Entlassung. -/
inductive Folge where
  /-- Entlassung wirksam. -/
  | entlassung
  /-- Gilt als Kündigung (§ 51 Abs 3). -/
  | alsKuendigung
  /-- Rechtsunwirksam, bis zur gerichtlichen Feststellung aber wirksam (§ 51 Abs 3 Satz 3). -/
  | unwirksam
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 51 Abs 3 Satz 2: erst der Entlassungsgrund, dann die Frage, ob der in der Entlassung
**angeführte** Auflösungsgrund ein Kündigungsgrund ist (ein anderer, nicht angeführter Grund zählt nicht). `stichtag` ist der Tag der Entlassung; vor dem 1. 8. 2021 `none`. -/
def entlassungFolge (stichtag : Datum) (entlassungsgrund angefuehrtIstKuendigungsgrund : Wertung) : Option Folge :=
  if Datum.lt stichtag ⟨2021, 8, 1⟩ then none else some <|
    match entlassungsgrund, angefuehrtIstKuendigungsgrund with
    | .ja, _ => .entlassung
    | .nein, .ja => .alsKuendigung
    | .nein, .nein => .unwirksam
    | _, _ => .offen

/-! ## § 54: Fristende, Karenzfall, Freistellung zur Stellensuche -/

/-- § 54 Abs 1 Satz 2: Ende der Kündigungsfrist ab Zugang `zugang`. -/
def fristende (zugang : Datum) (f : OoeLVBG.Kuendigung.Frist) : Option Ende :=
  if Datum.lt zugang ⟨2015, 1, 1⟩ then none else some <|
    match f with
    | .wochen n => endeWochen zugang n
    | .monate n => .am (Datum.toTag (endeMonate zugang n))

/-- § 54 Abs 1a: Wer im Anschluss an eine Karenz kündigt, muss die Frist des Abs 1 nicht einhalten, wenn die Kündigung zwei Monate vor
Ablauf der Karenz erklärt wird (`karenzende` = letzter Karenztag; zurückgerechnet wird vom Tag danach). Auch der Tag nach dem rechnerisch
letzten Tag ist stets `offen`: „zwei Monate vor Ablauf“ lässt sich bei Karenz bis 31. August auch als Erklärung am 1. Juli lesen
(Gegenlesart zum letzten Tag 30. Juni). Lesart für zurückgerechnete
Fristen: Fällt der letzte Tag auf einen freien Tag, ist nach dem vorangehenden Werktag bis zum Tag nach dem rechnerischen Ende `offen`.
`anschlussAnKarenz`: das Dienstverhältnis soll mit Wirksamkeit unmittelbar im Anschluss an eine Karenz nach dem (Oö.) MSchG, (Oö.) VKG
oder § 48 Abs 4 Z 1 enden. Verzichtet der Dienstgeber, gilt die Ausnahme auch bei späterer Erklärung. Vor dem 1. 1. 2015 `none`. -/
def karenzKuendigungOhneFrist (anschlussAnKarenz : Bool) (erklaert karenzende : Datum) (verzichtet : Bool) : Option Wertung :=
  if Datum.lt erklaert ⟨2015, 1, 1⟩ then none else some <|
    if !anschlussAnKarenz then .nein
    else if verzichtet then .ja
    else
      let letzter := Datum.toTag (monateZurueck karenzende.folgetag 2).vortag
      let e := Fristfunktion.rueckwaerts.ende argKalender letzter
      if Datum.toTag erklaert ≤ e.frueh then .ja
      else if Datum.toTag erklaert ≤ letzter + 1 then .offen else .nein

/-- § 54 Abs 2 bis 4: Freie Zeit je Woche in Minuten (mindestens). `stunden`/`vollzeit` ist das Beschäftigungsausmaß. Nur bei Kündigung
durch den Dienstgeber und auf Verlangen; kein Anspruch bei Pensionsanspruch samt Krankenversicherungs-Bescheinigung, außer bei
Gleitpension. `none` bei unmöglichem Beschäftigungsausmaß (`vollzeit = 0` oder mehr Stunden als Vollzeit). -/
def stellensucheMinuten (durchDienstgeber verlangt pensionsanspruch bescheinigung gleitpension : Bool) (stunden vollzeit : Nat) : Option Nat :=
  if vollzeit = 0 ∨ vollzeit < stunden then none
  else some <|
    if !durchDienstgeber || !verlangt then 0
    else if pensionsanspruch && bescheinigung && !gleitpension then 0
    else (8 * 60 * stunden + vollzeit - 1) / vollzeit

/-! ## § 55 Abs 3 und 4: Auflösung kraft Gesetzes -/

/-- § 55 Abs 3, § 84 Abs 3: Löst ein rechtskräftiges Urteil das Dienstverhältnis auf? `amtsverlust` (Z 1, § 27 StGB) und
`z2Fall` (Z 2, § 14 Abs 1 Z 4a Oö. LBG) sind die Frage, ob das Urteil bei einer Beamtin diese Folge hätte. `none`, wenn die
Entlassung schon vorher gewirkt hat (dann löst das Urteil nichts mehr auf). -/
def urteilLoestAuf (amtsverlust z2Fall tatNachInkrafttreten bereitsEntlassen : Bool) : Option Bool :=
  if bereitsEntlassen then none else some (amtsverlust || (z2Fall && tatNachInkrafttreten))

/-- Staatsangehörigkeiten, soweit § 55 Abs 4 sie unterscheidet. -/
structure Staat where
  /-- Österreichische Staatsbürgerschaft. -/
  at_ : Bool
  /-- Staatsangehörigkeit eines vom § 3 Abs 2 erfassten Landes (EWR, Gleichgestellte). -/
  erfasst : Bool

/-- § 55 Abs 4 Z 1 und 2: Löst der Verlust einer Staatsangehörigkeit das Dienstverhältnis auf? `verlorenAt`: die österreichische ging
verloren; sonst sagt `verlorenErfasst`, ob die verlorene die eines vom § 3 Abs 2 erfassten Landes war (der Verlust einer anderen löst nichts
auf). `rest` ist das, was danach bleibt. -/
def verlustLoestAuf (verlorenAt verlorenErfasst : Bool) (rest : Staat) (nachsichtVorher inlaenderArbeitsplatz neuerArbeitsplatzBinnenDreiMonaten : Bool) :
    Bool :=
  if verlorenAt then !(rest.erfasst || nachsichtVorher || (inlaenderArbeitsplatz && neuerArbeitsplatzBinnenDreiMonaten))
  else verlorenErfasst && !(rest.at_ || rest.erfasst || nachsichtVorher)

/-! ## § 51 Abs 5 bis 7: Verlängerung und Klagefristen -/

/-- § 51 Abs 5: Verlängerung über den 780. Lebensmonat hinaus. Vereinbart spätestens sechs Monate vor dem bisherigen Ende, um höchstens
zwölf Monate, aus wichtigem dienstlichem Interesse, längstens bis zum 840. Lebensmonat. Die neue Frist muss nach dem bisherigen Ende liegen.
Liegt das bisherige Ende vor dem Ende des 780. Lebensmonats, rechnet die Bestimmung nicht (`none`; das ist kein Fall einer Fortsetzung darüber hinaus). „Sechs Monate vor“ lässt sich vom Ende zurück
oder von der Vereinbarung vorwärts rechnen; wo nur die Vorwärtsrechnung reicht (Monatsende: Ende 28. Februar, Vereinbarung am 31. August),
ist es `offen`. Vereinbarungen vor dem 1. 8. 2021: `none`. Endet die Verlängerung genau am 70. Geburtstag, ist es `offen`: Der 840. Lebensmonat ist mit
dessen Beginn vollendet (§ 903 ABGB). -/
def verlaengerungZulaessig (geburt bisherEnde neuEnde vereinbartAm : Datum) (interesse : Wertung) : Option Wertung :=
  if Datum.lt vereinbartAm ⟨2021, 8, 1⟩ ∨ Datum.lt bisherEnde (geburt.plusMonate 780).vortag then none else some <|
    if Datum.le (vereinbartAm.plusMonate 6) bisherEnde && Datum.lt bisherEnde neuEnde && Datum.le neuEnde (bisherEnde.plusMonate 12)
        && Datum.le neuEnde (geburt.plusMonate 840) then
      if neuEnde = geburt.plusMonate 840 || !Datum.le vereinbartAm (monateZurueck bisherEnde 6) then
        (match interesse with | .nein => .nein | _ => .offen)
      else interesse
    else .nein

/-- § 51 Abs 6 und 7: letzter Tag der Klagefrist. Allgemein sechs Monate ab dem Zugang der Beendigungserklärung; die Unwirksamkeit einer
Entlassung binnen einem Monat nach dem Ende. `none` vor dem 1. 8. 2021. Nur für Ansprüche, die nicht erst später fällig werden
(Abs 6 Satz 2: sonst ab der Fälligkeit, hier nicht gerechnet). -/
def klageEnde (entlassungUnwirksam : Bool) (zugang beendigung : Datum) : Option Ende :=
  if Datum.lt zugang ⟨2021, 8, 1⟩ then none
  else some (if entlassungUnwirksam then monatsfrist beendigung 1 else monatsfrist zugang 6)

/-! ## Sätze -/

/-- Ausgewiesen (folgt aus der Definition von `grundAus`): Eine einzelne nicht erfüllte Ziffer schließt die Kündigung nie aus. -/
theorem ooeEnde_ziffer_nie_nein_allein (z : Ziffer) : grundAus z ≠ .nein := by
  unfold grundAus; split <;> decide

/-- Z 7 beidseitig: Wer mit dem Ende zehn Dienstjahre und das 50. Lebensjahr hat, kann nicht wegen Organisationsänderung gekündigt werden,
auch wenn sie notwendig ist; ein Tag beim Geburtsdatum macht den Unterschied. -/
theorem ooeEnde_ziffer7_genau :
    traegt (.z7 .ja ⟨1977, 6, 30⟩ ⟨2017, 7, 1⟩ ⟨2027, 6, 30⟩) = .nein ∧
    traegt (.z7 .ja ⟨1977, 7, 1⟩ ⟨2017, 7, 1⟩ ⟨2027, 6, 30⟩) = .offen ∧
    traegt (.z7 .ja ⟨1977, 7, 2⟩ ⟨2017, 7, 1⟩ ⟨2027, 6, 30⟩) = .ja ∧
    traegt (.z7 .ja ⟨1970, 1, 1⟩ ⟨2017, 7, 2⟩ ⟨2027, 6, 30⟩) = .ja ∧
    traegt (.z8 ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩) = .ja ∧ traegt (.z8 ⟨2027, 7, 1⟩ ⟨2027, 6, 30⟩) = .nein := by decide

/-- Ziffern 7 und 8 sind für Befristete nicht vereinbarbar, Z 5 und Z 4a zum Beispiel schon. -/
theorem ooeEnde_vereinbarbar_z7_z8 :
    vereinbarbar (.z7 .ja ⟨1980, 1, 1⟩ ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩) = false ∧ vereinbarbar (.z8 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩) = false ∧
    vereinbarbar (.z5 true) = true ∧ vereinbarbar (.z4a false .nein) = true := by decide

/-- Nur bestimmte Arbeit, höchstens sechs Monate: offen; bei Vertretung ja; ohne Vereinbarung nein. -/
theorem ooeEnde_bestimmte_arbeit_offen :
    befristetKuendbar ⟨2027, 1, 1⟩ ⟨false, true, false, true⟩ = some .offen ∧ befristetKuendbar ⟨2027, 1, 1⟩ ⟨true, false, false, true⟩ = some .ja ∧
    befristetKuendbar ⟨2021, 8, 1⟩ ⟨false, false, true, true⟩ = some .ja ∧ befristetKuendbar ⟨2027, 1, 1⟩ ⟨true, true, true, false⟩ = some .nein ∧
    befristetKuendbar ⟨2021, 7, 31⟩ ⟨true, false, false, true⟩ = none ∧
    bediensteteOhneGrund ⟨2027, 1, 1⟩ ⟨false, true, false, true⟩ = none ∧
    bediensteteOhneGrund ⟨2027, 1, 1⟩ ⟨true, false, false, true⟩ = some true ∧ bediensteteOhneGrund ⟨2027, 1, 1⟩ ⟨true, true, true, false⟩ = none ∧
    bediensteteOhneGrund ⟨2021, 7, 31⟩ ⟨true, false, false, true⟩ = none := by decide

/-- Die Tafel des § 51 Abs 3 an den vier entschiedenen und offenen Kombinationen und vor der Geltung. -/
theorem ooeEnde_entlassungFolge_tafel :
    entlassungFolge ⟨2027, 1, 1⟩ .ja .nein = some .entlassung ∧ entlassungFolge ⟨2027, 1, 1⟩ .nein .ja = some .alsKuendigung ∧
    entlassungFolge ⟨2027, 1, 1⟩ .nein .nein = some .unwirksam ∧ entlassungFolge ⟨2027, 1, 1⟩ .offen .ja = some .offen ∧
    entlassungFolge ⟨2021, 7, 31⟩ .ja .ja = none ∧ entlassungFolge ⟨2021, 8, 1⟩ .ja .ja = some .entlassung := by decide

/-- § 55 Abs 2 Z 1 und Z 5: beide Bedingungen nötig. -/
theorem ooeEnde_entlassungsziffern :
    traegtEntlassung (.z1 true false) = .nein ∧ traegtEntlassung (.z1 true true) = .ja ∧
    traegtEntlassung (.z5 .ja .nein true false) = .ja ∧ traegtEntlassung (.z5 .ja .ja true true) = .nein ∧
    traegtEntlassung (.z5 .ja .ja false false) = .nein ∧ traegtEntlassung (.z5 .offen .nein true false) = .offen := by decide

/-- Zugang am 31. März 2027 mit drei Monaten Frist: Ende am 30. Juni. Zugang am 1. April: erst am 31. Juli. -/
theorem ooeEnde_fristende_beispiele :
    fristende ⟨2027, 3, 31⟩ (.monate 3) = some (.am (Datum.toTag ⟨2027, 6, 30⟩)) ∧
    fristende ⟨2027, 4, 1⟩ (.monate 3) = some (.am (Datum.toTag ⟨2027, 7, 31⟩)) := by decide

/-- § 54 Abs 1a an der Grenze (Karenz bis 31. August 2027: letzter Tag 30. Juni, ein Mittwoch), mit Verzicht, und bei Karenz bis
31. Juli 2027 (letzter Tag 31. Mai, ein Montag) sowie bis 26. Februar 2027 (letzter Tag 26. Dezember 2026, ein Feiertag am Samstag). -/
theorem ooeEnde_karenz_grenzen :
    karenzKuendigungOhneFrist true ⟨2027, 6, 30⟩ ⟨2027, 8, 31⟩ false = some .ja ∧
    karenzKuendigungOhneFrist true ⟨2027, 7, 1⟩ ⟨2027, 8, 31⟩ false = some .offen ∧
    karenzKuendigungOhneFrist true ⟨2027, 7, 2⟩ ⟨2027, 8, 31⟩ false = some .nein ∧
    karenzKuendigungOhneFrist true ⟨2027, 8, 20⟩ ⟨2027, 8, 31⟩ true = some .ja ∧
    karenzKuendigungOhneFrist true ⟨2027, 5, 31⟩ ⟨2027, 7, 31⟩ false = some .ja ∧
    karenzKuendigungOhneFrist true ⟨2026, 12, 24⟩ ⟨2027, 2, 26⟩ false = some .ja ∧
    karenzKuendigungOhneFrist true ⟨2026, 12, 26⟩ ⟨2027, 2, 26⟩ false = some .offen ∧
    karenzKuendigungOhneFrist true ⟨2014, 12, 31⟩ ⟨2015, 8, 31⟩ true = none ∧
    karenzKuendigungOhneFrist false ⟨2027, 6, 1⟩ ⟨2027, 8, 31⟩ true = some .nein := by decide +kernel

/-- Vollzeit acht Stunden, halbe Stelle vier, und die Ausnahme des Abs 3 mit ihrer Rückausnahme. -/
theorem ooeEnde_stellensuche_beispiele :
    stellensucheMinuten true true false false false 40 40 = some 480 ∧ stellensucheMinuten true true false false false 20 40 = some 240 ∧
    stellensucheMinuten true true false false false 2 7 = some 138 ∧
    stellensucheMinuten true true true true false 40 40 = some 0 ∧ stellensucheMinuten true true true true true 40 40 = some 480 ∧
    stellensucheMinuten true true true false false 40 40 = some 480 ∧ stellensucheMinuten true false false false false 40 40 = some 0 ∧
    stellensucheMinuten false true false false false 40 40 = some 0 ∧ stellensucheMinuten true true false false false 41 40 = none ∧
    stellensucheMinuten true true false false false 0 0 = none := by decide

/-- § 55 Abs 3: Z 2 nur bei Tat nach dem Inkrafttreten; nach bereits gewirkter Entlassung bleibt nichts aufzulösen. -/
theorem ooeEnde_urteil_beispiele :
    urteilLoestAuf false true false false = some false ∧ urteilLoestAuf false true true false = some true ∧
    urteilLoestAuf true false false false = some true ∧ urteilLoestAuf true true true true = none ∧
    urteilLoestAuf false false true false = some false := by decide

/-- Wer die österreichische Staatsbürgerschaft verliert und daneben eine erfasste hat, bleibt; ohne sie nicht. -/
theorem ooeEnde_verlust_beispiele :
    verlustLoestAuf true false ⟨false, true⟩ false false false = false ∧ verlustLoestAuf true false ⟨false, false⟩ false false false = true ∧
    verlustLoestAuf true false ⟨false, false⟩ true false false = false ∧ verlustLoestAuf true false ⟨false, false⟩ false true true = false ∧
    verlustLoestAuf true false ⟨false, false⟩ false false true = true ∧ verlustLoestAuf false true ⟨false, false⟩ false false false = true ∧
    verlustLoestAuf false true ⟨true, false⟩ false false false = false ∧ verlustLoestAuf false false ⟨false, false⟩ false false false = false := by
  decide

/-- § 51 Abs 5: sechs Monate Vorlauf, höchstens zwölf Monate, höchstens 840 Lebensmonate. -/
theorem ooeEnde_verlaengerung_grenzen :
    verlaengerungZulaessig ⟨1958, 1, 15⟩ ⟨2027, 1, 15⟩ ⟨2028, 1, 15⟩ ⟨2026, 7, 15⟩ .ja = some .offen ∧
    verlaengerungZulaessig ⟨1962, 1, 15⟩ ⟨2027, 1, 15⟩ ⟨2028, 1, 15⟩ ⟨2026, 7, 15⟩ .ja = some .ja ∧
    verlaengerungZulaessig ⟨1962, 1, 15⟩ ⟨2027, 1, 15⟩ ⟨2028, 1, 15⟩ ⟨2026, 7, 16⟩ .ja = some .nein ∧
    verlaengerungZulaessig ⟨1962, 1, 15⟩ ⟨2027, 1, 15⟩ ⟨2028, 1, 16⟩ ⟨2026, 7, 15⟩ .ja = some .nein ∧
    verlaengerungZulaessig ⟨1958, 1, 16⟩ ⟨2027, 1, 15⟩ ⟨2028, 1, 15⟩ ⟨2026, 7, 15⟩ .ja = some .ja ∧
    verlaengerungZulaessig ⟨1957, 12, 15⟩ ⟨2027, 1, 15⟩ ⟨2028, 1, 15⟩ ⟨2026, 7, 15⟩ .ja = some .nein ∧
    verlaengerungZulaessig ⟨1962, 1, 15⟩ ⟨2027, 1, 15⟩ ⟨2028, 1, 15⟩ ⟨2021, 7, 31⟩ .ja = none ∧
    verlaengerungZulaessig ⟨1962, 1, 15⟩ ⟨2027, 2, 28⟩ ⟨2028, 2, 28⟩ ⟨2026, 8, 28⟩ .ja = some .ja ∧
    verlaengerungZulaessig ⟨1962, 1, 15⟩ ⟨2027, 2, 28⟩ ⟨2028, 2, 28⟩ ⟨2026, 8, 31⟩ .ja = some .offen ∧
    verlaengerungZulaessig ⟨1962, 1, 15⟩ ⟨2027, 2, 28⟩ ⟨2028, 2, 28⟩ ⟨2026, 8, 31⟩ .nein = some .nein ∧
    verlaengerungZulaessig ⟨1962, 1, 15⟩ ⟨2027, 2, 28⟩ ⟨2028, 2, 28⟩ ⟨2026, 8, 31⟩ .offen = some .offen ∧
    verlaengerungZulaessig ⟨1962, 1, 15⟩ ⟨2027, 1, 15⟩ ⟨2027, 1, 15⟩ ⟨2026, 7, 15⟩ .ja = some .nein ∧
    verlaengerungZulaessig ⟨1962, 1, 16⟩ ⟨2027, 1, 15⟩ ⟨2028, 1, 15⟩ ⟨2026, 7, 15⟩ .ja = some .ja ∧
    verlaengerungZulaessig ⟨1962, 1, 17⟩ ⟨2027, 1, 15⟩ ⟨2028, 1, 15⟩ ⟨2026, 7, 15⟩ .ja = none := by decide

/-- § 51 Abs 6 und 7: Fristenden; das Ende am Sonntag, dem 7. März 2027, rückt auf Montag, den 8. März. -/
theorem ooeEnde_klage_beispiele :
    klageEnde false ⟨2026, 9, 7⟩ ⟨2026, 10, 31⟩ = some (.am (Datum.toTag ⟨2027, 3, 8⟩)) ∧
    klageEnde true ⟨2027, 1, 4⟩ ⟨2027, 2, 7⟩ = some (.am (Datum.toTag ⟨2027, 3, 8⟩)) ∧
    klageEnde false ⟨2021, 7, 31⟩ ⟨2021, 8, 31⟩ = none := by decide +kernel

end AustrianLawLean.OoeLVBG.Beendigung

import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Erste Hilfe durch die Polizei bei Gefahr (§§ 19, 32, 34 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 26. Dezember 2026. § 19 (`NOR12063321`) und § 34 (`NOR12063336`) in Kraft ab 1. Mai 1993,
§ 32 (`NOR40185354`) in Kraft ab 1. August 2016.

* **Die Polizei muss helfen,** wenn Leben, Gesundheit, Freiheit oder Eigentum gerade in Gefahr sind, auch wenn eigentlich Rettung, Feuerwehr oder eine andere Behörde zuständig ist.
* **Nur vorläufig:** Die Pflicht endet, sobald Rettung, Feuerwehr oder die zuständige Behörde einschreitet oder der Gefährdete die Hilfe ablehnt.
* **Türen aufbrechen:** Die Polizei darf in fremde Rechte eingreifen, wenn der drohende Schaden offenkundig und erheblich größer ist.
* **Fragen:** Sie darf Zeugen um Auskunft fragen, darf die Antwort aber nicht erzwingen.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 19, 32 und 34 SPG; zu §§ 32 und 34 gab es keinen Rechtssatz, der die Bestimmung auslegt.

* **VwGH Ra 2019/01/0476** (`ECLI:AT:VWGH:2020:RA2019010476.L02`): Ob eine Gefährdung vorlag, wird aus der Sicht »zum Zeitpunkt des Einschreitens« beurteilt.
* **VwGH Ra 2019/01/0476** (`ECLI:AT:VWGH:2020:RA2019010476.L01`): Die Polizei hilft nur »SUBSIDIÄR im Rahmen verwaltungspolizeilicher Gefahrenabwehr«.
* **VwGH Ra 2015/01/0179** (`ECLI:AT:VWGH:2016:RA2015010179.L01`): Auch »die Möglichkeit einer bevorstehenden Selbstgefährdung« kann die Hilfspflicht auslösen.
* **VwGH 2000/01/0210** (Dokumentnummer `JWR_2000010210_20020709X01`): Wer einen möglichen Selbstmord abklärt oder abwendet, handelt nach § 19.
* VfGH V119/2024 und G105/2023 ua nennen § 32, legen ihn aber nicht aus.

## Befunde

* **Hilfe abgelehnt** (`spg_hilfe_endet`): Wer weitere Hilfe ablehnt, dem gegenüber endet die Pflicht, auch wenn die Gefahr weiterbesteht.
* **Schon der Verdacht verpflichtet** (`spg_hilfe_schritte`): Zuerst muss die Polizei nachsehen, ob wirklich eine Gefahr besteht. Erst dann muss sie eingreifen.
* **Eingriff beim Verursacher** (`spg_hilfe_eingriff`): Wer die Gefahr zu verantworten hat, muss den Eingriff auch dann hinnehmen, wenn der drohende Schaden nicht erheblich größer ist. Verhältnismäßig muss er trotzdem sein.
* **Auskunft ohne Zwang** (`spg_auskunft`): Die Polizei darf fragen. Zwang ist in jedem Fall unzulässig.

## Auslegung

* **Ablehnung der Hilfe:** Wann ein Mensch wirksam ablehnt, etwa ein Kind oder jemand in einer psychischen Krise, regelt § 19 nicht. Das ist Eingabe. Für psychisch kranke Menschen siehe `UbG.Polizei`.
* **Lebensgefährliche Eingriffe:** Der Satz, dass sie nur zur Rettung von Leben zulässig sind, steht in § 32 Abs 2 bei den Eingriffen gegen den Verantwortlichen. Das Modell wendet ihn auch bei Unbeteiligten an (Abs 1).
  Die Erläuterungen (RV 148 BlgNR XVIII. GP, zu § 33 des Entwurfs) verlangen dort ‚ein verschärftes Verhältnismäßigkeitskalkül‘, der Schutz kann also nicht schwächer sein. Ausdrücklich steht das nicht im Gesetz.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder.

## Nicht modelliert

* @nicht-modelliert p19/abs2/z1: siehe `SPG.Gefahrenabwehr`; bei einer allgemeinen Gefahr geht es nach den Regeln über die öffentliche Sicherheit weiter.
* Ob eine Gefährdung besteht, wie groß der Schaden wäre und ob der Eingriff verhältnismäßig ist, sind Eingaben.
* Ersatz für Sachen, die die Polizei dabei benützt (§ 92 Z 2 SPG); siehe `SPG.Kostenersatz`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 32, 34 SPG, VwGH Ra 2019/01/0476, Ra 2015/01/0179, 2000/01/0210 | `spg_hilfe`, `spg_hilfe_endet`, `spg_hilfe_schritte`, `spg_hilfe_eingriff`, `spg_auskunft`

namespace AustrianLawLean.SPG.Hilfeleistung

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Wer für die Abwehr der Gefahr eigentlich zuständig ist. -/
inductive Abwehr where
  | verwaltungsbehoerde
  | rettungswesen
  | feuerpolizei
  /-- Etwas anderes, etwa ein Streit, den nur ein Zivilgericht entscheidet. -/
  | andere
  deriving DecidableEq, Repr

structure Lage where
  /-- Leben, Gesundheit, Freiheit oder Eigentum sind gefährdet, oder das steht unmittelbar bevor. -/
  gefaehrdet : Wertung
  abwehr : Abwehr
  /-- Der Gefährdete lehnt weitere Hilfe ab. -/
  lehntAb : Wertung
  /-- Die zuständige Behörde, die Rettung oder die Feuerwehr ist eingeschritten. -/
  andereEingeschritten : Bool
  deriving DecidableEq, Repr

/-- § 19 Abs 1, 3 und 4: Muss die Polizei diesem Menschen erste Hilfe leisten?
    * @key p19/abs1/satz1
    * @key p19/abs1/z1
    * @key p19/abs1/z2
    * @key p19/abs3/satz1
    * @key p19/abs3/z1
    * @key p19/abs3/z2
    * @key p19/abs4 -/
def Lage.hilfspflicht (l : Lage) : Wertung :=
  und l.gefaehrdet (und (ofBool (l.abwehr != .andere)) (und (nicht l.lehntAb) (ofBool (!l.andereEingeschritten))))

inductive Schritt where
  /-- Feststellen, ob wirklich eine Gefahr besteht. -/
  | nachsehen
  /-- Gefahrenquelle finden und für Hilfe sorgen, die nicht warten kann. -/
  | helfen
  /-- Zuständige Behörde, Rettung oder Feuerwehr verständigen. -/
  | verstaendigen
  deriving DecidableEq, Repr

/-- § 19 Abs 2: Was muss die Polizei tun? `verdacht`: Es gibt Grund zur Annahme einer Gefährdung.
    * @key p19/abs2/satz1
    * @key p19/abs2/satz2
    * @key p19/abs2/satz3
    * @key p19/abs2/z2 -/
def Lage.muss (l : Lage) (verdacht : Wertung) : Schritt → Wertung
  | .nachsehen => und verdacht (ofBool (l.abwehr != .andere))
  | .helfen => l.hilfspflicht
  | .verstaendigen => und l.gefaehrdet (ofBool (l.abwehr != .andere && !l.andereEingeschritten))

/-- § 32 Abs 1 und 2: Eingriff in ein fremdes Recht, um zu helfen. -/
structure Eingriff where
  hilfspflicht : Wertung
  /-- Der Eingriff ist zur Hilfe erforderlich. -/
  erforderlich : Wertung
  /-- Verhältnismäßig nach § 29; siehe `SPG.Verhaeltnismaessigkeit`. -/
  verhaeltnismaessig : Wertung
  /-- Der drohende Schaden übersteigt den Eingriff offenkundig und erheblich. -/
  schadenUeberwiegt : Wertung
  /-- Der Eingriff trifft den, der die Gefahr zu verantworten hat. -/
  beimVerantwortlichen : Wertung
  lebensgefaehrdend : Bool
  /-- Es geht um die Rettung von Menschenleben. -/
  rettetLeben : Wertung
  deriving DecidableEq, Repr

/-- § 32: Darf die Polizei eingreifen? Ein Fall ist der Eingriff bei wem auch immer (Abs 1), der andere der beim Verantwortlichen (Abs 2).
    * @key p32/abs1
    * @key p32/abs2/satz1
    * @key p32/abs2/satz2 -/
def Eingriff.erlaubt (e : Eingriff) : Wertung :=
  let leben := if e.lebensgefaehrdend then e.rettetLeben else ja
  und (und e.hilfspflicht (und e.erforderlich e.verhaeltnismaessig))
    (und leben (oder e.schadenUeberwiegt e.beimVerantwortlichen))

/-- Was die Polizei gegenüber jemandem tut, der etwas wissen könnte. -/
inductive Mittel where
  | fragen
  | zwang
  deriving DecidableEq, Repr

/-- § 34: Darf die Polizei nach der Gefahr fragen, darf sie die Antwort erzwingen? `hinweiseMoeglich`: Der Mensch könnte sachdienliche Hinweise geben.
    * @key p34/t1/satz1
    * @key p34/t1/satz2 -/
def auskunft (hilfeleistungsfall hinweiseMoeglich : Wertung) : Mittel → Wertung
  | .fragen => und hilfeleistungsfall hinweiseMoeglich
  | .zwang => nein

/-- Beispiel: jemand liegt verletzt in der Wohnung, die Rettung ist noch nicht da. -/
def beispielVerletzter : Lage := ⟨ja, .rettungswesen, nein, false⟩

/-- Befund: Bei Gefahr muss die Polizei helfen, ob Rettung, Feuerpolizei oder eine Behörde zuständig wäre. In anderen Sachen nicht. -/
theorem spg_hilfe :
    beispielVerletzter.hilfspflicht = ja ∧ { beispielVerletzter with abwehr := .feuerpolizei }.hilfspflicht = ja ∧
    { beispielVerletzter with abwehr := .verwaltungsbehoerde }.hilfspflicht = ja ∧ { beispielVerletzter with abwehr := .andere }.hilfspflicht = nein ∧
    { beispielVerletzter with gefaehrdet := nein }.hilfspflicht = nein ∧ { beispielVerletzter with gefaehrdet := offen }.hilfspflicht = offen := by
  decide

/-- Befund: Die Pflicht endet, wenn der Gefährdete ablehnt oder die Rettung übernimmt. Ist unklar, ob er wirksam ablehnt, bleibt es offen. -/
theorem spg_hilfe_endet :
    { beispielVerletzter with lehntAb := ja }.hilfspflicht = nein ∧ { beispielVerletzter with andereEingeschritten := true }.hilfspflicht = nein ∧
    { beispielVerletzter with lehntAb := offen }.hilfspflicht = offen := by
  decide

/-- Befund: Bei bloßem Verdacht muss die Polizei nachsehen, noch nicht helfen. Besteht die Gefahr, muss sie helfen und die Zuständigen verständigen, Letzteres auch, wenn der Gefährdete ablehnt. -/
theorem spg_hilfe_schritte :
    let l := beispielVerletzter
    { l with gefaehrdet := offen }.muss ja .nachsehen = ja ∧ { l with gefaehrdet := offen }.muss ja .helfen = offen ∧
    l.muss nein .nachsehen = nein ∧ { l with abwehr := .andere }.muss ja .nachsehen = nein ∧ l.muss ja .helfen = ja ∧
    l.muss ja .verstaendigen = ja ∧ { l with lehntAb := ja }.muss ja .verstaendigen = ja ∧ { l with andereEingeschritten := true }.muss ja .verstaendigen = nein ∧
    { l with abwehr := .andere }.muss ja .verstaendigen = nein ∧ { l with gefaehrdet := nein }.muss ja .verstaendigen = nein := by
  decide

/-- Befund: Die Tür des Verletzten darf aufgebrochen werden. Bei Unbeteiligten muss der drohende Schaden erheblich größer sein, beim Verantwortlichen nicht. Lebensgefährlich nur, um Leben zu retten; bei Unbeteiligten ist das Auslegung nach den Erläuterungen. -/
theorem spg_hilfe_eingriff :
    let e : Eingriff := ⟨ja, ja, ja, ja, nein, false, nein⟩
    e.erlaubt = ja ∧ { e with schadenUeberwiegt := nein }.erlaubt = nein ∧ { e with schadenUeberwiegt := nein, beimVerantwortlichen := ja }.erlaubt = ja ∧
    { e with schadenUeberwiegt := nein, beimVerantwortlichen := ja, verhaeltnismaessig := nein }.erlaubt = nein ∧ { e with erforderlich := nein }.erlaubt = nein ∧
    { e with hilfspflicht := nein }.erlaubt = nein ∧ { e with lebensgefaehrdend := true }.erlaubt = nein ∧ { e with lebensgefaehrdend := true, rettetLeben := ja }.erlaubt = ja ∧
    { e with schadenUeberwiegt := nein, beimVerantwortlichen := ja, lebensgefaehrdend := true }.erlaubt = nein ∧
    { e with schadenUeberwiegt := nein, beimVerantwortlichen := ja, lebensgefaehrdend := true, rettetLeben := ja }.erlaubt = ja := by
  decide

/-- Befund: Fragen darf die Polizei, wenn der Mensch etwas wissen könnte. Erzwingen darf sie die Antwort nie. -/
theorem spg_auskunft :
    auskunft ja ja .fragen = ja ∧ auskunft ja nein .fragen = nein ∧ auskunft nein ja .fragen = nein ∧ ∀ a b, auskunft a b .zwang = nein := by
  refine ⟨by decide, by decide, by decide, fun _ _ => rfl⟩

end AustrianLawLean.SPG.Hilfeleistung

import AustrianLawLean.ABGB.TestamentWiderruf
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Widerruf durch Zerstören der Urkunde: Aufhebungswille, Irrtum, fremde Hand (§§ 570, 572, 721, 722 ABGB)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. ABGB (Gesetzesnummer `10001622`) § 570 (`NOR40172849`),
§ 572 (`NOR40172851`), § 718 (`NOR40172945`), § 721 (`NOR40172947`), § 722 (`NOR40172948`), § 1503 (`NOR40279769`).

`TestamentWiderruf.folgeZerstoerung` folgt nur dem Wortlaut („zerstört … widerruft sie“). Dieses Modul legt
darüber die Voraussetzungen, die der OGH verlangt. Es ändert die Definitionen dort nicht.

Zitate:
* **§ 570 ABGB:** „Ein wesentlicher Irrtum des Verstorbenen macht die Anordnung ungültig. Der Irrtum ist
  insbesondere wesentlich, wenn der Verstorbene die bedachte Person oder die zugewendete Sache verfehlt hat.“
* **§ 572 ABGB:** „Auch wenn sich der vom Verstorbenen angegebene Beweggrund als falsch herausstellt, bleibt
  die Verfügung gültig, es sei denn, dass sein Wille einzig und allein auf diesem irrigen Beweggrund beruht
  hat.“
* **§ 718 ABGB:** „Der Widerruf kann nur im Zustand der Testierfähigkeit gültig erfolgen.“
* **§ 721 ABGB:** „Wer seine letztwillige Verfügung zerstört, etwa indem er sie zerreißt, zerschneidet,
  verbrennt oder die Unterschrift oder den ganzen Inhalt durchstreicht, widerruft sie. Wenn von mehreren
  gleichlautenden Urkunden nur eine zerstört wird, so ist daraus im Zweifel nicht auf einen Widerruf der
  letztwilligen Verfügung zu schließen.“
* **§ 722 ABGB:** „Wenn die Urkunde nur zufällig zerstört wird oder verloren geht, bleibt der letzte Wille
  wirksam, sofern der Zufall oder Verlust und der Inhalt der Urkunde bewiesen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 570, 572, 718, 721 und 722 in der Fassung des ErbRÄG 2015 sind nach § 1503 Abs 7 Z 1 und 2 ABGB (`NOR40279769`) anzuwenden, wenn der
Verstorbene nach dem 31. Dezember 2016 verstorben ist, gleich wann die Urkunde vernichtet wurde. Für frühere Todesfälle gelten andere Fassungen (§ 721
zählte nur Durchschneiden der Unterschrift, Durchstreichen und Auslöschen auf); `folgeAm` gibt dort `none`.

## Rechtsprechung

Abfragen `ris.py judikatur "ABGB §721"` (12 Treffer), `"ABGB §722"` und `"ABGB §717"`, jeweils `--gericht Justiz --text`, und die
Entscheidungen 2 Ob 111/26a, 2 Ob 19/19m und 5 Ob 785/81 im Volltext, alle am 24. Dezember 2026.

* **OGH 2 Ob 19/19m** (25. 7. 2019, `ECLI:AT:OGH0002:2021:E125836`): § 722 idF ErbRÄG 2015 weicht vom früheren § 722 nur sprachlich ab, »sodass dazu
  auf die bisherige Rechtsprechung zurückgegriffen werden kann«. Das trägt die Verwendung der älteren Rechtssätze zu § 722.
* **OGH 5 Ob 785/81** (26. 1. 1982, `ECLI:AT:OGH0002:1982:0050OB00785.81.0126.000`, zur früheren Fassung): »Kein schlüssiger Widerruf des Testamentes liegt
  vor, wenn die Testamentsurkunde ohne Wissen und Willen des Erblassers - sei es ohne Widerrufsabsicht, etwa irrtümlich, durch ihn selbst, sei es
  durch Dritte«. Entschieden war die Beweislast für das verschwundene Testament; der Satz steht in der Begründung.

* **OGH RS0012774** (`ECLI:AT:OGH0002:1981:RS0012774`): »Um einen konkludenten Widerruf einer letztwilligen Verfügung annehmen zu können,
  muss die Handlung des Erblassers einen unzweideutigen Schluss darauf zulassen, dass er die früher errichtete Anordnung außer Kraft setzen will.«
  Im Modell: `aufhebungswille`.
* **OGH RS0153228** (`ECLI:AT:OGH0002:2026:RS0153228`, 2 Ob 111/26a, 15. 9. 2026): »Die Regeln über den Irrtum (§§ 570 bis 572 ABGB) sind auch auf den
  Widerruf einer letztwilligen Verfügung anzuwenden.« Im Modell: `wesentlicherIrrtum`, `motivirrtumEinzigerGrund`.
* **OGH 2 Ob 111/26a** (15. 9. 2026, `ECLI:AT:OGH0002:2026:0020OB00111.26A.0915.000`): Ein Dritter, der im ausdrücklichen Auftrag und ohne eigenes
  Ermessen vernichtet, widerruft für den Verfügenden (mit Hinweis auf 4 Ob 17/06p); sonst ist die Vernichtung durch einen Dritten kein Widerruf.
  Im Anlassfall ließ der Erblasser das Testament 2011 vernichten, weil er das Testament 2018 für formgültig hielt; der Widerruf war unwirksam, der Inhalt
  stand durch eine Kopie fest (`fall_2ob111`). Sachverhalt hier gekürzt.
* **OGH RS0012801** (`ECLI:AT:OGH0002:1960:RS0012801`): »Eine zufällige Vernichtung iS des § 722 ABGB liegt dann vor, wenn das Abhandenkommen oder die
  Beseitigung der Urkunde nicht mit Wissen und Willen des Erblassers geschehen ist.«
* **OGH RS0012793** (`ECLI:AT:OGH0002:1950:RS0012793`): »Stützt sich der Kläger in einem Erbrechtsstreit auf eine Testamentsfotokopie und ist er nicht in
  der Lage das Original vorzulegen, so muss er beweisen, dass das Testament nur zufällig und ohne Kenntnis des Erblassers in Verlust geraten ist.«
* **OGH RS0012797** (`ECLI:AT:OGH0002:1983:RS0012797`): »Wer sich auf ein in Verlust geratenes Testament beruft, muss nicht nur dessen Inhalt nachweisen,
  sondern auch den Umstand, dass der Verlust oder die Vernichtung des Testaments auf einem Zufall beruht und nicht auf den Willen des Erblassers
  zurückzuführen ist.« Im Modell: `Hand.ungeklaert` und `inhaltBewiesen`.
* **OGH RS0099181** (`ECLI:AT:OGH0002:1981:RS0099181`): »Die Ansicht, daß eine vom Erblasser in einem nicht testierfähigen Zustand veranlaßte Vernichtung
  des Testamentes als zufällig im Sinne des § 722 ABGB anzusehen ist, widerspricht nicht dem Gesetz.« Im Modell: ohne Testierfähigkeit kein Widerruf,
  es kommt auf den Inhaltsbeweis an (`ohne_testierfaehigkeit_bleibt`).
* **OGH RS0120603** (`ECLI:AT:OGH0002:2006:RS0120603`): »Trotz Vernichtung nur eines von zwei Originalen ist auf einen Widerruf des Testaments zu schließen,
  wenn der Wille des Erblassers klar auf die Vernichtung des Testaments gerichtet war und die Vernichtung des zweiten Originals nur aus einem Irrtum
  unterblieben ist (hier: Vernichtung einer für das zweite Original gehaltenen Kopie).« Im Modell: `willeKlarAufVernichtung`, `zweitesNurAusIrrtumErhalten`.

## Spannungen

### Zerstören allein genügt für den Widerruf nicht
**Art:** Einschränkung

**Wortlaut:** § 721 Satz 1 ABGB „Wer seine letztwillige Verfügung zerstört, etwa indem er sie zerreißt, zerschneidet, verbrennt oder die Unterschrift oder
den ganzen Inhalt durchstreicht, widerruft sie.“ (`NOR40172947`). § 722 ABGB „Wenn die Urkunde nur zufällig zerstört wird oder verloren geht, bleibt
der letzte Wille wirksam, sofern der Zufall oder Verlust und der Inhalt der Urkunde bewiesen werden.“ (`NOR40172948`)

**Rechtsprechung:** OGH RS0012774 (`ECLI:AT:OGH0002:1981:RS0012774`): »Um einen konkludenten Widerruf einer letztwilligen Verfügung annehmen zu können,
muss die Handlung des Erblassers einen unzweideutigen Schluss darauf zulassen, dass er die früher errichtete Anordnung außer Kraft setzen will.«

**Modell:** Für das bloße Versehen sagt schon § 722, dass der letzte Wille (bei Beweis) wirksam bleibt. Die Spannung besteht beim absichtlichen
Zerreißen ohne Aufhebungswillen oder unter beachtlichem Irrtum: Dieses Modul verlangt den Aufhebungswillen (`ohne_aufhebungswille_nie_widerrufen`),
`TestamentWiderruf.folgeZerstoerung` folgt dem Wortlaut; den Unterschied an einem Beispiel zeigt `zerstoerung_wortlaut_zu_weit`.

## Befunde

* **§ 721 Satz 1 allein reicht weiter als die Rechtsprechung (`zerstoerung_wortlaut_zu_weit`):** Wer sein einziges Testament selbst vernichtet, widerruft es
  im Modell nur, wenn er testierfähig ist, aufheben will und sich nicht beachtlich irrt (`widerrufW_ja_gdw`, für alle Eingaben).
* **Ein Ausnahmefall geht umgekehrt (`zweites_original_aus_irrtum`):** Bleibt von zwei Originalen eines nur aus Irrtum erhalten und war der Wille klar auf die
  Vernichtung gerichtet, ist widerrufen, obwohl § 721 Satz 2 im Zweifel dagegen spricht.
* **Nach dem Irrtum lebt das vernichtete Testament weiter, wenn sein Inhalt feststeht (`fall_2ob111`).**

**Annahmen (Lesarten):**
* Ein beachtlicher Irrtum liegt vor, wenn ein wesentlicher Irrtum (§ 570) oder ein Motivirrtum nach § 572 vorliegt. Ob der Motivirrtum der einzige Grund war,
  ist als Ganzes eine Wertung (`motivirrtumEinzigerGrund`).
* Der Inhaltsbeweis wird auch dort verlangt, wo nicht ein Zufall, sondern ein Irrtum oder der fehlende Wille den Widerruf hindert (Anwendung der Wertung des
  § 722; 2 Ob 111/26a führt den Inhalt über eine Kopie).
* Eine Vernichtung durch einen Dritten mit eigenem Ermessen, aber mit Wissen und Willen des Verfügenden, ist nach 2 Ob 111/26a kein Widerruf, nach RS0012801
  aber auch nicht zufällig. Ob die Verfügung dann nach § 722 weiter gilt, lässt das Modell offen (`Folge.offen`).
* Ist nicht geklärt, wer die einzige Urkunde vernichtet hat, ist der Zufall nicht bewiesen; wer sich auf sie beruft, trägt die Beweislast (RS0012797):
  `beweisFehlt`, ohne Rücksicht auf Willen und Irrtum. Steht trotz ungeklärter Hand fest, dass die Vernichtung nicht auf den
  Willen des Verfügenden zurückgeht (etwa weil er seither durchgehend testierunfähig war, RS0099181), ist der Zufall im Sinn
  von RS0012801 bewiesen; dann ist `Hand.ohneWillen` einzugeben, nicht `Hand.ungeklaert`.
* `offen` beim Willen, etwa bei selbst vernichteter Urkunde, heißt: noch zu würdigen. Gelingt dem, der sich auf die Urkunde beruft, der Beweis
  des Zufalls nicht (RS0012797), ist `.nein` beim Aufhebungswillen nicht gemeint: Das hieße, das Fehlen des Willens stehe fest. Für diese
  Beweislastlage ist `.ja` einzugeben; das Ergebnis `widerrufen` heißt dann nur, dass sich die Verfügung nicht durchsetzen lässt.
* Sind von drei oder mehr gleichlautenden Urkunden zwei oder mehr, aber nicht alle vernichtet (`Urkunden.mehrereNichtAlle`), spricht § 721
  Satz 2 nicht davon: Ohne andere Umstände (`weitereUmstaende`) ist der Widerruf offen.
* „Im Zweifel“ nach § 721 Satz 2: Neben dem Fall RS0120603 steht die Wertung `weitereUmstaende` für andere Umstände, die den Zweifel beseitigen.
* § 572 spricht vom angegebenen Beweggrund; verlangt wird die Angabe nicht (2 Ob 111/26a, siehe die Spannung in `ABGB.LetzterWilleIrrtum`).

## Nicht modelliert

* Der Verfügende erfährt erst später vom Verlust der Urkunde (RS0012793 verlangt auch Verlust ohne Kenntnis): keine eigene Eingabe.
* § 719 (ausdrücklicher Widerruf), § 723 (Wiederaufleben, siehe `TestamentWiderruf`), § 724.
* Der Irrtum beim ausdrücklichen Widerruf, § 571, die Beweislast für den Irrtum und die Verjährung.
* Die Abschrift- und Durchschriftfälle (RS0012461, RS0012787, RS0012788) und die teilweise Vernichtung (RS0012510).
* Mündliche Verfügungen: Sie können nicht konkludent widerrufen werden (RS0012785); das Modul setzt eine schriftliche Urkunde
  voraus. Ebenso nicht das Schicksal von Nachträgen (RS0015353).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 570, 572, 718, 721, 722 ABGB, OGH 2 Ob 111/26a, RS0012774, RS0153228, RS0120603 | `widerrufW_ja_gdw`, `ohne_aufhebungswille_nie_widerrufen`, `zerstoerungsfolge_monoton`, `zerstoerung_wortlaut_zu_weit`

namespace AustrianLawLean.ABGB.TestamentZerstoerung

open Grundlagen.Wertung (Wertung)
open Grundlagen.WertungSchnittstelle

/-- Wer die Urkunde vernichtet hat (§ 721; 2 Ob 111/26a). -/
inductive Hand where
  /-- Der Verfügende selbst. -/
  | selbst
  /-- Ein Dritter im ausdrücklichen Auftrag, ohne eigenes Ermessen („Werkzeug“). -/
  | werkzeug
  /-- Zufall, Verlust oder ein Dritter ohne Wissen und Willen des Verfügenden (RS0012801). -/
  | ohneWillen
  /-- Ein Dritter mit eigenem Ermessen, aber mit Wissen und Willen des Verfügenden. -/
  | dritterMitErmessen
  /-- Nicht geklärt, weder wer vernichtet hat noch ob es auf den Willen des Verfügenden zurückgeht. Steht fest, dass es
      nicht darauf zurückgeht, ist `ohneWillen` anzugeben. -/
  | ungeklaert
  deriving DecidableEq, Repr

/-- Welche Urkunden betroffen sind (§ 721 Satz 2). -/
inductive Urkunden where
  /-- Es gibt nur eine Urkunde, oder alle gleichlautenden sind vernichtet. -/
  | alle
  /-- Von mehreren gleichlautenden Urkunden wurde nur eine vernichtet. -/
  | nurEine
  /-- Zwei oder mehr, aber nicht alle gleichlautenden Urkunden sind vernichtet. -/
  | mehrereNichtAlle
  deriving DecidableEq, Repr

/-- Die Lage nach der Vernichtung. Alle Felder sind anzugeben. -/
structure Vernichtung where
  hand : Hand
  urkunden : Urkunden
  /-- § 718. -/
  testierfaehig : Wertung
  /-- RS0012774: Die Handlung lässt unzweideutig den Willen erkennen, die Verfügung aufzuheben. -/
  aufhebungswille : Wertung
  /-- § 570 iVm RS0153228. -/
  wesentlicherIrrtum : Wertung
  /-- § 572 iVm RS0153228: Der Wille beruhte einzig und allein auf einem irrigen Beweggrund. -/
  motivirrtumEinzigerGrund : Wertung
  /-- RS0120603, nur bei `Urkunden.nurEine` von Bedeutung. -/
  willeKlarAufVernichtung : Wertung
  /-- RS0120603, nur bei `Urkunden.nurEine` von Bedeutung. -/
  zweitesNurAusIrrtumErhalten : Wertung
  /-- § 721 Satz 2, nur von Bedeutung, wenn nicht alle Urkunden vernichtet sind: Andere Umstände als der Fall
      RS0120603 beseitigen den Zweifel am Widerruf. -/
  weitereUmstaende : Wertung
  /-- § 722, RS0012797: Der Inhalt der Urkunde ist bewiesen. -/
  inhaltBewiesen : Wertung
  deriving DecidableEq, Repr

/-- § 721 Satz 1 mit 2 Ob 111/26a: Ist die Handlung dem Verfügenden zuzurechnen? -/
def zurechnung : Hand → Wertung
  | .selbst => .ja
  | .werkzeug => .ja
  | .ohneWillen => .nein
  | .dritterMitErmessen => .nein
  | .ungeklaert => .offen

/-- § 718, RS0012774, §§ 570, 572: die persönlichen Voraussetzungen des Widerrufs. -/
def wille (v : Vernichtung) : Wertung :=
  v.testierfaehig.und (v.aufhebungswille.und (v.wesentlicherIrrtum.oder v.motivirrtumEinzigerGrund).nicht)

/-- § 721 Satz 2 („im Zweifel“) mit RS0120603: Trägt die Zahl der vernichteten Urkunden den Widerruf? -/
def umfang (v : Vernichtung) : Wertung :=
  match v.urkunden with
  | .alle => .ja
  | .nurEine => (v.willeKlarAufVernichtung.und v.zweitesNurAusIrrtumErhalten).oder v.weitereUmstaende
  | .mehrereNichtAlle => v.weitereUmstaende.oder .offen

/-- Ist die Verfügung durch die Vernichtung widerrufen? -/
def widerrufW (v : Vernichtung) : Wertung :=
  (zurechnung v.hand).und ((wille v).und (umfang v))

/-- Ergebnis mit Grund. -/
inductive Folge where
  /-- Stillschweigend widerrufen (§ 721 Satz 1). -/
  | widerrufen
  /-- Kein Widerruf, eine gleichlautende Urkunde besteht noch: sei es, weil der Zweifel des § 721 Satz 2 bleibt, sei es,
      weil eine andere Voraussetzung des Widerrufs fehlt. -/
  | imZweifelKeinWiderruf
  /-- Nicht widerrufen, der Inhalt ist bewiesen: Die Verfügung gilt weiter. -/
  | bleibtWirksam
  /-- Inhalt oder Zufall nicht bewiesen: Die Verfügung lässt sich nicht durchsetzen (§ 722, RS0012797). -/
  | beweisFehlt
  /-- Das Modell entscheidet nicht. Das kann auch heißen, dass nur der Grund offen ist: ob widerrufen wurde oder der
      Beweis fehlt, in beiden Fällen lässt sich aus der Urkunde nichts ableiten. -/
  | offen
  deriving DecidableEq, Repr

/-- §§ 721, 722 ABGB mit der Rechtsprechung. -/
def folge (v : Vernichtung) : Folge :=
  if v.hand = .ungeklaert ∧ v.urkunden = .alle then .beweisFehlt
  else match widerrufW v with
    | .ja => .widerrufen
    | .offen => .offen
    | .nein =>
      match v.urkunden with
      | .nurEine => .imZweifelKeinWiderruf
      | .mehrereNichtAlle => .imZweifelKeinWiderruf
      | .alle =>
        match v.inhaltBewiesen with
        | .nein => .beweisFehlt
        | .offen => .offen
        | .ja => if v.hand = .dritterMitErmessen then .offen else .bleibtWirksam

/-- Sicht auf `folge`: Lässt sich aus der Urkunde die Verfügung durchsetzen? `nein`, wenn widerrufen oder der Beweis
    fehlt, auch wenn nur offen ist, welcher der beiden Gründe zutrifft (einzige Urkunde, Inhalt nicht bewiesen). -/
def giltW (v : Vernichtung) : Wertung :=
  match folge v with
  | .widerrufen => .nein
  | .beweisFehlt => .nein
  | .bleibtWirksam => .ja
  | .imZweifelKeinWiderruf => .ja
  | .offen => if v.urkunden = .alle ∧ v.inhaltBewiesen = .nein then .nein else .offen

/-- § 722: Ist die einzige Urkunde vernichtet und ihr Inhalt nicht bewiesen, gilt die Verfügung nicht, für alle
    übrigen Eingaben, auch wenn offen bleibt, ob widerrufen wurde. -/
theorem ohne_inhaltsbeweis_gilt_nicht (v : Vernichtung) (hu : v.urkunden = .alle) (hi : v.inhaltBewiesen = .nein) :
    giltW v = .nein := by
  have h : folge v = .widerrufen ∨ folge v = .beweisFehlt ∨ folge v = .offen := by
    unfold folge
    by_cases hg : v.hand = .ungeklaert ∧ v.urkunden = .alle
    · rw [ite_eq_left hg]; exact Or.inr (Or.inl rfl)
    · rw [ite_eq_right hg, hu, hi]
      cases widerrufW v <;> simp
  unfold giltW
  rcases h with h | h | h <;> rw [h]
  simp [hu, hi]

example : folge ⟨.selbst, .alle, .ja, .offen, .nein, .nein, .nein, .nein, .nein, .nein⟩ = .offen ∧
    giltW ⟨.selbst, .alle, .ja, .offen, .nein, .nein, .nein, .nein, .nein, .nein⟩ = .nein := by decide

/-- § 1503 Abs 7 Z 2 ABGB: erster Todestag, für den die modellierten Fassungen gelten. -/
def geltungsbeginn : Grundlagen.Datum := ⟨2017, 1, 1⟩

/-- `folge` für einen Todesfall am `todestag`; `none` vor dem Geltungsbeginn (nicht modelliert). -/
def folgeAm (todestag : Grundlagen.Datum) (v : Vernichtung) : Option Folge :=
  if Grundlagen.Datum.lt todestag geltungsbeginn then none else some (folge v)

/-- Grenztage: Tod am 31. Dezember 2016 und am 1. Jänner 2017; auch ein früher zerrissenes Testament wird bei späterem Tod
    nach neuem Recht beurteilt. -/
theorem folgeAm_grenze :
    let v : Vernichtung := ⟨.selbst, .alle, .ja, .ja, .nein, .nein, .nein, .nein, .nein, .ja⟩
    folgeAm ⟨2016, 12, 31⟩ v = none ∧ folgeAm ⟨2017, 1, 1⟩ v = some .widerrufen := by
  decide

/-! ## Allaussagen -/

/-- Widerrufen ist genau dann, wenn dem Verfügenden die Handlung zuzurechnen ist, er testierfähig ist, aufheben will,
    weder wesentlich noch im einzigen Beweggrund irrt und entweder alle Urkunden vernichtet sind, der Fall
    RS0120603 bei nur einer vernichteten Urkunde vorliegt oder andere Umstände den Zweifel beseitigen. -/
theorem widerrufW_ja_gdw (v : Vernichtung) :
    widerrufW v = .ja ↔
      (v.hand = .selbst ∨ v.hand = .werkzeug) ∧ v.testierfaehig = .ja ∧ v.aufhebungswille = .ja ∧
      v.wesentlicherIrrtum = .nein ∧ v.motivirrtumEinzigerGrund = .nein ∧
      (v.urkunden = .alle ∨
        (v.urkunden = .nurEine ∧ v.willeKlarAufVernichtung = .ja ∧ v.zweitesNurAusIrrtumErhalten = .ja) ∨
        v.weitereUmstaende = .ja) := by
  obtain ⟨h, u, a, b, c, d, e, f, x, g⟩ := v
  simp only [widerrufW, wille, umfang]
  cases h <;> cases u <;> cases a <;> cases b <;> cases c <;> cases d <;>
    simp [zurechnung, Wertung.und, Wertung.oder, Wertung.nicht] <;>
    cases e <;> cases f <;> cases x <;> simp

/-- Die Ergebnissicht mit Grund sagt `widerrufen` genau dann, wenn `widerrufW` `ja` ist. -/
theorem folge_widerrufen_gdw (v : Vernichtung) : folge v = .widerrufen ↔ widerrufW v = .ja := by
  unfold folge
  by_cases hg : v.hand = .ungeklaert ∧ v.urkunden = .alle
  · rw [ite_eq_left hg]
    simp only [reduceCtorEq, false_iff]
    intro h
    rcases ((widerrufW_ja_gdw v).1 h).1 with h1 | h1 <;> rw [hg.1] at h1 <;> cases h1
  · rw [ite_eq_right hg]
    cases widerrufW v <;> simp only [reduceCtorEq, iff_false]
    cases v.urkunden <;> simp only [reduceCtorEq, not_false_eq_true]
    cases v.inhaltBewiesen <;> simp only [reduceCtorEq, not_false_eq_true]
    split <;> simp

/-- RS0012797: Ist nicht geklärt, wer die einzige Urkunde vernichtet hat, ist der Zufall nicht bewiesen, gleich was
    über Willen und Irrtum offen ist. -/
theorem ungeklaert_beweisFehlt (v : Vernichtung) (hh : v.hand = .ungeklaert) (hu : v.urkunden = .alle) :
    folge v = .beweisFehlt := by
  simp [folge, hh, hu]

/-- RS0012774: Steht fest, dass der Aufhebungswille fehlt, ist nicht widerrufen, was immer sonst offen ist. -/
theorem ohne_aufhebungswille_nie_widerrufen (v : Vernichtung) (h : v.aufhebungswille = .nein) :
    widerrufW v = .nein := by
  have : wille v = .nein := by
    unfold wille; rw [h]; cases v.testierfaehig <;> rfl
  unfold widerrufW; rw [this]; cases zurechnung v.hand <;> rfl

/-- § 718: ebenso ohne Testierfähigkeit. -/
theorem ohne_testierfaehigkeit_nie_widerrufen (v : Vernichtung) (h : v.testierfaehig = .nein) :
    widerrufW v = .nein := by
  have : wille v = .nein := by
    unfold wille; rw [h]; rfl
  unfold widerrufW; rw [this]; cases zurechnung v.hand <;> rfl

/-- RS0153228: ebenso bei feststehendem wesentlichem Irrtum oder Motivirrtum im einzigen Beweggrund. -/
theorem irrtum_hindert_widerruf (v : Vernichtung)
    (h : v.wesentlicherIrrtum = .ja ∨ v.motivirrtumEinzigerGrund = .ja) : widerrufW v = .nein := by
  have hw : (v.wesentlicherIrrtum.oder v.motivirrtumEinzigerGrund) = .ja := by
    rcases h with h | h <;> rw [h]
    · rfl
    · cases v.wesentlicherIrrtum <;> rfl
  have : wille v = .nein := by
    unfold wille; rw [hw]; cases v.testierfaehig <;> cases v.aufhebungswille <;> rfl
  unfold widerrufW; rw [this]; cases zurechnung v.hand <;> rfl

/-- § 718: Ohne Testierfähigkeit gibt es keinen gültigen Widerruf; die einzige Urkunde bleibt dann wirksam, wenn ihr
    Inhalt bewiesen und der Hergang geklärt ist (so auch nicht gesetzwidrig: RS0099181). -/
theorem ohne_testierfaehigkeit_bleibt (v : Vernichtung) (h : v.testierfaehig = .nein) (hu : v.urkunden = .alle)
    (hh : v.hand ≠ .dritterMitErmessen) (hk : v.hand ≠ .ungeklaert) (hi : v.inhaltBewiesen = .ja) : folge v = .bleibtWirksam := by
  simp [folge, ohne_testierfaehigkeit_nie_widerrufen v h, hu, hh, hk, hi]

example : folge ⟨.selbst, .alle, .nein, .offen, .offen, .offen, .offen, .offen, .offen, .ja⟩ = .bleibtWirksam :=
  ohne_testierfaehigkeit_bleibt _ rfl rfl (by decide) (by decide) rfl

example : folge ⟨.ungeklaert, .alle, .ja, .offen, .nein, .nein, .nein, .nein, .nein, .ja⟩ = .beweisFehlt :=
  ungeklaert_beweisFehlt _ rfl rfl

example : widerrufW ⟨.selbst, .alle, .offen, .nein, .offen, .offen, .offen, .offen, .offen, .offen⟩ = .nein :=
  ohne_aufhebungswille_nie_widerrufen _ rfl

example : widerrufW ⟨.selbst, .alle, .offen, .offen, .offen, .ja, .offen, .offen, .offen, .offen⟩ = .nein :=
  irrtum_hindert_widerruf _ (Or.inr rfl)

/-! ## Verhältnis zum Wortlautmodell -/

/-- Eingabe für `TestamentWiderruf.folgeZerstoerung` zum Vergleich. Sie ist grob: Ob ein Zufall bewiesen ist, fragt
    sie nicht, nur den Inhalt. -/
def wortlautLage (v : Vernichtung) : TestamentWiderruf.Zerstoerung :=
  { durchVerfuegenden := decide (v.hand = .selbst ∨ v.hand = .werkzeug)
    nurEineVonMehreren := decide (v.urkunden = .nurEine)
    zufallUndInhaltBewiesen := decide (v.inhaltBewiesen = .ja) }

/-- Sind alle Urkunden vernichtet, ist die Rechtsprechungssicht strenger: Was sie widerrufen sieht, sieht auch das
    Wortlautmodell widerrufen. Die Umkehrung gilt nicht. -/
theorem widerrufW_ja_wortlaut (v : Vernichtung) (h : widerrufW v = .ja) (hu : v.urkunden = .alle) :
    TestamentWiderruf.widerruft true (.zerstoerung (wortlautLage v)) = true := by
  have hh := ((widerrufW_ja_gdw v).1 h).1
  simp [TestamentWiderruf.widerruft, TestamentWiderruf.folgeZerstoerung, wortlautLage, hu, hh]

/-- Die vernichtete einzige Urkunde ohne Aufhebungswillen: Wortlaut widerrufen, Rechtsprechung nicht. -/
theorem zerstoerung_wortlaut_zu_weit :
    let v : Vernichtung := ⟨.selbst, .alle, .ja, .nein, .nein, .nein, .nein, .nein, .nein, .ja⟩
    TestamentWiderruf.widerruft true (.zerstoerung (wortlautLage v)) = true ∧
    widerrufW v = .nein ∧ folge v = .bleibtWirksam := by
  decide

/-- RS0120603: Von zwei Originalen eines aus Irrtum erhalten; hier sagt das Wortlautmodell `im Zweifel nein`,
    die Rechtsprechung `widerrufen`. Ohne den Irrtum über das zweite Original bleibt es beim Zweifel. -/
theorem zweites_original_aus_irrtum :
    let v : Vernichtung := ⟨.selbst, .nurEine, .ja, .ja, .nein, .nein, .ja, .ja, .nein, .ja⟩
    folge v = .widerrufen ∧
    TestamentWiderruf.widerruft true (.zerstoerung (wortlautLage v)) = false ∧
    folge { v with zweitesNurAusIrrtumErhalten := .nein } = .imZweifelKeinWiderruf ∧
    folge { v with zweitesNurAusIrrtumErhalten := .offen } = .offen := by
  decide

/-- 2 Ob 111/26a: Die Notarsubstitutin vernichtete im Auftrag des Erblassers das Testament 2011; sein einziger
    Beweggrund war die irrige Annahme, das Testament 2018 sei formgültig. Der Inhalt steht durch eine Kopie fest.
    Ergebnis wie beim OGH: Das Testament 2011 gilt weiter. -/
theorem fall_2ob111 :
    let v : Vernichtung := ⟨.werkzeug, .alle, .ja, .ja, .nein, .ja, .nein, .nein, .nein, .ja⟩
    widerrufW v = .nein ∧ folge v = .bleibtWirksam ∧
    TestamentWiderruf.widerruft true (.zerstoerung (wortlautLage v)) = true := by
  decide

/-- Alle Ausgänge und jede Art der Hand kommen vor. Fehlt der Inhaltsbeweis, ist auch beim Dritten mit Ermessen
    nichts mehr offen. -/
theorem zerstoerungsfolge_ausgaenge :
    let v : Vernichtung := ⟨.selbst, .alle, .ja, .ja, .nein, .nein, .nein, .nein, .nein, .ja⟩
    folge v = .widerrufen ∧
    folge { v with hand := .werkzeug } = .widerrufen ∧
    folge { v with urkunden := .nurEine } = .imZweifelKeinWiderruf ∧
    folge { v with urkunden := .nurEine, weitereUmstaende := .ja } = .widerrufen ∧
    folge { v with hand := .ohneWillen } = .bleibtWirksam ∧
    folge { v with hand := .ohneWillen, inhaltBewiesen := .nein } = .beweisFehlt ∧
    folge { v with hand := .ohneWillen, inhaltBewiesen := .offen } = .offen ∧
    folge { v with hand := .dritterMitErmessen } = .offen ∧
    folge { v with hand := .dritterMitErmessen, inhaltBewiesen := .nein } = .beweisFehlt ∧
    folge { v with hand := .ungeklaert } = .beweisFehlt ∧
    folge { v with hand := .ungeklaert, aufhebungswille := .offen } = .beweisFehlt ∧
    folge { v with aufhebungswille := .offen } = .offen := by
  decide

/-- Die übrigen Ausgänge von `giltW`, und der Fall mehrerer, aber nicht aller Urkunden: Ohne andere Umstände ist der
    Widerruf offen; steht fest, dass der Aufhebungswille fehlt, bleibt es bei keinem Widerruf. -/
theorem gilt_und_mehrere_ausgaenge :
    let v : Vernichtung := ⟨.selbst, .alle, .ja, .ja, .nein, .nein, .nein, .nein, .nein, .ja⟩
    giltW v = .nein ∧
    giltW { v with hand := .ohneWillen } = .ja ∧
    giltW { v with urkunden := .nurEine } = .ja ∧
    giltW { v with aufhebungswille := .offen } = .offen ∧
    folge { v with urkunden := .mehrereNichtAlle } = .offen ∧
    folge { v with urkunden := .mehrereNichtAlle, weitereUmstaende := .ja } = .widerrufen ∧
    folge { v with urkunden := .mehrereNichtAlle, aufhebungswille := .nein } = .imZweifelKeinWiderruf := by
  decide

/-! ## Offene Wertungen -/

/-- Verfeinern entscheidet offene Wertungen; die Tatsachen `hand` und `urkunden` bleiben. -/
instance : Verfeinerbar Vernichtung :=
  ⟨fun a b => a.hand = b.hand ∧ a.urkunden = b.urkunden ∧
      a.testierfaehig.Verfeinert b.testierfaehig ∧ a.aufhebungswille.Verfeinert b.aufhebungswille ∧
      a.wesentlicherIrrtum.Verfeinert b.wesentlicherIrrtum ∧
      a.motivirrtumEinzigerGrund.Verfeinert b.motivirrtumEinzigerGrund ∧
      a.willeKlarAufVernichtung.Verfeinert b.willeKlarAufVernichtung ∧
      a.zweitesNurAusIrrtumErhalten.Verfeinert b.zweitesNurAusIrrtumErhalten ∧
      a.weitereUmstaende.Verfeinert b.weitereUmstaende ∧ a.inhaltBewiesen.Verfeinert b.inhaltBewiesen,
    fun a => a.testierfaehig ≠ .offen ∧ a.aufhebungswille ≠ .offen ∧ a.wesentlicherIrrtum ≠ .offen ∧
      a.motivirrtumEinzigerGrund ≠ .offen ∧ a.willeKlarAufVernichtung ≠ .offen ∧
      a.zweitesNurAusIrrtumErhalten ≠ .offen ∧ a.weitereUmstaende ≠ .offen ∧ a.inhaltBewiesen ≠ .offen⟩

private theorem wille_mono {a a' : Vernichtung} (h : Verfeinerbar.Verfeinert a a') :
    (wille a).Verfeinert (wille a') := by
  obtain ⟨_, _, h1, h2, h3, h4, _⟩ := h
  exact Wertung.und_mono h1 (Wertung.und_mono h2 (Wertung.nicht_mono (Wertung.oder_mono h3 h4)))

theorem widerrufW_monoton : Monoton widerrufW := by
  intro a a' h
  have hw := wille_mono h
  obtain ⟨hh, hu, _, _, _, _, h5, h6, h7, _⟩ := h
  show (widerrufW a).Verfeinert (widerrufW a')
  unfold widerrufW
  rw [hh]
  refine Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono hw ?_)
  unfold umfang
  rw [hu]
  cases a'.urkunden
  · exact Wertung.verfeinert_refl _
  · exact Wertung.oder_mono (Wertung.und_mono h5 h6) h7
  · exact Wertung.oder_mono h7 (Wertung.verfeinert_refl _)

/-- Entschiedene Folgen bleiben, wenn man offene Wertungen entscheidet. -/
theorem zerstoerungsfolge_monoton : letI := Verfeinerbar.flach Folge.offen; Monoton folge := by
  letI := Verfeinerbar.flach Folge.offen
  intro a a' h
  show folge a = .offen ∨ folge a = folge a'
  have hm : (widerrufW a).Verfeinert (widerrufW a') := widerrufW_monoton a a' h
  obtain ⟨hh, hu, _, _, _, _, _, _, _, hi⟩ := h
  unfold folge
  rw [← hh, ← hu]
  by_cases hg : a.hand = .ungeklaert ∧ a.urkunden = .alle
  · right; rw [ite_eq_left hg, ite_eq_left hg]
  · rw [ite_eq_right hg, ite_eq_right hg]
    by_cases ho : widerrufW a = .offen
    · left; rw [ho]
    · rw [← Wertung.gleich_wenn_bestimmt hm ho]
      cases widerrufW a
      · exact Or.inr rfl
      · cases a.urkunden
        · rcases hi with hi | hi
          · left; simp only [hi]
          · right; simp only [hi]
        · exact Or.inr rfl
        · exact Or.inr rfl
      · exact Or.inl rfl

/-- Ist geklärt, wer vernichtet hat, und nicht der Fall mehrerer, aber nicht aller Urkunden, hängt ein offener
    Widerruf an einer offenen Wertung: Es gibt eine Verfeinerung mit `ja` und eine mit `nein`. -/
theorem offen_haengt_an_wertung (v : Vernichtung) (hg : v.hand ≠ .ungeklaert) (hm : v.urkunden ≠ .mehrereNichtAlle)
    (ho : widerrufW v = .offen) :
    ∃ a b : Vernichtung, Verfeinerbar.Verfeinert v a ∧ Verfeinerbar.Verfeinert v b ∧
      widerrufW a = .ja ∧ widerrufW b = .nein := by
  have hz : zurechnung v.hand = .ja := by
    revert ho
    unfold widerrufW
    generalize (wille v).und (umfang v) = x
    cases h : v.hand <;> simp_all [zurechnung]
    all_goals cases x <;> simp [Wertung.und]
  have hr : (wille v).und (umfang v) = .offen := by
    unfold widerrufW at ho; rw [hz] at ho
    revert ho; generalize (wille v).und (umfang v) = x; cases x <;> simp [Wertung.und]
  let pos : Wertung → Wertung := fun w => entscheideWertung w .ja
  let neg : Wertung → Wertung := fun w => entscheideWertung w .nein
  let a : Vernichtung := ⟨v.hand, v.urkunden, pos v.testierfaehig, pos v.aufhebungswille,
    neg v.wesentlicherIrrtum, neg v.motivirrtumEinzigerGrund, pos v.willeKlarAufVernichtung,
    pos v.zweitesNurAusIrrtumErhalten, pos v.weitereUmstaende, pos v.inhaltBewiesen⟩
  let b : Vernichtung := ⟨v.hand, v.urkunden, neg v.testierfaehig, neg v.aufhebungswille,
    pos v.wesentlicherIrrtum, pos v.motivirrtumEinzigerGrund, neg v.willeKlarAufVernichtung,
    neg v.zweitesNurAusIrrtumErhalten, neg v.weitereUmstaende, neg v.inhaltBewiesen⟩
  have hv : ∀ x y : Wertung, x.Verfeinert (entscheideWertung x y) := entscheideWertung_verfeinert
  refine ⟨a, b, ⟨rfl, rfl, hv _ _, hv _ _, hv _ _, hv _ _, hv _ _, hv _ _, hv _ _, hv _ _⟩,
    ⟨rfl, rfl, hv _ _, hv _ _, hv _ _, hv _ _, hv _ _, hv _ _, hv _ _, hv _ _⟩, ?_, ?_⟩
  all_goals
    obtain ⟨h, u, t, w, i, m, k, z, x, c⟩ := v
    simp only [a, b, pos, neg, widerrufW, wille, umfang] at hz hr ⊢
    rw [hz]
    cases u <;> cases t <;> cases w <;> cases i <;> cases m <;>
      simp_all [entscheideWertung, Wertung.und, Wertung.oder, Wertung.nicht] <;>
      cases k <;> cases z <;> cases x <;> simp_all

end AustrianLawLean.ABGB.TestamentZerstoerung

import AustrianLawLean.ABGB.TestamentForm

/-!
# Aufhebung und Widerruf letztwilliger Verfügungen (§§ 713, 714, 717 bis 719, 721 bis 724 ABGB)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. ABGB § 713 (`NOR40172940`), § 714
(`NOR40172941`), § 717 (`NOR40172944`), § 718 (`NOR40172945`), § 719 (`NOR40172946`), § 721
(`NOR40172947`), § 722 (`NOR40172948`), § 723 (`NOR40279768`), § 724 (`NOR40172950`).

Zitate:
* **§ 713 Abs 1 ABGB:** „Ein früheres Testament wird durch ein späteres gültiges Testament nicht nur in
  der Erbeinsetzung, sondern auch in den übrigen Anordnungen aufgehoben, sofern der Verstorbene in der
  späteren Verfügung nicht zu erkennen gegeben hat, dass die frühere ganz oder zum Teil weiter bestehen
  soll. […]“
* **§ 713 Abs 2 ABGB:** „Frühere letztwillige Verfügungen ohne Erbeinsetzung (§ 552 Abs. 2) werden im
  Zweifel nur durch ein späteres Testament, mit dem über die gesamte Verlassenschaft verfügt wird,
  aufgehoben.“
* **§ 714 ABGB:** „Durch eine spätere letztwillige Verfügung ohne Erbeinsetzung werden frühere
  Vermächtnisse oder andere letztwillige Verfügungen ohne Erbeinsetzung nur insoweit aufgehoben, als
  sie ihr widersprechen.“
* **§ 717 ABGB:** „Will der letztwillig Verfügende seine Verfügung aufheben, ohne eine neue zu
  errichten, so muss er sie ausdrücklich oder stillschweigend widerrufen.“
* **§ 718 ABGB:** „Der Widerruf kann nur im Zustand der Testierfähigkeit gültig erfolgen.“
* **§ 719 ABGB:** „Der ausdrückliche Widerruf einer letztwilligen Verfügung kann nur in einer solchen
  Form erfolgen, die zur Errichtung einer letztwilligen Verfügung nötig ist.“
* **§ 721 ABGB:** „Wer seine letztwillige Verfügung zerstört, etwa indem er sie zerreißt, zerschneidet,
  verbrennt oder die Unterschrift oder den ganzen Inhalt durchstreicht, widerruft sie. Wenn von mehreren
  gleichlautenden Urkunden nur eine zerstört wird, so ist daraus im Zweifel nicht auf einen Widerruf der
  letztwilligen Verfügung zu schließen.“
* **§ 722 ABGB:** „Wenn die Urkunde nur zufällig zerstört wird oder verloren geht, bleibt der letzte
  Wille wirksam, sofern der Zufall oder Verlust und der Inhalt der Urkunde bewiesen werden.“
* **§ 723 ABGB:** „Hat der Verstorbene eine spätere letztwillige Verfügung zerstört, eine frühere
  Verfügung aber unversehrt gelassen, so tritt im Zweifel diese frühere Anordnung wieder in Kraft. Eine
  frühere mündliche Verfügung, ausgenommen die mündliche notarielle Verfügung, lebt dadurch aber nicht
  wieder auf.“
* **§ 724 Abs 1 ABGB:** „Der Widerruf eines Vermächtnisses wird vermutet, wenn der Verstorbene 1. die
  vermachte Forderung eingetrieben oder sonst zum Erlöschen gebracht hat, 2. die zugedachte Sache
  veräußert und nicht wieder zurück erhalten hat oder 3. die Sache derart umgestaltet hat, dass sie
  ihre vorige Gestalt und Bezeichnung verliert.“
* **§ 724 Abs 2 ABGB** (Schluss): „[…] wenn aber der Schuldner die Forderung aus eigenem Antrieb
  berichtigt hat, die Veräußerung des Vermächtnisses auf gerichtliche oder behördliche Anordnung
  erfolgt ist oder die Sache ohne Einwilligung des Verstorbenen umgestaltet worden ist, bleibt das
  Vermächtnis wirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "ABGB §713" --gericht Justiz` am 4. Dezember 2026.
* **OGH RS0012766** (`ECLI:AT:OGH0002:1956:RS0012766`): »Durch die Errichtung eines späteren
  Testamentes wird nach dem § 713 ABGB nur ein früheres Testament, nicht aber auch ein früheres
  Kodizill aufgehoben.« Im Modell: `aufhebung` für ein früheres Kodizill (Abs 2 bleibt
  daneben im Wortlaut: nur im Zweifel und nur bei Verfügung über die gesamte Verlassenschaft).
* **OGH RS0012770** (`ECLI:AT:OGH0002:1977:RS0012770`): »Die Bestimmungen der §§ 713 ff ABGB gelten auch
  für wechselseitige Testamente von Ehegatten.«

Zum Widerruf durch Zerstören (Abfrage `ris.py judikatur "ABGB §721" --gericht Justiz --text` am 13. Dezember 2026 (12 Treffer);
sinngemäß wiedergegeben, die Rechtssätze sind nicht im Modell):
* **OGH RS0012774** (ECLI:AT:OGH0002:1981:RS0012774): Ein stillschweigender (konkludenter) Widerruf liegt nur vor, wenn die Handlung des Erblassers den
  unzweideutigen Schluss zulässt, dass er die frühere Anordnung außer Kraft setzen will. Die Definitionen dieses Moduls kennen den Widerrufswillen nicht: Zerstört der
  Verfügende die Urkunde (ohne dass nur eine von mehreren zerstört wurde), gilt sie als widerrufen.
* **OGH RS0153228** (2 Ob 111/26a, 15. 9. 2026, ECLI:AT:OGH0002:2026:RS0153228): Die Irrtumsregeln der §§ 570 bis 572 ABGB gelten auch für den Widerruf einer
  letztwilligen Verfügung. Ein Widerruf im Irrtum ist in diesem Modul nicht abgebildet.
* **OGH RS0120603** (4 Ob 17/06p, 14. 3. 2006, ECLI:AT:OGH0002:2006:RS0120603): Trotz Vernichtung nur eines von zwei Originalen ist auf einen Widerruf zu
  schließen, wenn der Wille des Erblassers klar auf die Vernichtung des Testaments gerichtet war und die Vernichtung des zweiten Originals nur aus einem
  Irrtum unterblieben ist. Das ist der Ausnahmefall zu § 721 Satz 2 („im Zweifel“); dieses Modul nimmt den Regelfall an (siehe Annahmen).

Willen, Irrtum und fremde Hand liegen als eigene Schicht in `ABGB.TestamentZerstoerung`; die Definitionen hier folgen weiter
dem Wortlaut.

## Befunde

* **Testament gegen Kodizill (`kodizill_nicht_durch_teilverfuegung`):** Ein späteres Testament hebt
  ein früheres Testament auf (§ 713 Abs 1), ein früheres Kodizill (Verfügung ohne Erbeinsetzung) im
  Zweifel nur, wenn es über die gesamte Verlassenschaft verfügt (§ 713 Abs 2).
* **Spätere Verfügung ohne Erbeinsetzung (`spaeteres_kodizill_nur_soweit_widerspruch`):** hebt frühere
  Vermächtnisse und andere Verfügungen ohne Erbeinsetzung nur soweit auf, als sie widersprechen (§ 714);
  das gilt auch für Vermächtnisse in einem früheren Testament, dessen Erbeinsetzung bleibt unberührt.
* **Widerruf braucht Testierfähigkeit und Form (`widerruf_ohne_testierfaehigkeit_unwirksam`,
  `ausdruecklicher_widerruf_braucht_form`):** Ein ausdrücklicher Widerruf muss in einer Testamentsform
  erfolgen (§ 719, über `TestamentForm`); ein Widerruf im Zustand der Testierunfähigkeit ist ungültig
  (§ 718), gleich in welcher Form.
* **Zerstören ist Widerruf, Zufall nicht (`zerstoerung_vs_zufall`):** Wer sein Testament mit dem Willen, es aufzuheben,
  und ohne beachtlichen Irrtum zerreißt, widerruft es (§ 721, OGH RS0012774, RS0153228). Die Definitionen hier folgen nur
  dem Wortlaut und kennen diese beiden Voraussetzungen nicht (siehe `ABGB.TestamentZerstoerung`). Geht die Urkunde zufällig verloren, bleibt es wirksam, wenn Verlust und Inhalt
  bewiesen werden (§ 722). Von mehreren gleichlautenden Urkunden genügt die Zerstörung einer im
  Zweifel nicht.
* **Das Nottestament und der Widerruf (`nottestament_verfall_haengt_widerruf_auf`):** Verfällt das
  Nottestament drei Monate nach Wegfall der Gefahr, ist im Zweifel auch sein Widerruf einer früheren
  Verfügung aufgehoben (§ 584 Abs 2 Satz 2); das frühere Testament gilt dann wieder, wenn es nicht
  anders zerstört wurde.

* **Allaussagen (Abschnitt »Allaussagen«):** `aufhebung_ganz_gdw`, `aufhebung_keine_gdw`,
  `widerruft_ausdruecklich_gdw`, `widerruft_zerstoerung_gdw`, `fruehere_lebt_auf_gdw`,
  `fruehere_nach_nottestament_gdw`, `widerruf_vermutet_gdw` (dazu `aufhebung_kodizill_nie_ganz`,
  `zufall_nie_widerruf`, `fruehere_nach_nottestament_ab_drei_monaten`) kennzeichnen für alle Eingaben genau, wann
  das Modell aufhebt, widerrufen sieht oder wieder aufleben lässt. Sie sagen nur etwas über das Modell
  (Lesart der Normen), nicht über Rechtsprechung.

**Annahmen:** „Im Zweifel“ ist als Regelfall modelliert (es gibt keinen Parameter `zweifel`), kein Beweisregelmodell. Der Widerrufswille und ein Irrtum beim Widerruf (RS0012774, RS0153228, RS0120603 oben) sind hier nicht modelliert (siehe `ABGB.TestamentZerstoerung`): Die Sätze des Abschnitts „Allaussagen“ sagen, was das Modell ohne sie ausgibt, nicht, dass jede Zerstörung durch den Verfügenden ein wirksamer Widerruf ist. Ist erkennbar, dass das
frühere Testament „zum Teil“ weiter bestehen soll (§ 713 Abs 1), gibt `aufhebung` bei `fortbestandErkennbar`
nur `.keine` aus; die Teilaufhebung ist nicht ausdifferenziert. „Testament“ heißt
Verfügung mit Erbeinsetzung, „Kodizill“ ohne (§ 552 Abs 2). Wer das spätere Testament und den
Fortbestand erkennbar lässt, ist der Parameter `fortbestandErkennbar`.

## Nicht modelliert

* § 713 Abs 1 Satz 2 und 3 (späteres Testament über nur einen Teil der Erbschaft: der Rest fällt den
  gesetzlichen Erben zu), § 715 (Reihenfolge nicht feststellbar: alle gelten, soweit vereinbar),
  §§ 716, 720 (weitere Einzelfälle des Widerrufs).
* Die Voraussetzung, dass das spätere Testament gültig ist: Der Aufrufer übergibt das Ergebnis von
  `TestamentForm.wirksam`.
* Auslegung des Parteiwillens (Wille zur Aufhebung eines Kodizills, RS0012768), Beweislast. Widerrufswille und Irrtum beim
  Widerruf durch Zerstören (RS0012774, RS0153228, RS0120603) stehen in `ABGB.TestamentZerstoerung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 713, 714, 717 bis 719, 721 bis 724 ABGB, OGH RS0012766, RS0012770 | `kodizill_nicht_durch_teilverfuegung`, `widerruf_ohne_testierfaehigkeit_unwirksam`, `zerstoerung_vs_zufall`, `nottestament_verfall_haengt_widerruf_auf`, `aufhebung_ganz_gdw`, `widerruft_zerstoerung_gdw`, `fruehere_lebt_auf_gdw`, `widerruf_vermutet_gdw`

namespace AustrianLawLean.ABGB.TestamentWiderruf

open TestamentForm

/-! ## Aufhebung durch spätere Verfügung (§§ 713, 714) -/

/-- Art einer letztwilligen Verfügung für die Aufhebung. -/
inductive Art where
  /-- Mit Erbeinsetzung (Testament). -/
  | testament
  /-- Ohne Erbeinsetzung (§ 552 Abs 2): Vermächtnis oder andere Anordnung (Kodizill). -/
  | kodizill
  deriving DecidableEq, Repr

/-- Wirkung einer späteren Verfügung auf eine frühere. -/
inductive Aufhebung where
  /-- Die frühere Verfügung ist ganz aufgehoben. -/
  | ganz
  /-- Aufgehoben nur insoweit, als die späteren Anordnungen widersprechen (§ 714). Bei einem früheren
      Testament betrifft das nur dessen Vermächtnisse und sonstige Anordnungen, nicht die Erbeinsetzung. -/
  | soweitWiderspruch
  /-- Die frühere Verfügung besteht fort. -/
  | keine
  deriving DecidableEq, Repr

/-- §§ 713, 714 ABGB: Wirkung der späteren auf die frühere Verfügung. `spaeterGueltig` ist das
    Ergebnis von `TestamentForm.wirksam`; `verfuegtUeberGesamte` ist wahr, wenn das spätere Testament
    über die gesamte Verlassenschaft verfügt (§ 713 Abs 2); `fortbestandErkennbar`: Der Verstorbene
    hat in der späteren Verfügung zu erkennen gegeben, dass die frühere ganz oder zum Teil weiter
    bestehen soll (§ 713 Abs 1). -/
def aufhebung (frueher spaeter : Art) (spaeterGueltig verfuegtUeberGesamte fortbestandErkennbar : Bool) :
    Aufhebung :=
  if !spaeterGueltig then .keine
  else match frueher, spaeter with
    | .testament, .testament => if fortbestandErkennbar then .keine else .ganz
    | .kodizill, .testament => if verfuegtUeberGesamte && !fortbestandErkennbar then .ganz else .keine
    | .kodizill, .kodizill => .soweitWiderspruch
    | .testament, .kodizill => .soweitWiderspruch

/-! ## Widerruf (§§ 717 bis 719, 721 bis 723) -/

/-- Zerstörung oder Verlust der Urkunde (§§ 721, 722). -/
structure Zerstoerung where
  /-- § 721: Der Verfügende hat die Urkunde selbst zerstört (zerrissen, verbrannt, durchgestrichen). -/
  durchVerfuegenden : Bool
  /-- § 721 Satz 2: Von mehreren gleichlautenden Urkunden wurde nur eine zerstört. -/
  nurEineVonMehreren : Bool := false
  /-- § 722: Bei zufälligem Verlust oder zufälliger Zerstörung sind Zufall und Inhalt bewiesen. -/
  zufallUndInhaltBewiesen : Bool := false
  deriving DecidableEq, Repr

/-- Folge einer Zerstörung der Urkunde. -/
inductive Folge where
  /-- § 721 Satz 1: stillschweigend widerrufen. -/
  | widerrufen
  /-- § 721 Satz 2: im Zweifel kein Widerruf. -/
  | imZweifelKeinWiderruf
  /-- § 722: bleibt wirksam (Zufall und Inhalt bewiesen). -/
  | bleibtWirksam
  /-- § 722: Zufall oder Inhalt nicht bewiesen; das Gesetz knüpft den Fortbestand an den Beweis,
      die Verfügung ist dann nicht durchsetzbar (nicht „widerrufen“). -/
  | beweisFehlt
  deriving DecidableEq, Repr

/-- §§ 721, 722 ABGB, **Wortlautmodell**: ohne Aufhebungswillen und Irrtum. Mit der Rechtsprechung dazu rechnet
    `ABGB.TestamentZerstoerung.folge`. -/
def folgeZerstoerung (z : Zerstoerung) : Folge :=
  if z.durchVerfuegenden then
    (if z.nurEineVonMehreren then .imZweifelKeinWiderruf else .widerrufen)
  else if z.zufallUndInhaltBewiesen then .bleibtWirksam else .beweisFehlt

/-- Was der Verfügende zum Widerruf tut (§ 717). -/
inductive Widerruf where
  /-- Ausdrücklicher Widerruf (§ 719) in der Form der Errichtung; `form` ist das Ergebnis von
      `TestamentForm.pruefe` für die Widerrufserklärung. -/
  | ausdruecklich (form : Pruefung)
  /-- Stillschweigender Widerruf durch Zerstören der Urkunde (§ 721). -/
  | zerstoerung (z : Zerstoerung)

/-- §§ 717 bis 719, 721: Ist die Verfügung wirksam widerrufen? Nur im Zustand der Testierfähigkeit
    (§ 718), ausdrücklich nur in einer Testamentsform (§ 719). -/
def widerruft (testierfaehig : Bool) : Widerruf → Bool
  | .ausdruecklich f => testierfaehig && f.istGueltig
  | .zerstoerung z => testierfaehig && decide (folgeZerstoerung z = .widerrufen)

/-- § 723 ABGB: Lebt die frühere Verfügung wieder auf, nachdem die spätere zerstört wurde? Im Zweifel
    ja, wenn sie unversehrt ist; eine frühere mündliche (außer mündlich notarielle) nicht. -/
def fruehereLebtAuf (unversehrt muendlich muendlichNotariell : Bool) : Bool :=
  unversehrt && (!muendlich || muendlichNotariell)

/-- § 584 Abs 2 Satz 2 mit § 723: Ist die frühere Verfügung wirksam, obwohl das Nottestament sie
    widerrufen hat? Besteht das Nottestament nicht mehr (`nottestamentBesteht` aus `TestamentForm`),
    ist der Widerruf im Zweifel aufgehoben. -/
def fruehereWirksamNachNottestament (nottestamentWiderruftFruehere : Bool)
    (monateSeitWegfall : Option Nat) : Bool :=
  !nottestamentWiderruftFruehere || !nottestamentBesteht monateSeitWegfall

/-! ## Vermuteter Widerruf des Vermächtnisses (§ 724) -/

/-- Was der Verstorbene mit dem Vermächtnisgegenstand getan hat (§ 724 Abs 1). -/
inductive Eingriff where
  /-- Z 1: Forderung eingetrieben oder erloschen; `ausEigenemAntrieb`: Der Schuldner hat sie
      von sich aus berichtigt (Abs 2). -/
  | forderung (ausEigenemAntrieb : Bool)
  /-- Z 2: Sache veräußert; `aufAnordnung`: gerichtliche oder behördliche Anordnung (Abs 2);
      `zurueckErhalten`: nicht wieder zurück erhalten ist Voraussetzung. -/
  | veraeussert (aufAnordnung zurueckErhalten : Bool)
  /-- Z 3: Sache so umgestaltet, dass sie ihre vorige Gestalt und Bezeichnung verliert;
      `mitEinwilligung`: mit Einwilligung des Verstorbenen (sonst Abs 2). -/
  | umgestaltet (verliertGestalt mitEinwilligung : Bool)
  deriving DecidableEq, Repr

/-- § 724 ABGB: Wird der Widerruf des Vermächtnisses vermutet? -/
def widerrufVermutet : Eingriff → Bool
  | .forderung ausEigenemAntrieb => !ausEigenemAntrieb
  | .veraeussert aufAnordnung zurueckErhalten => !aufAnordnung && !zurueckErhalten
  | .umgestaltet verliertGestalt mitEinwilligung => verliertGestalt && mitEinwilligung

/-! ## Sätze -/

/-- Ein ungültiges späteres Testament hebt nichts auf. -/
theorem ungueltiges_spaeteres_hebt_nichts_auf (f s : Art) (a b : Bool) :
    aufhebung f s false a b = .keine := by
  simp [aufhebung]

/-- § 713 Abs 1: Ein späteres gültiges Testament hebt ein früheres Testament auf, wenn der Verstorbene
    den Fortbestand nicht erkennbar gemacht hat; sonst bleibt es. -/
theorem testament_hebt_testament_auf (g : Bool) :
    aufhebung .testament .testament true g false = .ganz ∧
    aufhebung .testament .testament true g true = .keine := by
  simp [aufhebung]

/-- § 713 Abs 2 mit RS0012766: Ein späteres Testament hebt ein früheres Kodizill (Verfügung ohne
    Erbeinsetzung) im Zweifel nur auf, wenn es über die gesamte Verlassenschaft verfügt. -/
theorem kodizill_nicht_durch_teilverfuegung :
    aufhebung .kodizill .testament true false false = .keine ∧
    aufhebung .kodizill .testament true true false = .ganz := by
  decide

/-- § 714: Eine spätere Verfügung ohne Erbeinsetzung hebt frühere Vermächtnisse und Verfügungen ohne
    Erbeinsetzung (auch in einem früheren Testament) nur soweit auf, als sie widerspricht, ein früheres
    Testament also nie ganz (die Erbeinsetzung bleibt). -/
theorem spaeteres_kodizill_nur_soweit_widerspruch (g v f : Bool) :
    aufhebung .kodizill .kodizill true v f = .soweitWiderspruch ∧
    aufhebung .testament .kodizill true g f = .soweitWiderspruch := by
  simp [aufhebung]

/-- Hebt eine spätere Verfügung überhaupt ganz auf, muss sie gültig sein und ein Testament, und der
    Fortbestand darf nicht erkennbar sein. -/
theorem ganz_aufgehoben_nur_durch_gueltiges_testament (f s : Art) (g v k : Bool)
    (h : aufhebung f s g v k = .ganz) : g = true ∧ s = .testament ∧ k = false := by
  cases g <;> cases f <;> cases s <;> cases v <;> cases k <;> simp_all [aufhebung]

/-- § 718: Ohne Testierfähigkeit ist jeder Widerruf unwirksam, in welcher Form auch immer. -/
theorem widerruf_ohne_testierfaehigkeit_unwirksam (w : Widerruf) : widerruft false w = false := by
  cases w <;> simp [widerruft]

/-- § 719: Ein ausdrücklicher Widerruf in einer Form mit Mangel wirkt nicht; einer in gültiger Form
    wirkt, wenn der Verfügende testierfähig ist. -/
theorem ausdruecklicher_widerruf_braucht_form (m : Mangel) :
    widerruft true (.ausdruecklich (.mangel m)) = false ∧
    widerruft true (.ausdruecklich .formgueltig) = true := by
  simp [widerruft, Pruefung.istGueltig]

/-- §§ 721, 722, im Wortlautmodell: Selbst zerstört ist widerrufen; zufällig verloren und bewiesen bleibt wirksam; ohne
    Beweis nicht durchsetzbar; eine von mehreren gleichlautenden zerstört: im Zweifel kein Widerruf.
    Alle vier Ausgänge kommen vor. -/
theorem zerstoerung_vs_zufall :
    folgeZerstoerung { durchVerfuegenden := true } = .widerrufen ∧
    folgeZerstoerung { durchVerfuegenden := true, nurEineVonMehreren := true } = .imZweifelKeinWiderruf ∧
    folgeZerstoerung { durchVerfuegenden := false, zufallUndInhaltBewiesen := true } = .bleibtWirksam ∧
    folgeZerstoerung { durchVerfuegenden := false } = .beweisFehlt ∧
    widerruft true (.zerstoerung { durchVerfuegenden := true }) = true ∧
    widerruft false (.zerstoerung { durchVerfuegenden := true }) = false := by
  decide

/-- § 723: Die frühere Verfügung lebt wieder auf, wenn sie unversehrt blieb, außer sie war mündlich
    und nicht notariell. -/
theorem fruehere_lebt_auf :
    fruehereLebtAuf true false false = true ∧ fruehereLebtAuf true true false = false ∧
    fruehereLebtAuf true true true = true ∧ fruehereLebtAuf false false false = false := by
  decide

/-- § 584 Abs 2 Satz 2: Hat ein Nottestament ein früheres Testament widerrufen und verfällt es, ist
    das frühere im Zweifel wieder wirksam; solange das Nottestament besteht, nicht. -/
theorem nottestament_verfall_haengt_widerruf_auf :
    fruehereWirksamNachNottestament true (some 1) = false ∧
    fruehereWirksamNachNottestament true (some 4) = true ∧
    fruehereWirksamNachNottestament true none = false ∧
    fruehereWirksamNachNottestament false (some 1) = true := by
  decide

/-- § 724: Die Vermutung des Widerrufs entfällt in den Fällen des Abs 2. -/
theorem vermutung_widerruf_vermaechtnis :
    widerrufVermutet (.forderung false) = true ∧ widerrufVermutet (.forderung true) = false ∧
    widerrufVermutet (.veraeussert false false) = true ∧
    widerrufVermutet (.veraeussert true false) = false ∧
    widerrufVermutet (.veraeussert false true) = false ∧
    widerrufVermutet (.umgestaltet true true) = true ∧
    widerrufVermutet (.umgestaltet true false) = false := by
  decide

/-! ## Allaussagen (Tiefe): genaue Kennzeichnungen statt Einzelwerten

Die Sätze oben prüfen einzelne Werte. Die folgenden gelten für alle Eingaben. Sie ändern keine
Definition; es sind Aussagen über das Modell (Lesart der Normen wie in den Definitionen), nicht neue
Rechtssätze. -/

/-- §§ 713, 714: Genau dann ganz aufgehoben, wenn die spätere Verfügung gültig ist, der Fortbestand
    nicht erkennbar ist und entweder beide Testamente sind oder ein früheres Kodizill durch ein
    späteres Testament über die gesamte Verlassenschaft aufgehoben wird (§ 713 Abs 2). -/
theorem aufhebung_ganz_gdw (f s : Art) (g v k : Bool) :
    aufhebung f s g v k = .ganz ↔
      g = true ∧ k = false ∧ s = .testament ∧ (f = .testament ∨ v = true) := by
  cases g <;> cases f <;> cases s <;> cases v <;> cases k <;> simp [aufhebung]

/-- § 714: Eine gültige spätere Verfügung ohne Erbeinsetzung hebt nie ganz auf, sondern nur soweit sie
    widerspricht. Lesart: Der Vorbehalt des erkennbaren Fortbestands steht nur in § 713 Abs 1 (für
    Testamente); das Modell wendet ihn auf § 714 nicht an, weil § 714 ihn nicht nennt. -/
theorem aufhebung_kodizill_nie_ganz (f : Art) (v k : Bool) :
    aufhebung f .kodizill true v k = .soweitWiderspruch := by
  cases f <;> simp [aufhebung]

/-- Genau dann besteht die frühere Verfügung fort (`.keine`), wenn die spätere ungültig ist oder
    die spätere Verfügung ein Testament ist und entweder der Fortbestand erkennbar ist oder die frühere
    ein Kodizill ist und das Testament nicht über die gesamte Verlassenschaft verfügt. Bei einem späteren
    Kodizill bleibt die frühere nie ganz unberührt (§ 714 gilt in der Lesart des Modells immer). -/
theorem aufhebung_keine_gdw (f s : Art) (g v k : Bool) :
    aufhebung f s g v k = .keine ↔
      g = false ∨ (s = .testament ∧ (k = true ∨ (f = .kodizill ∧ v = false))) := by
  cases g <;> cases f <;> cases s <;> cases v <;> cases k <;> simp [aufhebung]

/-- Ein erkennbarer Fortbestand (§ 713 Abs 1) hebt nie mehr auf als ein nicht erkennbarer, soweit das
    Modell ihn kennt: Die Aufhebungswirkung ist in `fortbestandErkennbar` nicht wachsend. -/
theorem aufhebung_fortbestand_nie_mehr (f s : Art) (g v : Bool) :
    aufhebung f s g v true = .keine ∨ aufhebung f s g v true = aufhebung f s g v false := by
  cases g <;> cases f <;> cases s <;> cases v <;> simp [aufhebung]

/-- § 719, § 718: Ein ausdrücklicher Widerruf wirkt genau dann, wenn der Verfügende testierfähig ist und
    die Erklärung formgültig ist. -/
theorem widerruft_ausdruecklich_gdw (t : Bool) (f : Pruefung) :
    widerruft t (.ausdruecklich f) = true ↔ t = true ∧ f = .formgueltig := by
  cases t <;> cases f <;> simp [widerruft, Pruefung.istGueltig]

/-- § 721 Satz 1 und 2, § 718: Im Modell wirkt ein Widerruf durch Zerstören genau dann, wenn der Verfügende
    testierfähig ist, die Urkunde selbst zerstört hat und nicht nur eine von mehreren gleichlautenden
    zerstört wurde. Widerrufswille und Irrtum (RS0012774, RS0153228) kennt das Modell nicht. -/
theorem widerruft_zerstoerung_gdw (t : Bool) (z : Zerstoerung) :
    widerruft t (.zerstoerung z) = true ↔
      t = true ∧ z.durchVerfuegenden = true ∧ z.nurEineVonMehreren = false := by
  obtain ⟨d, n, b⟩ := z
  cases t <;> cases d <;> cases n <;> cases b <;> simp [widerruft, folgeZerstoerung]

/-- § 722: Zufall und Inhaltsbeweis ändern nichts, wenn der Verfügende selbst zerstört hat; und die
    Folgen `bleibtWirksam` und `beweisFehlt` treten nur bei Zerstörung durch einen anderen oder
    durch Zufall auf. -/
theorem folge_zufall_nur_ohne_verfuegenden (z : Zerstoerung) :
    (folgeZerstoerung z = .bleibtWirksam ∨ folgeZerstoerung z = .beweisFehlt →
      z.durchVerfuegenden = false) ∧
    (z.durchVerfuegenden = true →
      folgeZerstoerung { z with zufallUndInhaltBewiesen := !z.zufallUndInhaltBewiesen } =
        folgeZerstoerung z) := by
  obtain ⟨d, n, b⟩ := z
  cases d <;> cases n <;> cases b <;> simp [folgeZerstoerung]

/-- Wird die Urkunde nicht vom Verfügenden zerstört, wirkt das im Modell nie als Widerruf, gleich wie
    die übrigen Angaben lauten. Das Modell kennt den Widerruf durch Zerstören nur, wenn der Verfügende
    selbst zerstört (§ 721 Satz 1: „Wer seine letztwillige Verfügung zerstört“); eine Zerstörung durch
    einen anderen in seinem Auftrag ist nicht modelliert. -/
theorem zufall_nie_widerruf (t : Bool) (z : Zerstoerung) (h : z.durchVerfuegenden = false) :
    widerruft t (.zerstoerung z) = false := by
  cases hz : widerruft t (.zerstoerung z)
  · rfl
  · have := (widerruft_zerstoerung_gdw t z).1 hz
    simp_all

/-- § 723: Die frühere Verfügung lebt genau dann wieder auf, wenn sie unversehrt blieb und nicht bloß
    mündlich (ohne notarielle Form) war. Vorausgesetzt ist, dass die spätere Verfügung zerstört wurde
    (der Aufrufer prüft das, die Funktion hat keinen Parameter dafür); „im Zweifel“ ist als Regelfall
    modelliert (siehe Annahmen im Dateikopf). -/
theorem fruehere_lebt_auf_gdw (u m n : Bool) :
    fruehereLebtAuf u m n = true ↔ u = true ∧ (m = false ∨ n = true) := by
  cases u <;> cases m <;> cases n <;> simp [fruehereLebtAuf]

/-- § 723 Satz 2: Eine mündliche notarielle Verfügung lebt wie eine schriftliche wieder auf (dass die
    übrige mündliche nicht wieder auflebt, zeigt `fruehere_lebt_auf_gdw`). -/
theorem fruehere_notariell_wie_schriftlich (u : Bool) :
    fruehereLebtAuf u true true = fruehereLebtAuf u false false := by
  cases u <;> simp [fruehereLebtAuf]

/-- § 584 Abs 2 Satz 2: Die frühere Verfügung ist genau dann wirksam, wenn das Nottestament sie nicht
    widerrufen hat oder nicht mehr besteht. -/
theorem fruehere_nach_nottestament_gdw (w : Bool) (m : Option Nat) :
    fruehereWirksamNachNottestament w m = true ↔ w = false ∨ nottestamentBesteht m = false := by
  cases w <;> cases hb : nottestamentBesteht m <;> simp [fruehereWirksamNachNottestament, hb]

/-- Nach drei vollen Monaten seit Wegfall der Gefahr ist die frühere Verfügung in jedem Fall wirksam;
    vorher nur, wenn das Nottestament sie nicht widerrufen hat (ganze Monate, vereinfacht wie in
    `nottestamentBesteht`). -/
theorem fruehere_nach_nottestament_ab_drei_monaten (w : Bool) (m : Nat) (h : 3 ≤ m) :
    fruehereWirksamNachNottestament w (some m) = true := by
  have : ¬ m < 3 := by omega
  cases w <;> simp [fruehereWirksamNachNottestament, nottestamentBesteht, this]

/-- § 724: Der Widerruf wird genau dann vermutet, wenn bei Z 1 der Schuldner nicht aus eigenem Antrieb
    berichtigt hat, bei Z 2 die Veräußerung nicht auf Anordnung erfolgte und die Sache nicht
    zurückerhalten wurde, bei Z 3 die Sache ihre Gestalt verlor und das mit Einwilligung des Verstorbenen
    geschah (Abs 2 schließt die übrigen Fälle aus). -/
theorem widerruf_vermutet_gdw (e : Eingriff) :
    widerrufVermutet e = true ↔
      (∃ a, e = .forderung a ∧ a = false) ∨
      (∃ a z, e = .veraeussert a z ∧ a = false ∧ z = false) ∨
      (∃ v m, e = .umgestaltet v m ∧ v = true ∧ m = true) := by
  cases e <;> simp [widerrufVermutet]

/-- Beispiel zu `widerruft_zerstoerung_gdw` und `fruehere_lebt_auf_gdw` (zwei voneinander unabhängige
    Aussagen): Zerstört der Verfügende ein späteres Testament, wirkt der Widerruf; das unversehrte
    frühere schriftliche Testament lebt im Zweifel wieder auf. -/
example :
    widerruft true (.zerstoerung { durchVerfuegenden := true }) = true ∧
    fruehereLebtAuf true false false = true := by
  decide

/-- Beispiel zu `fruehere_nach_nottestament_gdw`: das Nottestament hat widerrufen und besteht noch
    (zwei Monate nach Wegfall): die frühere Verfügung ist nicht wirksam; nach drei Monaten schon. -/
example :
    fruehereWirksamNachNottestament true (some 2) = false ∧
    fruehereWirksamNachNottestament true (some 3) = true := by
  decide

/-- Beispiel zu `aufhebung_ganz_gdw`: ein späteres Testament über die gesamte Verlassenschaft hebt ein
    früheres Kodizill ganz auf, ein früheres Testament ebenso. -/
example : aufhebung .kodizill .testament true true false = .ganz ∧
    aufhebung .testament .testament true false false = .ganz := by
  decide

end AustrianLawLean.ABGB.TestamentWiderruf

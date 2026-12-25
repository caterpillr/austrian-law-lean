import AustrianLawLean.IO.Entlohnung
import AustrianLawLean.IO.Verwalterbestellung
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.FristenFestsetzung
import AustrianLawLean.IO.FristenFruehjahr2020

/-!
# Ein Treuhänder überwacht den Sanierungsplan (§§ 157 bis 157f IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 157 (`NOR40117984`), § 157a (`NOR40117985`), § 157b (`NOR40117986`), § 157c (`NOR40117987`), § 157d (`NOR40118035`), § 157e (`NOR40117988`), § 157f (`NOR40117989`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Eigenverwaltung unter Aufsicht (§ 171 `NOR40118005`, § 172 `NOR40118006`), Haftung und Aufsicht (§§ 81, 84) in `IO.Verwalterpflichten`, Enthebung (§ 87) in `IO.Verwalterbestellung`, höhere oder niedrigere Entlohnung (§§ 82b, 82c) in `IO.Entlohnung`.

* **§ 157:** Der Schuldner unterwirft sich im Plan der Überwachung durch einen „Treuhänder der Gläubiger“. Übergibt er ihm Vermögen, gelten auch §§ 157g bis 157m.
* **§ 157a:** Das Gericht kann „auf Antrag des Treuhänders oder Schuldners“ Maßnahmen zur Sicherung des Vermögens erlassen.
* **§ 157b:** Gegenüber Dritten kann der Treuhänder handeln, soweit es seine Aufgaben mit sich bringen; jeder Insolvenzgläubiger kann seine Enthebung beantragen.
* **§ 157c:** Er bekommt „in der Regel 10% der dem Insolvenzverwalter zugesprochenen Entlohnung“.
* **§ 157d:** Die Überwachung wird auf Antrag beendet, wenn glaubhaft ist, „dass der Sanierungsplan erfüllt oder dass die festgesetzte Bedingung eingetreten ist“.
* **§ 157e:** Sie wird eingestellt, wenn dieser Antrag „innerhalb von vierzehn Tagen nach Ablauf der letzten im Sanierungsplan bestimmten Zahlungsfrist“ fehlt oder abgelehnt wird, bei schweren Verstößen und wenn sie aussichtslos ist.
* **§ 157f:** Im letzten Fall entscheidet das Gericht „von Amts wegen“, ob das Insolvenzverfahren neu eröffnet wird.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 157 0/18, § 157c 0/1, § 157e 1/2, § 157f 1/1, §§ 157a, 157b und 157d je 0/0; VwGH und VfGH zur IO: je 0. Dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO), der Treuhänder Sachwalter der Gläubiger; Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 137/25t, 8 Ob 28/94, OLG Innsbruck 1 R 164/26s.

* **OGH 8 Ob 137/25t, RS0153201** (2025): Auch gegen die Einstellung der Überwachung kommt man nicht zum OGH. Dass das Gesetz das nur für die Beendigung sagt, »beruht auf einem Redaktionsversehen des Gesetzgebers«.
* **OGH 8 Ob 28/94, RS0052297** (zur KO, 1995): Partei eines Prozesses über das Vermögen ist der Treuhänder nur, wenn ihm Vermögen zur Verwaltung und Verwertung übergeben wurde; eine Bankgarantie Dritter genügt nicht.
* **OGH RS0116603** (zur KO, 2002): Auch der überwachte Schuldner kann den Richter ablehnen.
* **OLG Innsbruck 1 R 164/26s** (2026): Beispiel für ein nach § 157f von Amts wegen eröffnetes Verfahren.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP: ‚Beendigung‘ steht für den Erfolg, ‚Einstellung‘ für das Scheitern. Zur Verlängerung der Überwachung (S 28) setzen sie voraus, dass die zweite Instanz über Rekurse gegen beide Beschlüsse endgültig entscheidet; das stützt 8 Ob 137/25t.

## Befunde

* **Wer den Schlussantrag vergisst, riskiert die Einstellung** (`io_plan_einstellung`), auch wenn alles bezahlt ist.
* **Neu eröffnet wird von Amts wegen nur bei Aussichtslosigkeit** (`io_plan_neueroeffnung`).

## Auslegung

* **14 Tage** (§ 157e Abs 1 Z 1): Endet die Frist an einem Samstag, Sonntag oder Feiertag, verschiebt sie sich wie andere Verfahrensfristen.
* **Ende der Wirkungen** (§ 157f Abs 2 Satz 3 und 4): Beide Sätze stehen bei der Einstellung nach § 157e Abs 2. Für die Einstellung nach Abs 1 antwortet das Modell `none`, also offen.
* **Enthebung** (§ 157b Abs 5): Neben jedem Insolvenzgläubiger können sie auch die Personen beantragen, die § 87 nennt.
* **Verstoß gegen Beschränkungen** (§ 157e Abs 1 Z 2): Beides ist nötig, der Verstoß und die Gefahr für das Ziel; die Eingabe fasst es zusammen.

## Spannungen

### Kein Rechtsmittel zum OGH auch bei der Einstellung
**Art:** Analogie

**Wortlaut:** § 157d Abs 3 (`NOR40118035`): „Über Rekurse gegen Beschlüsse über die Beendigung der Überwachung entscheidet das Gericht zweiter Instanz endgültig.“ In §§ 157e und 157f (`NOR40117988`, `NOR40117989`) fehlt ein solcher Satz für die Einstellung.

**Rechtsprechung:** OGH 8 Ob 137/25t, RS0153201 (2025): Das Fehlen »beruht auf einem Redaktionsversehen des Gesetzgebers, sodass die für die Beendigung der Überwachung geltende Rechtsmittelbeschränkung des § 157d Abs 3 IO analog anzuwenden ist«.

**Modell:** `rekursAnOgh` rechnet beide Lesarten; die Entscheidung gilt (`io_plan_dritte_instanz`).

## Zeitlicher Bereich

* §§ 157 bis 157f gelten so, wenn der Antrag auf einen Sanierungsplan nach dem 30. Juni 2010 eingelangt ist (§ 273 Abs 5, `NOR40118062`; `IO.SanierungsplanAntrag.neuesRecht`). Davor war die Überwachung in §§ 157 ff KO anders gegliedert (etwa § 157 `NOR40073782`, § 157e `NOR40070490`). Die Funktionen kennen diesen Stichtag nicht.

**Frühjahr 2020:** Die 14 Tage für den Antrag rechnen über `IO.FristenFruehjahr2020.tagesfristEnde`: In Insolvenzverfahren gilt die Unterbrechung des § 1 1. COVID-19-JuBG nicht; eine davon erfasste Frist läuft ab der Kundmachung des 2. COVID-19-JuBG am 4. April 2020 neu (§ 7 Abs 1 2. COVID-19-JuBG, `NOR40222511`).

## Nicht modelliert

* Übergabe von Vermögen (§§ 157g bis 157m), Haftung und Aufsicht im Einzelnen, Einsicht und Auskunft, Bekanntmachungen und Anmerkungen in Registern.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 157, 157a, 157b, 157c, 157d, 157e, 157f IO (Treuhänder, Sicherung, Entlohnung, Beendigung, Einstellung), OGH 8 Ob 137/25t, 8 Ob 28/94 | `io_plan_treuhaender_regeln`, `io_plan_sicherung`, `io_plan_treuhaender_dritte`, `io_plan_treuhaender_enthebung`, `io_plan_treuhaender_lohn`, `io_plan_beendigung`, `io_plan_einstellung`, `io_plan_neueroeffnung`, `io_plan_ueberwachung_ende`, `io_plan_dritte_instanz`

namespace AustrianLawLean.IO.SanierungsplanUeberwachung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Verwalterbestellung (Antragsteller enthebungsantrag)
open AustrianLawLean.IO.FristenFruehjahr2020 (tagesfristEnde)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Der Treuhänder (§§ 157 bis 157c) -/

/-- Welche Regeln gelten. -/
inductive Regeln where
  /-- Keine Überwachung. -/
  | keine
  /-- §§ 157a bis 157f. -/
  | ueberwachung
  /-- Dazu §§ 157g bis 157m. -/
  | mitVermoegen
  deriving DecidableEq, Repr

/-- § 157 Abs 1 Satz 1: `imPlan`: Der Schuldner hat sich im Plan der Überwachung durch eine dort genannte Person unterworfen. `vermoegenUebergeben`: Er übergibt ihr Vermögen.
    * @key p157/abs1/satz1
    * @nicht-modelliert p157/abs1/satz2: Unzulässige Abweichungen, insbesondere bei der Rechnungslegung.
    * @nicht-modelliert p157/abs1/satz3: Hinweis in der Bekanntmachung (Abs 2).
    * @nicht-modelliert p157/abs1/satz4: Anmerkung in Registern (Abs 2). -/
def regeln (imPlan vermoegenUebergeben : Bool) : Regeln := if !imPlan then .keine else if vermoegenUebergeben then .mitVermoegen else .ueberwachung

/-- RS0052297 (zur KO): Kann der Treuhänder über das Vermögen selbst Prozesse führen? -/
def prozesspartei (r : Regeln) : Ausgang := befugnis (Wertung.ofBool (r = .mitVermoegen))

/-- Nur wer Vermögen in der Hand hat, führt darüber Prozesse. -/
theorem io_plan_treuhaender_regeln : regeln false true = .keine ∧ regeln true false = .ueberwachung ∧ regeln true true = .mitVermoegen ∧ prozesspartei (regeln true true) = .besteht ∧ prozesspartei (regeln true false) = .ausgeschlossen := by
  decide

/-- Wer eine Sicherungsmaßnahme beantragt. -/
inductive Werber where
  /-- Der Treuhänder. -/
  | treuhaender
  /-- Der Schuldner. -/
  | schuldner
  /-- Ein Gläubiger. -/
  | glaeubiger
  deriving DecidableEq, Repr

/-- § 157a: Kann das Gericht Maßnahmen zur Sicherung des Vermögens erlassen? `laeuft`: Die Überwachung dauert noch an. `zweckmaessig`: Es dient der Sicherung, der Erfüllung des Plans oder der Fortführung.
    * @key p157a/t1/satz1
    * @nicht-modelliert p157a/t1/satz2: Verbote als Beispiel. -/
def sichern (laeuft : Bool) (w : Werber) (zweckmaessig : Wertung) : Ausgang := if laeuft && w ≠ .glaeubiger then befugnis zweckmaessig else .ausgeschlossen

/-- Ein Gläubiger muss sich an den Treuhänder wenden. -/
theorem io_plan_sicherung : sichern true .treuhaender .ja = .besteht ∧ sichern true .schuldner .ja = .besteht ∧ sichern true .glaeubiger .ja = .ausgeschlossen ∧ sichern false .treuhaender .ja = .ausgeschlossen ∧ sichern true .treuhaender .nein = .ausgeschlossen ∧ sichern true .treuhaender .offen = .offen := by
  decide

/-- § 157b Abs 2: Ist ein Geschäft des Treuhänders mit einem Dritten von seiner Befugnis gedeckt? `gehoertZurAufgabe`: Die Erfüllung seiner Aufgaben bringt es mit sich. `beschraenkt`: Das Gericht hat die Befugnis dafür beschränkt. `bekanntgegeben`: und es dem Dritten bekanntgegeben.
    * @key p157b/abs2
    * @nicht-modelliert p157b/abs1: Verweis auf §§ 171 und 172.
    * @nicht-modelliert p157b/abs3: Betreten, Einsicht, Auskunft.
    * @nicht-modelliert p157b/abs4: Sorgfalt und Haftung. -/
def gegenueberDritten (gehoertZurAufgabe : Wertung) (beschraenkt bekanntgegeben : Bool) : Ausgang := if beschraenkt && bekanntgegeben then .ausgeschlossen else befugnis gehoertZurAufgabe

/-- Eine geheime Beschränkung schadet dem Dritten nicht. -/
theorem io_plan_treuhaender_dritte : gegenueberDritten .ja false false = .besteht ∧ gegenueberDritten .ja true false = .besteht ∧ gegenueberDritten .ja true true = .ausgeschlossen ∧ gegenueberDritten .nein false false = .ausgeschlossen ∧ gegenueberDritten .ja false true = .besteht := by
  decide

/-- § 157b Abs 5 mit § 87: Wer kann die Enthebung des Treuhänders beantragen?
    * @key p157b/abs5/satz1
    * @nicht-modelliert p157b/abs5/satz2: Bestellung eines anderen Treuhänders.
    * @nicht-modelliert p157b/abs5/satz3: Bekanntmachung und Verweise. -/
def enthebungBeantragen (a : Antragsteller) : Ausgang := if a = .einzelnerGlaeubiger then .besteht else enthebungsantrag a

/-- Anders als beim Insolvenzverwalter auch der einzelne Gläubiger. -/
theorem io_plan_treuhaender_enthebung : enthebungBeantragen .einzelnerGlaeubiger = .besteht ∧ enthebungsantrag .einzelnerGlaeubiger = .ausgeschlossen ∧ enthebungBeantragen .schuldner = .besteht ∧ enthebungBeantragen (.glaeubigerversammlung false false) = .ausgeschlossen := by
  decide

/-- § 157c: Regelentlohnung des Treuhänders ohne und mit Umsatzsteuer, in Cent. `verwalter`: Entlohnung, die dem Insolvenzverwalter ohne Umsatzsteuer zugesprochen wurde. Die Umsatzsteuer ist fest mit 20 Prozent gerechnet. Barauslagen kommen dazu; nach §§ 82b und 82c kann es mehr oder weniger werden (`IO.Entlohnung.abweichung`).
    * @key p157c/abs2
    * @nicht-modelliert p157c/abs1: Ersatz der Barauslagen. -/
def entlohnungCent (verwalter : Nat) : Nat × Nat := (verwalter / 10, verwalter / 10 * 120 / 100)

/-- Der Verwalter bekam 9.500 Euro: 950 Euro, mit Umsatzsteuer 1.140. -/
theorem io_plan_treuhaender_lohn : Entlohnung.beiSanierungsplan ⟨2027, 3, 1⟩ 20000000 0 = 950000 ∧ entlohnungCent 950000 = (95000, 114000) := by
  decide

/-! ## Ende der Überwachung (§§ 157d bis 157f) -/

/-- § 157d Abs 1: Ist die Überwachung für beendet zu erklären? `erfuellt`, `bedingung`: Es ist glaubhaft, dass der Plan erfüllt oder die festgesetzte Bedingung eingetreten ist.
    * @key p157d/abs1
    * @nicht-modelliert p157d/abs2: Bekanntmachung und Anmerkung. -/
def beenden (antragsteller : Werber) (erfuellt bedingung : Wertung) : Ausgang := if antragsteller = .glaeubiger then .ausgeschlossen else befugnis (erfuellt.oder bedingung)

/-- Alles bezahlt: Der Schuldner kann das Ende verlangen. -/
theorem io_plan_beendigung : beenden .schuldner .ja .nein = .besteht ∧ beenden .treuhaender .nein .ja = .besteht ∧ beenden .glaeubiger .ja .nein = .ausgeschlossen ∧ beenden .schuldner .nein .nein = .ausgeschlossen ∧ beenden .schuldner .nein .offen = .offen := by
  decide

/-- Grund für die Einstellung. -/
inductive Einstellungsgrund where
  /-- § 157e Abs 1 Z 1: Die letzte Zahlungsfrist des Plans ist an diesem Tag abgelaufen. `antrag`: Tag des Antrags auf Beendigung. `abgelehnt`: Er wurde abgelehnt. -/
  | keinErfolgreicherAntrag (letzteFrist : Datum) (antrag : Option Datum) (abgelehnt : Bool)
  /-- § 157e Abs 1 Z 2: Der Schuldner verstößt gegen Beschränkungen und gefährdet damit das Ziel. -/
  | verstoss (gefaehrdetZiel : Wertung)
  /-- § 157e Abs 2: Es stellt sich heraus, dass die Überwachung nicht zum Erfolg führen wird. -/
  | aussichtslos (w : Wertung)
  deriving DecidableEq, Repr

/-- § 157e: Ist die Überwachung an diesem Tag einzustellen?
    * @key p157e/abs1/satz1
    * @key p157e/abs1/z1
    * @key p157e/abs1/z2
    * @key p157e/abs2 -/
def einstellen (heute : Datum) : Einstellungsgrund → Wertung
  | .keinErfolgreicherAntrag letzteFrist antrag abgelehnt =>
    let ende := tagesfristEnde (argKalender .offen) letzteFrist.toTag 14
    Wertung.ofBool ((antrag.isSome && abgelehnt) || (decide (ende < heute.toTag) && !antrag.any fun a => decide (a.toTag ≤ ende)))
  | .verstoss w | .aussichtslos w => w

/-- Letzte Rate fällig am 1. Juni 2027: Der Antrag muss bis 15. Juni da sein. -/
theorem io_plan_einstellung :
    let e := fun heute a abgelehnt => einstellen heute (.keinErfolgreicherAntrag ⟨2027, 6, 1⟩ a abgelehnt)
    e ⟨2027, 6, 15⟩ none false = .nein ∧ e ⟨2027, 6, 16⟩ none false = .ja ∧ e ⟨2027, 6, 16⟩ (some ⟨2027, 6, 15⟩) false = .nein ∧ e ⟨2027, 6, 20⟩ (some ⟨2027, 6, 16⟩) false = .ja ∧ e ⟨2027, 6, 10⟩ (some ⟨2027, 6, 5⟩) true = .ja ∧ e ⟨2027, 6, 10⟩ none true = .nein ∧
    einstellen ⟨2027, 1, 1⟩ (.verstoss .ja) = .ja ∧ einstellen ⟨2027, 1, 1⟩ (.verstoss .nein) = .nein ∧ einstellen ⟨2027, 1, 1⟩ (.aussichtslos .offen) = .offen := by
  decide +kernel

/-- § 157f Abs 2 Satz 1: Muss das Gericht nach der rechtskräftigen Einstellung von sich aus entscheiden, ob das Insolvenzverfahren neu eröffnet wird?
    * @key p157f/abs2/satz1
    * @nicht-modelliert p157f/abs1: Bekanntmachung.
    * @nicht-modelliert p157f/abs2/satz2: Gemeinsame Bekanntmachung. -/
def neuEroeffnungPruefen : Einstellungsgrund → Ausgang
  | .aussichtslos _ => .besteht
  | .keinErfolgreicherAntrag .. | .verstoss _ => .nichtGeregelt

/-- Nur nach § 157e Abs 2. -/
theorem io_plan_neueroeffnung : neuEroeffnungPruefen (.aussichtslos .ja) = .besteht ∧ neuEroeffnungPruefen (.verstoss .ja) = .nichtGeregelt ∧ neuEroeffnungPruefen (.keinErfolgreicherAntrag ⟨2027, 6, 1⟩ none false) = .nichtGeregelt := by
  decide

/-- § 157f Abs 2 Satz 3 und 4: Ab welchem Tag wirkt die Überwachung nach der Einstellung nicht mehr? `insolvenzedikt`: Tag, an dem die Eröffnung von Amts wegen bekannt gemacht wurde, `none` ohne sie. `rechtskraftBekannt`: Tag, an dem die Rechtskraft der Einstellung bekannt gemacht wurde. Das Ergebnis `none` heißt offen: Für die Einstellung nach § 157e Abs 1 regelt das Gesetz den Tag nicht ausdrücklich.
    * @key p157f/abs2/satz3
    * @key p157f/abs2/satz4 -/
def wirkungEndet (grund : Einstellungsgrund) (insolvenzedikt : Option Datum) (rechtskraftBekannt : Datum) : Option Datum := match grund, insolvenzedikt with
  | .aussichtslos _, some d => some (d.plusTage 1)
  | .aussichtslos _, none => some rechtskraftBekannt
  | .keinErfolgreicherAntrag .., _ | .verstoss _, _ => none

/-- Mit neuer Eröffnung am Tag danach, sonst sofort. -/
theorem io_plan_ueberwachung_ende :
    wirkungEndet (.aussichtslos .ja) (some ⟨2027, 6, 30⟩) ⟨2027, 6, 30⟩ = some ⟨2027, 7, 1⟩ ∧ wirkungEndet (.aussichtslos .ja) none ⟨2027, 6, 30⟩ = some ⟨2027, 6, 30⟩ ∧ wirkungEndet (.verstoss .ja) none ⟨2027, 6, 30⟩ = none ∧ wirkungEndet (.keinErfolgreicherAntrag ⟨2027, 6, 1⟩ none false) none ⟨2027, 6, 30⟩ = none := by
  decide +kernel

/-- Beschluss über das Ende der Überwachung. -/
inductive Beschluss where
  /-- Beendigung nach § 157d. -/
  | beendigung
  /-- Einstellung nach §§ 157e und 157f. -/
  | einstellung
  deriving DecidableEq, Repr

/-- § 157d Abs 3: Kann noch der OGH angerufen werden? `analog`: Die Bestimmung gilt auch für die Einstellung, so 8 Ob 137/25t. Ohne die Analogie bleibt nur der Wortlaut, der die Einstellung nicht nennt.
    * @key p157d/abs3 -/
def rekursAnOgh (analog : Bool) : Beschluss → Ausgang
  | .beendigung => .ausgeschlossen
  | .einstellung => if analog then .ausgeschlossen else .nichtGeregelt

/-- Der Wortlaut lässt die Einstellung offen, der OGH nicht. -/
theorem io_plan_dritte_instanz : rekursAnOgh true .beendigung = .ausgeschlossen ∧ rekursAnOgh false .beendigung = .ausgeschlossen ∧ rekursAnOgh true .einstellung = .ausgeschlossen ∧ rekursAnOgh false .einstellung = .nichtGeregelt := by
  decide

end AustrianLawLean.IO.SanierungsplanUeberwachung

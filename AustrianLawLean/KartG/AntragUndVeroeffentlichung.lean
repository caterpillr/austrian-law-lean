import AustrianLawLean.KartG.Geldbusse
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Wer Anträge stellen darf und was veröffentlicht wird (§§ 36, 37 KartG)

Fassung: RIS, Kartellgesetz 2005 (Gesetzesnummer `20004174`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 36 (`NOR40236042`), § 37 (`NOR40236043`). Frühere Fassungen, die für alte Verfahren gerechnet werden: § 36 (`NOR40065821`, `NOR40146411`), § 37 (`NOR40065822`, `NOR40146412`, `NOR40192503`).

* **Ohne Antrag kein Verfahren.** Geldbußen, Zwangsgelder und die Prüfung von Zusammenschlüssen können nur die zwei Amtsparteien beantragen: die Bundeswettbewerbsbehörde und der Bundeskartellanwalt.
* **Andere Anträge,** zum Beispiel ein Kartell abzustellen, können auch Kammern, Regulatoren und Unternehmer mit einem rechtlichen oder wirtschaftlichen Interesse stellen.
* **Die Höhe:** Das Gericht darf nie mehr verhängen, als beantragt ist.
* **Rechtskräftige Entscheidungen** über Verstöße, Geldbußen und Zusammenschlüsse stehen in der Ediktsdatei.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 36 und 37 (Justiz, VwGH, VfGH). 16 Ok 3/12 und 16 Ok 1/06 sind im Volltext gelesen.

* **OGH RS0120556** (16 Ok 1/06): Das Interesse besteht, wenn das Verhalten »eine unmittelbare rechtliche Wirkung auf die Rechtsstellung des Antragstellers besitzt« oder seine wirtschaftlichen Verhältnisse unmittelbar beeinflussen kann.
* **OGH RS0128248** (16 Ok 3/12, zur Fassung bis 28. Februar 2013): Maßnahmen nach § 16 Z 1 konnte damals jeder Unternehmer mit Interesse beantragen.
* **OGH RS0123090:** Eine Amtspartei muss keine »bestimmte Strafhöhe« fordern.
* **VwGH Ra 2015/03/0038** (zu einem Auskunftsbegehren, zu § 37 nur in der Begründung): Ein Beschluss, der wegen eines Rekurses »nicht in Rechtskraft erwachsen ist«, wird nicht in der Ediktsdatei veröffentlicht.

**Materialien** (Auslegungshilfe): ErläutRV 1804 BlgNR XXIV. GP zu §§ 36 und 37; ErläutRV 1522 BlgNR XXV. GP zu § 37; ErläutRV 951 BlgNR XXVII. GP zu §§ 28a, 36 und 37.

## Spannungen

### § 36 Abs 2a gegen § 28a Satz 2: Wer kann feststellen lassen, dass die Marktbeherrschung vorbei ist?
**Art:** Zwei Bestimmungen desselben Gesetzes passen wörtlich nicht zusammen.
**Wortlaut:** § 36 Abs 2a: „Zum Antrag auf eine Feststellung nach § 28a sind nur die Bundeswettbewerbsbehörde, der Bundeskartellanwalt und die durch bundesgesetzliche Vorschriften zur Regulierung bestimmter Wirtschaftszweige eingerichteten Behörden (Regulatoren) berechtigt.“ § 28a Satz 2 verlangt dagegen, dass der betroffene Unternehmer den Antrag stellt.
**Rechtsprechung:** Keine gefunden.
**Modell:** Der betroffene Unternehmer kann den Antrag stellen; § 28a Satz 2 ist die besondere Regel, und die Erläuterungen sagen es ausdrücklich. Ob auch die Behörden es können, ist `offen`.

## Befunde

* **Ein Mitbewerber kann ein Kartell abstellen lassen, aber keine Geldbuße beantragen** (`kartg_antrag_wer`).
* **Hat die Wettbewerbsbehörde einen Kronzeugen,** kann der Bundeskartellanwalt gegen diesen wegen desselben Verstoßes keine Geldbuße mehr beantragen (`kartg_antrag_kronzeuge`). Wegen anderer Verstöße kann er es.
* **Wer den Antrag zurücknimmt, beendet das Verfahren noch nicht** (`kartg_ruecknahme_frist`): Beide Amtsparteien haben 14 Tage, um es fortzusetzen.
* **Zwangsgelder und Aufträge an Banken** nennt § 37 nicht (`kartg_veroeffentlichung`).

## Auslegung

* **§ 36 Abs 5:** Die 14 Tage laufen für jede Amtspartei ab der Zustellung an sie. Es ist eine Frist im Verfahren, daher zählt der nächste Werktag, wenn sie an einem freien Tag endet.
* **§ 36 Abs 5, nach der Entscheidung ohne Rekurs:** Der Antrag kann nur „bis zur Entscheidung“ zurückgenommen werden, danach ist es `ausgeschlossen`.
* **§ 37 in der Fassung bis 30. April 2017:** Ob auch abweisende Entscheidungen über Verstöße und Geldbußen zu veröffentlichen waren, war nicht ausdrücklich geregelt (`offen`). Die Erläuterungen (ErläutRV 1522) sahen darin eine Änderung.
* **§ 37, Auftrag nach § 19 Abs 3:** Das Gericht trägt einer Bank auf, ein Verhalten „abzustellen“. Ob das eine Entscheidung „über die Abstellung einer Zuwiderhandlung“ ist, die zu veröffentlichen ist, sagt das Gesetz nicht. Eine Entscheidung dazu ist nicht gefunden (`offen`).
* **Alte Verfahren mit Entscheidung ab 10. September 2021:** Für einen Antrag vor dem 1. März 2013 ist nicht geregelt, ob die neue Fassung des § 37 gilt; das Modell antwortet `offen`.

## Zeitlicher Bereich

* § 36 Abs 1a und 2 gelten in dieser Fassung für Verfahren mit einem Antrag nach dem 28. Februar 2013 (§ 86 Abs 4), Abs 2a seit 10. September 2021 (§ 86 Abs 11).
* § 37: Ediktsdatei bei Anträgen nach dem 28. Februar 2013 (§ 86 Abs 4). Seit 1. Mai 2017 auch ab- und zurückweisende Entscheidungen und einstweilige Verfügungen (§ 86 Abs 6). Seit 10. September 2021 auch Zusagen, § 28a und geänderte Auflagen (§ 86 Abs 11).

## Nicht modelliert

* @nicht-modelliert p36/abs1: Der Grundsatz ist Hintergrund. Ausnahmen stehen bei der jeweiligen Regel, zum Beispiel in § 35d Abs 7.
* @nicht-modelliert p37/abs1/satz3: Welche Teile einer Entscheidung wegen Geschäftsgeheimnissen wegbleiben, bestimmt das Gericht im Einzelfall.
* @nicht-modelliert p37/abs2/satz1: Die Parteien dürfen vorher sagen, welche Teile nicht veröffentlicht werden sollen. Eine Frist nennt das Gesetz nicht, und ob das Gericht ihnen folgt, ist eine Einzelfrage.
* @nicht-modelliert p37/abs2/satz2: Über die Fassung, die veröffentlicht wird, entscheidet der Vorsitzende des Kartellgerichts mit Beschluss; das ist eine Regel über die Besetzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36, 37 KartG, OGH RS0120556, RS0128248, RS0123090, VwGH Ra 2015/03/0038 (Antragsrecht, Inhalt des Geldbußenantrags, Höhe, Zurücknahme, Veröffentlichung) | `kartg_antrag_wer`, `kartg_antrag_kronzeuge`, `kartg_antrag_uebergang`, `kartg_antrag_digital`, `kartg_geldbussenantrag_inhalt`, `kartg_nie_mehr_als_beantragt`, `kartg_ruecknahme`, `kartg_ruecknahme_frist`, `kartg_veroeffentlichung`, `kartg_veroeffentlichung_frueher`, `kartg_veroeffentlichung_inhalt`, `kartg_veroeffentlichung_abgeaendert`

namespace AustrianLawLean.KartG.AntragUndVeroeffentlichung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und ofBool)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Wer Anträge stellen darf (§ 36 Abs 2 bis 4) -/

/-- Wer den Antrag stellt. -/
inductive Antragsteller where
  /-- Die Bundeswettbewerbsbehörde (Amtspartei). -/
  | bundeswettbewerbsbehoerde
  /-- Der Bundeskartellanwalt (Amtspartei). `wegenKronzeugenBenachrichtigt`: Die Bundeswettbewerbsbehörde hat ihm mitgeteilt, dass sie diesen Unternehmer wegen des Verstoßes, um den es im Antrag geht, als Kronzeugen behandelt (Abs 3). -/
  | bundeskartellanwalt (wegenKronzeugenBenachrichtigt : Bool)
  /-- Eine Behörde, die einen Wirtschaftszweig reguliert, zum Beispiel die E-Control. -/
  | regulator
  /-- Wirtschaftskammer Österreich, Bundesarbeitskammer oder Präsidentenkonferenz der Landwirtschaftskammern. -/
  | kammer
  /-- Ein Unternehmer oder eine Unternehmervereinigung. `interesse`: rechtliches oder wirtschaftliches Interesse an der Entscheidung; bei § 28a Satz 2: Er ist der betroffene Unternehmer. -/
  | unternehmer (interesse : Wertung)
  /-- Jemand anderer, zum Beispiel ein Konsument. -/
  | anderer
  deriving DecidableEq, Repr

/-- Was beantragt wird. -/
inductive Antrag where
  /-- Prüfung eines Zusammenschlusses (§ 11). -/
  | pruefung
  /-- Geldbuße (§ 29). -/
  | geldbusse
  /-- Zwangsgeld (§ 35). -/
  | zwangsgeld
  /-- Nachträgliche Maßnahme wegen falscher Angaben (§ 16 Z 1). -/
  | massnahmeFalscheAngaben
  /-- Feststellung gegen einen Kronzeugen (§ 28 Abs 1a Z 1). -/
  | feststellungKronzeuge
  /-- Feststellung der Marktbeherrschung auf einem digitalen Markt (§ 28a Satz 1). -/
  | digitaleMarktmacht
  /-- Feststellung, dass sie nicht mehr besteht (§ 28a Satz 2). -/
  | digitaleMarktmachtVorbei
  /-- Alles andere, zum Beispiel Abstellung (§ 26) oder Maßnahmen wegen einer verletzten Auflage (§ 16 Z 2). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 36 Abs 4: Das allgemeine Antragsrecht.
    * @key p36/abs4/satz1, p36/abs4/z1, p36/abs4/z2, p36/abs4/z3, p36/abs4/z4 -/
def Antragsteller.allgemein : Antragsteller → Ausgang
  | .bundeswettbewerbsbehoerde | .bundeskartellanwalt _ | .regulator | .kammer => .besteht
  | .unternehmer interesse => folgeWenn interesse
  | .anderer => .nichtGeregelt

/-- § 36 Abs 2 bis 4: Kann diese Person den Antrag stellen? `eingebracht`: Tag des Antrags. `none`: Das Gesetz oder § 28a galt an diesem Tag noch nicht.
    * @key p36/abs2/satz1, p36/abs2a, p36/abs3 -/
def Antragsteller.antragsrecht (a : Antragsteller) (g : Antrag) (eingebracht : KalenderTag) : Option Ausgang :=
  let nurAmtsparteien : Ausgang := match a with
    | .bundeswettbewerbsbehoerde => .besteht
    | .bundeskartellanwalt benachrichtigt => if g = .geldbusse && benachrichtigt then .ausgeschlossen else .besteht
    | _ => .ausgeschlossen
  let vor2021 := eingebracht.val.lt (kt 2021 9 10).val
  if eingebracht.val.lt (kt 2006 1 1).val then none else match g with
  | .pruefung | .geldbusse | .zwangsgeld => some nurAmtsparteien
  | .massnahmeFalscheAngaben | .feststellungKronzeuge => some (if eingebracht.val.lt (kt 2013 3 1).val then a.allgemein else nurAmtsparteien)
  | .digitaleMarktmacht => if vor2021 then none else some (if a = .regulator then .besteht else nurAmtsparteien)
  | .digitaleMarktmachtVorbei => if vor2021 then none else some (match a with
    | .unternehmer betroffen => match betroffen with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen
    | .bundeswettbewerbsbehoerde | .bundeskartellanwalt _ | .regulator => .offen
    | .kammer | .anderer => .ausgeschlossen)
  | .sonstiger => some a.allgemein

/-- Ein geschädigter Mitbewerber kann beantragen, dass ein Kartell abgestellt wird. Eine Geldbuße, ein Zwangsgeld oder die Prüfung eines Zusammenschlusses kann er nicht beantragen, auch die Kammern nicht. -/
theorem kartg_antrag_wer :
    (Antragsteller.unternehmer .ja).antragsrecht .sonstiger (kt 2026 12 25) = some .besteht ∧ (Antragsteller.unternehmer .nein).antragsrecht .sonstiger (kt 2026 12 25) = some .nichtGeregelt ∧ (Antragsteller.unternehmer .offen).antragsrecht .sonstiger (kt 2026 12 25) = some .offen ∧ Antragsteller.anderer.antragsrecht .sonstiger (kt 2026 12 25) = some .nichtGeregelt ∧
    ([.pruefung, .geldbusse, .zwangsgeld] : List Antrag).all (fun g => (Antragsteller.unternehmer .ja).antragsrecht g (kt 2026 12 25) = some .ausgeschlossen && Antragsteller.kammer.antragsrecht g (kt 2026 12 25) = some .ausgeschlossen && Antragsteller.regulator.antragsrecht g (kt 2026 12 25) = some .ausgeschlossen && Antragsteller.bundeswettbewerbsbehoerde.antragsrecht g (kt 2026 12 25) = some .besteht) = true ∧
    ([.regulator, .kammer, .bundeswettbewerbsbehoerde, .bundeskartellanwalt true] : List Antragsteller).all (fun a => a.antragsrecht .sonstiger (kt 2006 1 1) = some .besteht) = true ∧ Antragsteller.kammer.antragsrecht .sonstiger (kt 2005 12 31) = none := by
  decide

/-- Behandelt die Bundeswettbewerbsbehörde einen Unternehmer als Kronzeugen und hat sie das mitgeteilt, kann der Bundeskartellanwalt gegen ihn wegen dieses Verstoßes keine Geldbuße beantragen. Andere Anträge bleiben ihm, auch eine Geldbuße wegen eines anderen Verstoßes, den die Mitteilung nicht betrifft. -/
theorem kartg_antrag_kronzeuge :
    (Antragsteller.bundeskartellanwalt true).antragsrecht .geldbusse (kt 2026 12 25) = some .ausgeschlossen ∧ (Antragsteller.bundeskartellanwalt false).antragsrecht .geldbusse (kt 2026 12 25) = some .besteht ∧ (Antragsteller.bundeskartellanwalt true).antragsrecht .feststellungKronzeuge (kt 2026 12 25) = some .besteht ∧ (Antragsteller.bundeskartellanwalt true).antragsrecht .zwangsgeld (kt 2026 12 25) = some .besteht := by
  decide

/-- Bis 28. Februar 2013 konnte auch ein Mitbewerber nachträgliche Maßnahmen wegen falscher Angaben beantragen. Seit 1. März 2013 können es nur die Amtsparteien. -/
theorem kartg_antrag_uebergang :
    (Antragsteller.unternehmer .ja).antragsrecht .massnahmeFalscheAngaben (kt 2013 2 28) = some .besteht ∧ (Antragsteller.unternehmer .ja).antragsrecht .massnahmeFalscheAngaben (kt 2013 3 1) = some .ausgeschlossen ∧ (Antragsteller.unternehmer .ja).antragsrecht .feststellungKronzeuge (kt 2013 3 1) = some .ausgeschlossen ∧ Antragsteller.bundeswettbewerbsbehoerde.antragsrecht .massnahmeFalscheAngaben (kt 2013 3 1) = some .besteht := by
  decide

/-- Dass eine Plattform marktbeherrschend ist, können nur die Amtsparteien und die Regulatoren feststellen lassen. Dass sie es nicht mehr ist, kann die Plattform selbst beantragen, ein anderer Unternehmer nicht. -/
theorem kartg_antrag_digital :
    Antragsteller.regulator.antragsrecht .digitaleMarktmacht (kt 2021 9 10) = some .besteht ∧ Antragsteller.regulator.antragsrecht .digitaleMarktmacht (kt 2021 9 9) = none ∧ Antragsteller.bundeswettbewerbsbehoerde.antragsrecht .digitaleMarktmacht (kt 2026 12 25) = some .besteht ∧ (Antragsteller.unternehmer .ja).antragsrecht .digitaleMarktmacht (kt 2026 12 25) = some .ausgeschlossen ∧ Antragsteller.kammer.antragsrecht .digitaleMarktmacht (kt 2026 12 25) = some .ausgeschlossen ∧
    (Antragsteller.unternehmer .ja).antragsrecht .digitaleMarktmachtVorbei (kt 2021 9 10) = some .besteht ∧ (Antragsteller.unternehmer .ja).antragsrecht .digitaleMarktmachtVorbei (kt 2021 9 9) = none ∧ (Antragsteller.unternehmer .nein).antragsrecht .digitaleMarktmachtVorbei (kt 2026 12 25) = some .ausgeschlossen ∧ (Antragsteller.unternehmer .offen).antragsrecht .digitaleMarktmachtVorbei (kt 2026 12 25) = some .offen ∧ Antragsteller.regulator.antragsrecht .digitaleMarktmachtVorbei (kt 2026 12 25) = some .offen ∧ Antragsteller.kammer.antragsrecht .digitaleMarktmachtVorbei (kt 2026 12 25) = some .ausgeschlossen := by
  decide

/-! ## Der Antrag auf eine Geldbuße (§ 36 Abs 1a, Abs 2 Satz 2) -/

/-- Was im Antrag stehen muss. -/
inductive Inhalt where
  /-- Ein bestimmtes Begehren: was das Gericht aussprechen soll. -/
  | begehren
  /-- Gegen wen er sich richtet. -/
  | belangte
  /-- Die näheren Umstände des Verstoßes. -/
  | umstaende
  /-- Zusammenfassung der Ermittlungen. -/
  | ermittlungsergebnisse
  /-- Die Beweise, die das Gericht aufnehmen soll. -/
  | beweise
  /-- Die Begründung für einen bestimmten Betrag. -/
  | begruendungDerHoehe
  deriving DecidableEq, Repr

/-- § 36 Abs 1a: Was muss ein Antrag auf eine Geldbuße enthalten? `bestimmteHoehe`: Es wird ein bestimmter Betrag beantragt. Für Anträge vor dem 1. März 2013 stand dazu nichts im Gesetz.
    * @key p36/abs1a/satz1, p36/abs1a/satz2, p36/abs1a/satz3 -/
def geldbussenantragInhalt (eingebracht : KalenderTag) (bestimmteHoehe : Bool) : List Inhalt :=
  if eingebracht.val.lt (kt 2013 3 1).val then [] else [.begehren, .belangte, .umstaende, .ermittlungsergebnisse, .beweise] ++ if bestimmteHoehe then [.begruendungDerHoehe] else []

/-- Der Antrag muss ein bestimmtes Begehren enthalten und sagen, wer was getan hat, was ermittelt wurde und welche Beweise es gibt. Einen bestimmten Betrag muss er nicht nennen; nennt er einen, muss er ihn begründen. -/
theorem kartg_geldbussenantrag_inhalt :
    geldbussenantragInhalt (kt 2013 3 1) false = [.begehren, .belangte, .umstaende, .ermittlungsergebnisse, .beweise] ∧ geldbussenantragInhalt (kt 2013 3 1) true = [.begehren, .belangte, .umstaende, .ermittlungsergebnisse, .beweise, .begruendungDerHoehe] ∧ geldbussenantragInhalt (kt 2013 2 28) true = [] := by
  decide

/-- § 36 Abs 2 Satz 2: Der höchste Betrag in Cent, den das Gericht verhängen darf. `beantragtCent = none`: Es ist kein bestimmter Betrag beantragt. `gesetzlichCent`: Höchstbetrag nach § 29 oder § 35.
    * @key p36/abs2/satz2 -/
def hoechstensCent (beantragtCent : Option Nat) (gesetzlichCent : Nat) : Nat :=
  match beantragtCent with
  | some b => min b gesetzlichCent
  | none => gesetzlichCent

/-- Bei 50 Millionen Euro Umsatz ist wegen eines Kartells eine Geldbuße bis 5 Millionen möglich. Sind 2 Millionen beantragt, darf das Gericht nicht darüber gehen. Ist kein Betrag genannt, bleibt es bei 5 Millionen; mehr geht auch auf Antrag nicht. -/
theorem kartg_nie_mehr_als_beantragt :
    hoechstensCent (some 200000000) (Geldbusse.hoechstbetragCent .kartellverbot 5000000000) = 200000000 ∧ hoechstensCent none (Geldbusse.hoechstbetragCent .kartellverbot 5000000000) = 500000000 ∧ hoechstensCent (some 900000000) (Geldbusse.hoechstbetragCent .kartellverbot 5000000000) = 500000000 ∧
    ∀ b g, hoechstensCent (some b) g ≤ b ∧ hoechstensCent (some b) g ≤ g := by
  refine ⟨by decide, by decide, by decide, fun b g => ?_⟩
  simp only [hoechstensCent]; omega

/-! ## Den Antrag zurücknehmen (§ 36 Abs 5) -/

/-- Wie weit das Verfahren ist. -/
inductive Verfahrensstand where
  /-- Das Kartellgericht hat noch nicht entschieden. -/
  | vorEntscheidung
  /-- Es hat entschieden, ein zulässiger Rekurs ist erhoben. `gegnerStimmtZu`, `amtsparteienStimmenZu`: Zustimmung zur Zurücknahme. -/
  | rekurs (gegnerStimmtZu amtsparteienStimmenZu : Bool)
  /-- Es hat entschieden, und es gibt keinen Rekurs zu diesem Teil, oder auch über den Rekurs ist entschieden. -/
  | entschieden
  deriving DecidableEq, Repr

/-- § 36 Abs 5: Kann der Antrag zurückgenommen werden?
    * @key p36/abs5/satz1, p36/abs5/satz2 -/
def Verfahrensstand.ruecknahme : Verfahrensstand → Ausgang
  | .vorEntscheidung => .besteht
  | .rekurs gegner amtsparteien => if gegner && amtsparteien then .besteht else .ausgeschlossen
  | .entschieden => .ausgeschlossen

/-- Vor der Entscheidung kann der Antrag jederzeit zurückgenommen werden. Im Rekurs müssen der Gegner und die Amtsparteien zustimmen. -/
theorem kartg_ruecknahme :
    Verfahrensstand.vorEntscheidung.ruecknahme = .besteht ∧ (Verfahrensstand.rekurs true true).ruecknahme = .besteht ∧ (Verfahrensstand.rekurs true false).ruecknahme = .ausgeschlossen ∧ (Verfahrensstand.rekurs false true).ruecknahme = .ausgeschlossen ∧ Verfahrensstand.entschieden.ruecknahme = .ausgeschlossen := by
  decide

/-- § 36 Abs 5 Satz 1: Ist das Verfahren am Tag `heute` durch die Zurücknahme beendet? `amtsparteien`: für jede der beiden der Tag, an dem ihr die Zurücknahme zugestellt wurde, und der Tag, an dem sie die Fortsetzung beantragt hat. `nein`: Es wird fortgesetzt. `offen`: Eine Frist von 14 Tagen läuft noch.
    * @key p36/abs5/satz1 -/
def durchRuecknahmeBeendet (k : Fristkalender) (amtsparteien : List (KalenderTag × Option KalenderTag)) (heute : KalenderTag) : Wertung :=
  let ende (z : KalenderTag) := tagesfristEnde k z.val.toTag 14
  if amtsparteien.any (fun (z, f) => f.any fun t => t.val.toTag ≤ ende z && t.val.le heute.val) then .nein
  else if amtsparteien.any (fun (z, _) => heute.val.toTag ≤ ende z) then .offen else .ja

/-- Die Zurücknahme wird am 2. März 2026 der Wettbewerbsbehörde und am 4. März dem Bundeskartellanwalt zugestellt. Bis 18. März kann das Verfahren noch fortgesetzt werden, am 19. ist es beendet. Beantragt der Bundeskartellanwalt am 18. die Fortsetzung, geht es weiter; am 19. ist es zu spät. -/
theorem kartg_ruecknahme_frist :
    let b := kt 2026 3 2
    let a := kt 2026 3 4
    durchRuecknahmeBeendet kalender2026 [(b, none), (a, none)] (kt 2026 3 18) = .offen ∧ durchRuecknahmeBeendet kalender2026 [(b, none), (a, none)] (kt 2026 3 19) = .ja ∧
    durchRuecknahmeBeendet kalender2026 [(b, none), (a, some (kt 2026 3 18))] (kt 2026 3 19) = .nein ∧ durchRuecknahmeBeendet kalender2026 [(b, none), (a, some (kt 2026 3 19))] (kt 2026 3 19) = .ja ∧ durchRuecknahmeBeendet kalender2026 [(b, some (kt 2026 3 17)), (a, none)] (kt 2026 3 19) = .ja ∧ durchRuecknahmeBeendet kalender2026 [(b, some (kt 2026 3 16)), (a, none)] (kt 2026 3 15) = .offen := by
  decide

/-! ## Veröffentlichung (§ 37) -/

/-- Worüber entschieden wurde. -/
inductive Entscheidung where
  /-- Abstellung eines Verstoßes (§ 26). -/
  | abstellung
  /-- Feststellung eines Verstoßes (§ 28 Abs 1). -/
  | feststellung
  /-- Geldbuße (§ 29). -/
  | geldbusse
  /-- Prüfungsantrag (§ 11). -/
  | pruefung
  /-- Nachträgliche Maßnahme (§ 16). -/
  | massnahme
  /-- Antrag auf eine einstweilige Verfügung (§ 48). -/
  | einstweiligeVerfuegung
  /-- Feststellung einer marktbeherrschenden Stellung (§ 28a). -/
  | marktmacht
  /-- Annahme von Zusagen (§ 27). -/
  | zusage
  /-- Änderung oder Aufhebung von Auflagen oder Beschränkungen (§ 12 Abs 3 Satz 2). -/
  | auflagenGeaendert
  /-- Auftrag an den Erwerber von Anteilen, ein Verhalten abzustellen (§ 19 Abs 3). -/
  | auftragAnErwerber
  /-- Anderes, zum Beispiel ein Zwangsgeld oder eine Feststellung nach § 28 Abs 2. -/
  | andere
  deriving DecidableEq, Repr

/-- Wie die Entscheidung veröffentlicht wird. -/
inductive Weg where
  /-- Das Gericht muss sie in die Ediktsdatei aufnehmen. -/
  | ediktsdatei
  /-- Alte Fassung: Die obsiegende Partei kann mit berechtigtem Interesse beantragen, dass sie auf Kosten des Gegners veröffentlicht wird. -/
  | durchObsiegendePartei
  /-- § 37 sieht keine Veröffentlichung vor. -/
  | nichtVorgesehen
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 37 Abs 1: Wie wird eine Entscheidung veröffentlicht? `eingeleitet`: Tag des verfahrenseinleitenden Antrags. `erlassen`: Tag der Entscheidung. `stattgebend`: Dem Antrag wurde stattgegeben. `none`: Die Entscheidung läge vor dem Antrag oder vor dem Inkrafttreten.
    * @key p37/abs1/satz1 -/
def Entscheidung.veroeffentlichung (e : Entscheidung) (eingeleitet erlassen : KalenderTag) (rechtskraeftig stattgebend : Bool) : Option Weg :=
  let verstoss := e = .abstellung || e = .feststellung || e = .geldbusse
  let seit2021 := e = .marktmacht || e = .zusage || e = .auflagenGeaendert
  if erlassen.val.lt eingeleitet.val || erlassen.val.lt (kt 2006 1 1).val then none
  else some (
    if e = .andere then .nichtVorgesehen
    else if e = .auftragAnErwerber then
      if !rechtskraeftig && (kt 2013 3 1).val.le eingeleitet.val then .nichtVorgesehen else .offen
    else if eingeleitet.val.lt (kt 2013 3 1).val then
      if (kt 2021 9 10).val.le erlassen.val then .offen else if verstoss then .durchObsiegendePartei else .nichtVorgesehen
    else if !rechtskraeftig then .nichtVorgesehen
    else if seit2021 then
      if erlassen.val.lt (kt 2021 9 10).val then .nichtVorgesehen else if stattgebend || e = .marktmacht then .ediktsdatei else .offen
    else if erlassen.val.lt (kt 2017 5 1).val then
      if e = .einstweiligeVerfuegung then .nichtVorgesehen else if verstoss && !stattgebend then .offen else .ediktsdatei
    else .ediktsdatei)

/-- Heute kommt jede rechtskräftige Entscheidung über einen Verstoß, eine Geldbuße oder einen Zusammenschluss in die Ediktsdatei, auch wenn der Antrag abgewiesen wurde. Vor der Rechtskraft geschieht das nicht. Ein Zwangsgeld nennt § 37 nicht. Bei einem Auftrag an eine Bank nach § 19 ist es offen. -/
theorem kartg_veroeffentlichung :
    ([.abstellung, .feststellung, .geldbusse, .pruefung, .massnahme, .einstweiligeVerfuegung, .marktmacht] : List Entscheidung).all (fun e => e.veroeffentlichung (kt 2025 3 3) (kt 2026 3 2) true true = some .ediktsdatei && e.veroeffentlichung (kt 2025 3 3) (kt 2026 3 2) true false = some .ediktsdatei && e.veroeffentlichung (kt 2025 3 3) (kt 2026 3 2) false true = some .nichtVorgesehen) = true ∧
    ([.zusage, .auflagenGeaendert] : List Entscheidung).all (fun e => e.veroeffentlichung (kt 2025 3 3) (kt 2026 3 2) true true = some .ediktsdatei && e.veroeffentlichung (kt 2025 3 3) (kt 2026 3 2) true false = some .offen) = true ∧
    Entscheidung.andere.veroeffentlichung (kt 2025 3 3) (kt 2026 3 2) true true = some .nichtVorgesehen ∧ Entscheidung.geldbusse.veroeffentlichung (kt 2026 3 3) (kt 2026 3 2) true true = none ∧
    Entscheidung.auftragAnErwerber.veroeffentlichung (kt 2025 3 3) (kt 2026 3 2) true true = some .offen ∧ Entscheidung.auftragAnErwerber.veroeffentlichung (kt 2025 3 3) (kt 2026 3 2) false true = some .nichtVorgesehen ∧ Entscheidung.auftragAnErwerber.veroeffentlichung (kt 2013 3 1) (kt 2014 3 3) false true = some .nichtVorgesehen ∧ Entscheidung.auftragAnErwerber.veroeffentlichung (kt 2013 2 28) (kt 2014 3 3) false true = some .offen := by
  decide

/-- Bei Anträgen bis 28. Februar 2013 konnte nur die obsiegende Partei die Veröffentlichung verlangen. Danach kam die Ediktsdatei, zuerst nicht für einstweilige Verfügungen, und für Zusagen erst ab 10. September 2021. -/
theorem kartg_veroeffentlichung_frueher :
    ([.abstellung, .feststellung, .geldbusse] : List Entscheidung).all (fun e => e.veroeffentlichung (kt 2013 2 28) (kt 2014 3 3) true true = some .durchObsiegendePartei) = true ∧ Entscheidung.marktmacht.veroeffentlichung (kt 2020 3 2) (kt 2021 9 9) true true = some .nichtVorgesehen ∧
    Entscheidung.geldbusse.veroeffentlichung (kt 2013 2 28) (kt 2014 3 3) true true = some .durchObsiegendePartei ∧ Entscheidung.pruefung.veroeffentlichung (kt 2013 2 28) (kt 2014 3 3) true true = some .nichtVorgesehen ∧ Entscheidung.geldbusse.veroeffentlichung (kt 2013 3 1) (kt 2014 3 3) true true = some .ediktsdatei ∧ Entscheidung.geldbusse.veroeffentlichung (kt 2013 2 28) (kt 2021 9 10) true true = some .offen ∧ Entscheidung.geldbusse.veroeffentlichung (kt 2013 2 28) (kt 2021 9 9) true true = some .durchObsiegendePartei ∧
    Entscheidung.geldbusse.veroeffentlichung (kt 2015 3 2) (kt 2017 4 30) true false = some .offen ∧ Entscheidung.geldbusse.veroeffentlichung (kt 2015 3 2) (kt 2017 5 1) true false = some .ediktsdatei ∧ Entscheidung.pruefung.veroeffentlichung (kt 2015 3 2) (kt 2017 4 30) true false = some .ediktsdatei ∧ Entscheidung.einstweiligeVerfuegung.veroeffentlichung (kt 2015 3 2) (kt 2017 4 30) true true = some .nichtVorgesehen ∧ Entscheidung.einstweiligeVerfuegung.veroeffentlichung (kt 2015 3 2) (kt 2017 5 1) true true = some .ediktsdatei ∧
    Entscheidung.zusage.veroeffentlichung (kt 2020 3 2) (kt 2021 9 9) true true = some .nichtVorgesehen ∧ Entscheidung.zusage.veroeffentlichung (kt 2020 3 2) (kt 2021 9 10) true true = some .ediktsdatei ∧ Entscheidung.geldbusse.veroeffentlichung (kt 2005 3 1) (kt 2005 12 31) true true = none ∧ Entscheidung.geldbusse.veroeffentlichung (kt 2006 1 1) (kt 2006 1 1) true true = some .durchObsiegendePartei := by
  decide

/-- Was in der Ediktsdatei stehen muss. -/
inductive Angabe where
  /-- Die Beteiligten. -/
  | beteiligte
  /-- Der wesentliche Inhalt der Entscheidung. -/
  | wesentlicherInhalt
  /-- Die verhängten Sanktionen, zum Beispiel die Höhe der Geldbuße. -/
  | sanktionen
  deriving DecidableEq, Repr

/-- § 37 Abs 1 Satz 2: Was die Veröffentlichung angeben muss. `sanktionVerhaengt`: Die Entscheidung verhängt eine Sanktion.
    * @key p37/abs1/satz2 -/
def veroeffentlichungInhalt (sanktionVerhaengt : Bool) : List Angabe :=
  [.beteiligte, .wesentlicherInhalt] ++ if sanktionVerhaengt then [.sanktionen] else []

/-- Die Ediktsdatei nennt die beteiligten Unternehmen und bei einer Geldbuße auch deren Höhe. -/
theorem kartg_veroeffentlichung_inhalt :
    veroeffentlichungInhalt true = [.beteiligte, .wesentlicherInhalt, .sanktionen] ∧ veroeffentlichungInhalt false = [.beteiligte, .wesentlicherInhalt] := by
  decide

/-- Welches Gericht die veröffentlichte Entscheidung getroffen hat. -/
inductive Gericht where
  /-- Das Kartellgericht (Oberlandesgericht Wien). -/
  | kartellgericht
  /-- Das Kartellobergericht (Oberster Gerichtshof). -/
  | kartellobergericht
  deriving DecidableEq, Repr

/-- § 37 Abs 1 Satz 4: Wessen Entscheidung wird veröffentlicht? `rekurs = none`: Es gab keinen Rekurs. Sonst: Hat das Kartellobergericht die Entscheidung abgeändert?
    * @key p37/abs1/satz4 -/
def zuVeroeffentlichen (rekurs : Option Bool) : Gericht :=
  if rekurs = some true then .kartellobergericht else .kartellgericht

/-- Senkt das Kartellobergericht eine Geldbuße, wird seine Entscheidung veröffentlicht. Bestätigt es sie, bleibt es bei der des Kartellgerichts. -/
theorem kartg_veroeffentlichung_abgeaendert :
    zuVeroeffentlichen (some true) = .kartellobergericht ∧ zuVeroeffentlichen (some false) = .kartellgericht ∧ zuVeroeffentlichen none = .kartellgericht := by
  decide

end AustrianLawLean.KartG.AntragUndVeroeffentlichung

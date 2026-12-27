import AustrianLawLean.ABGB.VerjaehrungHemmung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Alternative-Streitbeilegung-Gesetz (AStG): Hemmung der Verjährung durch die Beschwerde (§ 18)

Quelle: RIS, Alternative-Streitbeilegung-Gesetz (AStG), BGBl. I Nr. 105/2015, Gesetzesnummer 20009242, Fassung vom
16. Dezember 2026, CC BY 4.0: § 12 (`NOR40173793`), § 17 (`NOR40173798`), § 18 (`NOR40173799`), in dieser Form seit 14. August 2015, anzuwenden
seit 9. Jänner 2016 (§ 31 Abs 1).

**§ 18 AStG** (`NOR40173799`): „Das Einbringen einer Beschwerde und die gehörige Fortsetzung eines Verfahrens vor einer
zuständigen AS-Stelle hemmen Anfang und Fortlauf der Verjährung sowie sonstiger Fristen zur Geltendmachung der vom Verfahren
betroffenen Rechte und Ansprüche.“

**§ 12 Abs 1 AStG** (`NOR40173793`): „Das Verfahren wird mit dem Einlangen der Beschwerde des Verbrauchers bei der zuständigen AS-Stelle
eingeleitet.“ **§ 17 Abs 2 AStG** (`NOR40173798`): „Mit Mitteilung des Ergebnisses gilt das Verfahren als beendet.“

**§ 22 Abs 1 ZivMediatG** (Zivilrechts-Mediations-Gesetz, BGBl. I Nr. 29/2003, Gesetzesnummer 20002753, § 22: `NOR40041427`, in dieser Form seit 1. Mai 2004;
Vorbild des § 18 AStG): „Der Beginn und die gehörige Fortsetzung einer Mediation durch einen eingetragenen Mediator hemmen Anfang und Fortlauf der Verjährung sowie
sonstiger Fristen zur Geltendmachung der von der Mediation betroffenen Rechte und Ansprüche.“ Dieselbe Doppelstruktur wie in § 18 AStG: Beide Vorschriften lassen Beginn
(dort: Einbringen) und gehörige Fortsetzung zusammen Anfang und Fortlauf hemmen und sagen nicht, was gilt, wenn die Fortsetzung fehlt (zu `Lesart` unten).

## Materialien

Erläuterungen zur Regierungsvorlage, ErläutRV 697 BlgNR XXV. GP (zu BGBl. I Nr. 105/2015), gelesen am 16. 12. 2026 auf parlament.gv.at
(`https://www.parlament.gv.at/dokument/XXV/I/697/fnameorig_423840.html`):

* **Zu § 18, Punkt 1:** ‚Schon im Rahmen der Verhandlungen der ADR-Richtlinie war es Österreich ein großes Anliegen, sicherzustellen, dass potentielle Parteien eines AS-Verfahrens, das nicht zu einer Lösung führt, in Hinblick auf ein etwaig anschließendes Gerichtsverfahren keine Hindernisse zu gewärtigen haben.‘ Art 12 der ADR-Richtlinie verlange, dass die Parteien nicht gehindert werden, ein Gerichtsverfahren einzuleiten, ‚weil Verjährungsfristen während des Verfahrens abgelaufen sind‘; Modell sei Art 8 der Mediationsrichtlinie 2008/52/EG.
* **Zu § 18, Punkt 2:** ‚Die gegenständliche Regelung knüpft an § 22 ZivilrechtsmediationsG an und etabliert für die vom Verfahren betroffenen
  Rechte und Ansprüche beider Parteien eine Fortlaufhemmung, die ihren Anfang mit Einbringen der Beschwerde (vgl. dazu die Ausführungen zu
  § 12) bei einer zuständigen AS-Stelle nimmt und bis zur Beendigung des Verfahrens (vgl. dazu § 17) besteht. Die Regelung bezieht sich auf
  Verjährungsfristen, aber auch auf Ausschluss-(Präklusiv-)Fristen, nicht jedoch auf verfahrensrechtliche Fristen.‘
* **Zu § 12, Punkt 2:** ‚Die Hemmung der Verjährung (vgl. dazu § 18) tritt allerdings jedenfalls bereits mit dem Einlangen der Beschwerde ein.
  Unter Umständen fallen der Zeitpunkt des Eintritts der Hemmung und jener, der die 90-tägige Frist auslöst, auseinander.‘
* **Zu § 17:** ‚Nach § 17 Abs. 2 endet mit der wirksamen Mitteilung des Ergebnisses (vgl. dazu § 14) das Verfahren und damit auch die Hemmung
  der Rechte und Ansprüche im Sinne des § 18.‘

**Was sie belegen:** Die Hemmung beginnt mit dem Einlangen der Beschwerde (nicht erst, wenn sie vollständig ist) und endet mit der Mitteilung des
Ergebnisses; sie ist eine einheitliche Fortlaufshemmung. **Was sie nicht sagen:** was gilt, wenn das Verfahren nach dem Einbringen nicht gehörig
fortgesetzt wird. Diese Frage (Issue #993) entscheidet das Modell nicht. Das Anliegen aus Punkt 1 (die Parteien sollen nicht durch den Ablauf von
Verjährungsfristen während des Verfahrens an der Klage gehindert werden, Art 12 ADR-Richtlinie) spricht eher für die weite Lesart (`Lesart.abEinbringen`),
entscheidet aber nichts: Es sagt nicht, wie die Hemmung bei einem nicht gehörig betriebenen Verfahren zu behandeln ist.

## Rechtsprechung

Zu § 18 AStG und zum Vorbild § 22 ZivMediatG nicht gefunden. Abfragen am 16. 12. 2026 mit `ris.py judikatur`: Normen „AStG §18“, „ZivMediatG §22“,
„ZivMediatG“, „PFAG“ (Justiz) je 0 Treffer; Volltext „Alternative-Streitbeilegung-Gesetz“ Justiz, VwGH und VfGH je 0 Treffer, BVwG 11 Treffer (die
zehn gelesenen betreffen Gerichtsgebühren, keiner nennt § 18); Volltext ‚Mediation Verjährung‘ (Justiz) 0 Treffer. Aus dem allgemeinen
Verjährungsrecht:

* **RS0117534** (zu § 1495 ABGB): »§ 1495 ABGB normiert eine Fortlaufshemmung. Sie hindert also Beginn und Lauf der Verjährung.« Eine
  Fortlaufshemmung hat danach beide Wirkungen, die § 18 nennt: Eine Frist, die noch nicht läuft, beginnt nicht (Anfang), eine laufende steht still
  (Fortlauf). Die Übertragung auf § 18 AStG ist **Analogie**.
* **RS0017550** (zu § 903 ABGB): »Die Bestimmung des § 903 letzter Satz ABGB ist ausdehnend auch auf Verjährungsfristen anzuwenden (abweichend von
  3 Ob 348/58 […])« (so auch `ABGB/VerjaehrungHemmung.lean`). Fällt das Ende der Frist auf einen Sonntag oder anerkannten Feiertag, endet sie am nächsten Werktag;
  nach der Voreinstellung des Zivilrechts (Art 5 EuFrÜb) gilt dasselbe für den Samstag. Das Modul schiebt das Ende deshalb so wie `ABGB.VerjaehrungHemmung.endeZivil`
  (`zivilEnde`). Die Übertragung auf die Verjährungs- und Präklusivfristen, die § 18 AStG hemmt, ist **Analogie** (der Rechtssatz nennt Verjährungsfristen, nicht Ausschlussfristen).
* **RS0034849** (zu § 1497 ABGB): »Eine gehörige Fortsetzung ist nicht anzunehmen, wenn der Kläger eine ungewöhnliche Untätigkeit an den Tag legt
  und damit zum Ausdruck bringt, dass ihm an der Erreichung seines Prozesszieles nichts gelegen ist.« Das gilt für die Klage; für die
  Schlichtung ist es nur **Analogie**, kein Rechtssatz zu § 18 AStG.

## Was das Modul rechnet (Lesarten)

* **Anfang und Fortlauf getrennt (`Wirkung`):** Langt die Beschwerde ein, bevor die Frist zu laufen beginnt, und dauert die Hemmung über diesen
  Tag hinaus, beginnt die Frist erst mit dem Ende der Hemmung und läuft dann voll (`anfangshemmung_ende`). Langt sie während der laufenden Frist
  ein, verlängert sich das Ende um die gehemmten Tage (`fortlaufshemmung_ende`). Langt sie nach dem Ende ein, ändert sie nichts
  (`keine_wirkung_ende`). Die Rechnung ist die von `ABGB.VerjaehrungHemmung.hemmungsEnde` (gehemmt sind der erste und der letzte Tag des
  Zeitraums und alle dazwischen; ob der Rest in Tagen zu rechnen ist, regelt das Gesetz nicht).
* **Zwei Lesarten, wenn die gehörige Fortsetzung fehlt (`Lesart`):** Nach `Lesart.kumulativ` sind Einbringen **und** gehörige Fortsetzung
  Voraussetzung jeder Hemmung (gestützt auf das „und“ im Wortlaut): Fehlt die Fortsetzung, gab es nie eine Hemmung. Nach
  `Lesart.abEinbringen` tritt die Hemmung mit dem Einlangen ein (‚jedenfalls bereits mit dem Einlangen der Beschwerde‘, zu § 12) und endet, wenn
  das Verfahren nicht mehr gehörig fortgesetzt wird. Das Modell rechnet beide und gibt dazwischen `offen`.
* **Das Ende an einem freien Tag (`zivilEnde`, `spanne`):** Der rechnerische letzte Tag der Frist (mit der Hemmung) rückt, wenn er auf einen Samstag, Sonntag oder
  Feiertag fällt, auf den nächsten Werktag, wie in `ABGB.VerjaehrungHemmung` (`endeZivil`, § 903 Satz 3 ABGB nach RS0017550 und Art 5 EuFrÜb). Beim Karfreitag ist das Ende
  offen (Notifikation, `Ende.offen`). Die Lesarten und die Verschiebung werden zusammen zur Spanne `[frühestes, spätestes Ende]`; innerhalb davon ist die Klage `offen`.
* **Nicht als Lesart gerechnet:** Dass schon das Einbringen den Anfang hemme und erst die gehörige Fortsetzung den Fortlauf. Die Materialien sprechen
  von einer einzigen Fortlaufhemmung, die mit dem Einbringen beginnt.

## Befunde

* **Bei gehöriger Fortsetzung gehen die Lesarten gleich aus (`lesarten_gleich_bei_gehoeriger_fortsetzung`).** Auch bei unzuständiger Stelle
  (`unzustaendig_keine_hemmung`: keine Hemmung, gleich wie es um die Fortsetzung steht).
* **Wann sie auseinandergehen (`lesarten_unterscheiden_fortlauf`):** Ist das Verfahren nicht gehörig fortgesetzt worden und langte die Beschwerde in
  der laufenden Frist ein, endet die Frist nach der zweiten Lesart um genau die Tage vom Einlangen bis zum letzten Tag der gehörigen Fortsetzung
  später. Beginnt die Frist erst während des Verfahrens, gehen sie nur auseinander, wenn das Verfahren an diesem Tag noch gehörig
  betrieben wurde (`hemmung_anfang_beispiele`).
* **Die Beschwerde verkürzt die Frist nie, und die strenge Lesart ist nie günstiger (`lesarten_geordnet`).**
* **Wer die Wertung entscheidet, verfeinert nur (`nicht_verjaehrt_monoton`).**

## Nicht modelliert

* Ob das Verfahren im Einzelfall gehörig fortgesetzt wurde (Wertung) und welche Rechte „vom Verfahren betroffen“ sind.
* Die Hemmung sonstiger Fristen, die nicht in Jahren laufen (§ 18 erfasst sie).
* **Beschwerde am Tag nach einem freien rechnerischen Ende:** `wirkung` vergleicht den Tag des Einlangens mit dem rechnerischen Ende. Fällt dieses auf einen
  freien Tag (Beispiel: Frist ab 31. Jänner 2024, rechnerisch Sonntag, 31. Jänner 2027), endet die Frist erst am Montag, und eine Beschwerde an diesem Montag
  langt noch in der Frist ein und hemmt (`zivilEnde`). Das Modell sagt dort „keine Wirkung“ und das Ende am Montag. Nur die Verschiebung des Endes, nicht die des
  Einlangens, ist gerechnet.
* Die gleich lautende Hemmung des § 6 Abs 3 PFAG (`EisbBFG/Schlichtung.lean`, dort nach der strengen Lesart).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 17, 18 AStG, § 22 ZivMediatG (ErläutRV 697 BlgNR XXV. GP; Anfangs- und Fortlaufshemmung, zwei Lesarten, Ende an freien Tagen), OGH RS0017550, RS0117534, RS0034849 als Analogie | `lesarten_unterscheiden_fortlauf`, `lesarten_geordnet`, `anfangshemmung_ende`, `fortlaufshemmung_ende`, `hemmung_fortlauf_beispiele`

namespace AustrianLawLean.AStG.Verjaehrungshemmung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender aus_frueh aus_spaet rechtzeitig_ja_wenn_le_frueh ende_offen ende_mono ende_frueh_le_spaet)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.ABGB.VerjaehrungHemmung (Hemmung hemmungsEnde)

/-! ## Hemmt die Beschwerde? -/

/-- Was gilt, wenn das Verfahren nach dem Einbringen nicht gehörig fortgesetzt wird (§ 18 AStG, nicht entschieden). -/
inductive Lesart where
  /-- Einbringen und gehörige Fortsetzung sind zusammen Voraussetzung: Fehlt die Fortsetzung, gab es nie eine Hemmung. -/
  | kumulativ
  /-- Die Hemmung tritt mit dem Einlangen ein und endet, wenn das Verfahren nicht mehr gehörig fortgesetzt wird. -/
  | abEinbringen
  deriving DecidableEq, Repr

/-- **§ 18 AStG** nach einer Lesart: Hat die Beschwerde die Verjährung (wenigstens eine Zeit lang) gehemmt? -/
def hemmungNach (l : Lesart) (beschwerdeEingebracht zustaendigeStelle : Bool) (gehoerigeFortsetzung : Wertung) : Wertung :=
  if beschwerdeEingebracht && zustaendigeStelle then
    match l with
    | .kumulativ => gehoerigeFortsetzung
    | .abEinbringen => .ja
  else .nein

/-- **§ 18 AStG:** Hat die Beschwerde die Verjährung (wenigstens eine Zeit lang) gehemmt? Beide Lesarten gerechnet: Stimmen sie überein, steht
    die Antwort fest, sonst ist sie offen. Ohne Beschwerde oder bei unzuständiger Stelle `nein`. -/
def hemmung (beschwerdeEingebracht zustaendigeStelle : Bool) (gehoerigeFortsetzung : Wertung) : Wertung :=
  let streng := hemmungNach .kumulativ beschwerdeEingebracht zustaendigeStelle gehoerigeFortsetzung
  let weit := hemmungNach .abEinbringen beschwerdeEingebracht zustaendigeStelle gehoerigeFortsetzung
  if streng = weit then streng else .offen

/-- **Satz (wann die Hemmung feststeht):** Sie steht fest, wenn eingebracht, zuständig und gehörig fortgesetzt; sie scheidet aus, wenn
    Beschwerde oder Zuständigkeit fehlt; sonst ist sie offen. -/
theorem hemmung_faelle (b z : Bool) (w : Wertung) :
    (hemmung b z w = .ja ↔ b = true ∧ z = true ∧ w = .ja) ∧
    (hemmung b z w = .nein ↔ b = false ∨ z = false) ∧
    (hemmung b z w = .offen ↔ b = true ∧ z = true ∧ w ≠ .ja) := by
  cases b <;> cases z <;> cases w <;> decide

/-- **Satz (Monotonie):** Entscheidet man die Wertung zur gehörigen Fortsetzung, verfeinert sich das Ergebnis. -/
theorem hemmung_monoton (b z : Bool) : Monoton (fun w : Wertung => hemmung b z w) := by
  intro w w' h
  show Wertung.Verfeinert _ _
  rcases h with rfl | rfl
  · cases b <;> cases z <;> cases w' <;> decide
  · exact Wertung.verfeinert_refl _

/-! ## Anfangs- und Fortlaufshemmung -/

/-- Wirkung einer Hemmung auf eine Frist (§ 18 AStG: „Anfang und Fortlauf“). -/
inductive Wirkung where
  /-- Die Frist kann noch nicht beginnen (Anfang). -/
  | anfang
  /-- Die laufende Frist steht still (Fortlauf). -/
  | fortlauf
  /-- Die Hemmung berührt die Frist nicht: Sie endet, bevor die Frist beginnt, oder beginnt, wenn die Frist abgelaufen ist. -/
  | keine
  deriving DecidableEq, Repr

/-- Welche der beiden Wirkungen eine Hemmung vom Tag `von` bis zum Tag `bis` auf eine Frist von `jahre` Jahren ab `beginn` hat. -/
def wirkung (jahre : Nat) (beginn : Datum) (von bis : Tag) : Wirkung :=
  if von ≤ beginn.toTag then (if beginn.toTag < bis then .anfang else .keine)
  else if von ≤ ABGB.Verjaehrung.endeNach jahre beginn then .fortlauf else .keine

/-- Ende der Frist mit einer Hemmung vom Tag `von` bis zum Tag `bis` (beide eingeschlossen; `ABGB.VerjaehrungHemmung.hemmungsEnde`). -/
def endeMitHemmung (jahre : Nat) (beginn : Datum) (von bis : Tag) : Tag :=
  hemmungsEnde jahre beginn [⟨.alternativeStreitbeilegung, von, bis⟩]

/-- **Satz (Anfangshemmung):** Wird der Anfang gehemmt, beginnt die Frist mit dem Ende der Hemmung und läuft dann voll. -/
theorem anfangshemmung_ende (jahre : Nat) (beginn : Datum) (von bis : Tag) (h : wirkung jahre beginn von bis = .anfang) :
    endeMitHemmung jahre beginn von bis = ABGB.Verjaehrung.endeNach jahre (Datum.ofTag bis) := by
  unfold wirkung at h
  by_cases h1 : von ≤ beginn.toTag
  · by_cases h2 : beginn.toTag < bis
    · have h3 : ¬ bis < von := Nat.not_lt.mpr (Nat.le_trans h1 (Nat.le_of_lt h2))
      simp [endeMitHemmung, hemmungsEnde, ABGB.VerjaehrungHemmung.anfang, h1, h2, h3, Datum.toTag_ofTag]
    · simp [h1, h2] at h
  · by_cases h2 : von ≤ ABGB.Verjaehrung.endeNach jahre beginn <;> simp [h1, h2] at h

/-- **Satz (Fortlaufshemmung):** Wird der Fortlauf gehemmt, endet die Frist um die gehemmten Tage später. -/
theorem fortlaufshemmung_ende (jahre : Nat) (beginn : Datum) (von bis : Tag) (h : wirkung jahre beginn von bis = .fortlauf) :
    endeMitHemmung jahre beginn von bis = ABGB.Verjaehrung.endeNach jahre beginn + (bis + 1 - von) := by
  unfold wirkung at h
  by_cases h1 : von ≤ beginn.toTag
  · by_cases h2 : beginn.toTag < bis <;> simp [h1, h2] at h
  · by_cases h2 : von ≤ ABGB.Verjaehrung.endeNach jahre beginn
    · have h3 : beginn.toTag < von := Nat.lt_of_not_le h1
      simp [endeMitHemmung, hemmungsEnde, ABGB.VerjaehrungHemmung.anfang, h1, h2, h3]
    · simp [h1, h2] at h

/-- **Satz (keine Wirkung):** Sonst bleibt das Ende, wie es ohne Hemmung ist. -/
theorem keine_wirkung_ende (jahre : Nat) (beginn : Datum) (von bis : Tag) (h : wirkung jahre beginn von bis = .keine) :
    endeMitHemmung jahre beginn von bis = ABGB.Verjaehrung.endeNach jahre beginn := by
  unfold wirkung at h
  by_cases h1 : von ≤ beginn.toTag
  · by_cases h2 : beginn.toTag < bis
    · simp [h1, h2] at h
    · have h3 : ¬ beginn.toTag < von := Nat.not_lt.mpr h1
      simp [endeMitHemmung, hemmungsEnde, ABGB.VerjaehrungHemmung.anfang, h2, h3]
  · by_cases h2 : von ≤ ABGB.Verjaehrung.endeNach jahre beginn
    · simp [h1, h2] at h
    · simp [endeMitHemmung, hemmungsEnde, ABGB.VerjaehrungHemmung.anfang, h1, h2]

/-! ## Das Ende der Verjährungsfrist -/

/-- Ein Schlichtungsverfahren, soweit § 18 AStG daran anknüpft. -/
structure Schlichtung where
  /-- Tag, an dem die Beschwerde bei der Stelle einlangt (§ 12 Abs 1), auch wenn sie noch unvollständig ist. -/
  einlangen : Datum
  /-- Tag der Mitteilung des Ergebnisses (§ 17 Abs 2): Ende des Verfahrens. -/
  beendet : Datum
  /-- Die Stelle ist zuständig (§ 18: „vor einer zuständigen AS-Stelle“). -/
  zustaendigeStelle : Bool
  /-- Letzter Tag, bis zu dem das Verfahren jedenfalls gehörig fortgesetzt wurde. Zählt nur, wenn die gehörige Fortsetzung verneint ist. -/
  gehoerigBis : Datum
  /-- Wurde das Verfahren bis zum Ende gehörig fortgesetzt? (§ 18, Wertung.) -/
  gehoerigeFortsetzung : Wertung := .offen

/-- Letzter gehemmter Tag, wenn das Verfahren nicht bis zum Ende gehörig fortgesetzt wurde (Lesart ab Einbringen). -/
def Schlichtung.letzterGehemmterTag (s : Schlichtung) : Tag := min s.gehoerigBis.toTag s.beendet.toTag

/-- Das rechnerische Ende der Frist, verschoben nach der Voreinstellung des Zivilrechts: Fällt der letzte Tag auf einen Samstag, Sonntag oder Feiertag,
    endet die Frist am nächsten Werktag (`ABGB.VerjaehrungHemmung.endeZivil`: § 903 Satz 3 ABGB, auch für Verjährungsfristen, RS0017550; dazu
    Art 5 EuFrÜb für den Samstag). Am Karfreitag ist das Ende offen (Notifikation, `Ende.offen`). Kalender: die Feiertage des ARG für jedes Jahr. -/
def zivilEnde (t : Tag) : Ende := ABGB.VerjaehrungHemmung.endeZivil (argKalender .offen) t

/-- Das Ende der Frist, wenn das rechnerische Ende zwischen `a` und `b` liegt (`a ≤ b`): nach der Verschiebung zwischen dem frühesten Tag, den
    `a` ergeben kann, und dem spätesten, den `b` ergeben kann. Stimmen beide überein, steht das Ende fest. -/
def spanne (a b : Tag) : Ende := Ende.aus (zivilEnde a).frueh (zivilEnde b).spaet

/-- Das verschobene Ende steht nie vor dem rechnerischen Ende. -/
theorem zivilEnde_nie_frueher (t : Tag) : t ≤ (zivilEnde t).frueh :=
  Grundlagen.Fristende.ende_frueh_nie_frueher Regel.zivilrecht (argKalender .offen) t

/-- **Satz (kein Spielraum):** Steht das rechnerische Ende fest, ist die Spanne das verschobene Ende selbst. -/
theorem spanne_gleich (t : Tag) : spanne t t = zivilEnde t := by
  have h : zivilEnde t = Ende.aus (Regel.zivilrecht.verschiebe (argKalender .offen) false t)
      (Regel.zivilrecht.verschiebe (argKalender .offen) true t) := ende_offen Regel.zivilrecht (argKalender .offen) t rfl
  simp only [spanne, h, aus_frueh, aus_spaet]

/-- Ende der Verjährungsfrist nach einer Lesart, wenn entschieden ist, ob das Verfahren gehörig fortgesetzt wurde (`gehoerig`), als
    **rechnerischer** Tag, also ohne Verschiebung auf einen Werktag (`zivilEnde`). -/
def endeNachLesart (l : Lesart) (gehoerig : Bool) (jahre : Nat) (beginn : Datum) (s : Schlichtung) : Tag :=
  if s.zustaendigeStelle = false then ABGB.Verjaehrung.endeNach jahre beginn
  else if gehoerig then endeMitHemmung jahre beginn s.einlangen.toTag s.beendet.toTag
  else match l with
    | .kumulativ => ABGB.Verjaehrung.endeNach jahre beginn
    | .abEinbringen => endeMitHemmung jahre beginn s.einlangen.toTag s.letzterGehemmterTag

/-- **§ 18 AStG:** Das Ende einer Verjährungsfrist von `jahre` Jahren ab `beginn`, verschoben auf einen Werktag (`zivilEnde`). Bei gehöriger Fortsetzung steht
    es fest; ist sie verneint, liegt es zwischen den beiden Lesarten; ist sie offen, zwischen dem Ende ohne jede Hemmung und dem bei voller Hemmung. -/
def verjaehrungsende (jahre : Nat) (beginn : Datum) (s : Schlichtung) : Ende :=
  match s.gehoerigeFortsetzung with
  | .ja => spanne (endeNachLesart .kumulativ true jahre beginn s) (endeNachLesart .kumulativ true jahre beginn s)
  | .nein => spanne (endeNachLesart .kumulativ false jahre beginn s) (endeNachLesart .abEinbringen false jahre beginn s)
  | .offen => spanne (endeNachLesart .kumulativ false jahre beginn s) (endeNachLesart .kumulativ true jahre beginn s)

/-- Ist eine Klage am `tag` noch vor Ablauf der Verjährungsfrist erhoben? -/
def nichtVerjaehrt (jahre : Nat) (beginn : Datum) (s : Schlichtung) (tag : Datum) : Wertung :=
  (verjaehrungsende jahre beginn s).rechtzeitig tag.toTag

/-- **Satz:** Wurde das Verfahren gehörig fortgesetzt, gehen beide Lesarten gleich aus. -/
theorem lesarten_gleich_bei_gehoeriger_fortsetzung (jahre : Nat) (beginn : Datum) (s : Schlichtung) :
    endeNachLesart .kumulativ true jahre beginn s = endeNachLesart .abEinbringen true jahre beginn s := rfl

/-- **Satz (feststehend schlägt offen):** Bei einer unzuständigen Stelle hemmt § 18 nicht, gleich wie es um die Fortsetzung steht: Die Frist endet
    am (verschobenen) Ende ohne Hemmung. -/
theorem unzustaendig_keine_hemmung (jahre : Nat) (beginn : Datum) (s : Schlichtung) (h : s.zustaendigeStelle = false) :
    verjaehrungsende jahre beginn s = zivilEnde (ABGB.Verjaehrung.endeNach jahre beginn) := by
  unfold verjaehrungsende
  cases s.gehoerigeFortsetzung <;> simp [endeNachLesart, h, spanne_gleich]

/-- **Satz (wann die Lesarten auseinandergehen):** Wurde das Verfahren nicht gehörig fortgesetzt und langte die Beschwerde bei der zuständigen
    Stelle in der laufenden Frist ein, endet die Frist nach der Lesart ab Einbringen um genau die Tage vom Einlangen bis zum letzten gehemmten
    Tag später als nach der strengen Lesart, also mindestens um einen Tag. -/
theorem lesarten_unterscheiden_fortlauf (jahre : Nat) (beginn : Datum) (s : Schlichtung) (hz : s.zustaendigeStelle = true)
    (hb : beginn.toTag < s.einlangen.toTag) (he : s.einlangen.toTag ≤ ABGB.Verjaehrung.endeNach jahre beginn)
    (hg : s.einlangen.toTag ≤ s.letzterGehemmterTag) :
    endeNachLesart .abEinbringen false jahre beginn s =
      endeNachLesart .kumulativ false jahre beginn s + (s.letzterGehemmterTag + 1 - s.einlangen.toTag) ∧
    endeNachLesart .kumulativ false jahre beginn s < endeNachLesart .abEinbringen false jahre beginn s := by
  have hw : wirkung jahre beginn s.einlangen.toTag s.letzterGehemmterTag = .fortlauf := by
    simp [wirkung, Nat.not_le.mpr hb, he]
  have h := fortlaufshemmung_ende jahre beginn _ _ hw
  simp only [endeNachLesart, hz, h]
  constructor
  · rfl
  · exact Nat.lt_add_of_pos_right (Nat.sub_pos_of_lt (Nat.lt_succ_of_le hg))

/-- Hilfssatz: Wer später beginnt, dessen Jahresfrist endet nicht früher. -/
theorem endeNach_mono (jahre : Nat) (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) (ha0 : 1600 ≤ a.jahr)
    (hb0 : 1600 ≤ b.jahr) (h : a.toTag ≤ b.toTag) :
    ABGB.Verjaehrung.endeNach jahre a ≤ ABGB.Verjaehrung.endeNach jahre b := by
  rcases Nat.eq_or_lt_of_le h with heq | hlt
  · rw [Datum.toTag_inj a b ha hb ha0 hb0 heq]; exact Nat.le_refl _
  · have hl := (Datum.lt_iff_schluessel a b ha hb).1 (Datum.lt_of_toTag_lt a b ha hb hb0 hlt)
    exact Datum.plusMonate_mono a b (12 * jahre) ha hb ha0 ((Datum.le_iff_schluessel a b ha hb).2 (Nat.le_of_lt hl))

/-- Hilfssatz: Eine Hemmung verkürzt die Frist nie. -/
theorem endeMitHemmung_nie_frueher (jahre : Nat) (beginn : Datum) (von bis : Tag) (hg : beginn.gueltig = true) (h0 : 1600 ≤ beginn.jahr) :
    ABGB.Verjaehrung.endeNach jahre beginn ≤ endeMitHemmung jahre beginn von bis := by
  cases hw : wirkung jahre beginn von bis
  · rw [anfangshemmung_ende _ _ _ _ hw]
    obtain ⟨h1, h2, h3⟩ := Datum.ofTag_spec bis
    refine endeNach_mono jahre _ _ hg h1 h0 h2 ?_
    rw [h3]
    unfold wirkung at hw
    by_cases a1 : von ≤ beginn.toTag
    · by_cases a2 : beginn.toTag < bis
      · exact Nat.le_of_lt a2
      · simp [a1, a2] at hw
    · by_cases a2 : von ≤ ABGB.Verjaehrung.endeNach jahre beginn <;> simp [a1, a2] at hw
  · rw [fortlaufshemmung_ende _ _ _ _ hw]; exact Nat.le_add_right _ _
  · rw [keine_wirkung_ende _ _ _ _ hw]; exact Nat.le_refl _

/-- Hilfssatz: Dauert die Hemmung länger, endet die Frist nicht früher. -/
theorem endeMitHemmung_mono (jahre : Nat) (beginn : Datum) (von bis bis' : Tag) (hg : beginn.gueltig = true) (h0 : 1600 ≤ beginn.jahr)
    (h : bis ≤ bis') : endeMitHemmung jahre beginn von bis ≤ endeMitHemmung jahre beginn von bis' := by
  cases hw : wirkung jahre beginn von bis
  · have hw' : wirkung jahre beginn von bis' = .anfang := by
      unfold wirkung at hw ⊢
      by_cases a1 : von ≤ beginn.toTag
      · by_cases a2 : beginn.toTag < bis
        · simp [a1, Nat.lt_of_lt_of_le a2 h]
        · simp [a1, a2] at hw
      · by_cases a2 : von ≤ ABGB.Verjaehrung.endeNach jahre beginn <;> simp [a1, a2] at hw
    rw [anfangshemmung_ende _ _ _ _ hw, anfangshemmung_ende _ _ _ _ hw']
    obtain ⟨h1, h2, h3⟩ := Datum.ofTag_spec bis
    obtain ⟨h1', h2', h3'⟩ := Datum.ofTag_spec bis'
    exact endeNach_mono jahre _ _ h1 h1' h2 h2' (by rw [h3, h3']; exact h)
  · have hw' : wirkung jahre beginn von bis' = .fortlauf := by
      unfold wirkung at hw ⊢
      by_cases a1 : von ≤ beginn.toTag
      · by_cases a2 : beginn.toTag < bis <;> simp [a1, a2] at hw
      · by_cases a2 : von ≤ ABGB.Verjaehrung.endeNach jahre beginn
        · simp [a1, a2]
        · simp [a1, a2] at hw
    rw [fortlaufshemmung_ende _ _ _ _ hw, fortlaufshemmung_ende _ _ _ _ hw']
    exact Nat.add_le_add_left (Nat.sub_le_sub_right (Nat.add_le_add_right h 1) _) _
  · rw [keine_wirkung_ende _ _ _ _ hw]
    exact endeMitHemmung_nie_frueher jahre beginn von bis' hg h0

/-- **Satz (Reihenfolge):** Für jede Frist (Beginn ab 1600) endet die Verjährung ohne gehörige Fortsetzung nach der strengen Lesart nie später
    als nach der Lesart ab Einbringen, und nach dieser nie später als bei gehöriger Fortsetzung. -/
theorem lesarten_geordnet (jahre : Nat) (beginn : Datum) (s : Schlichtung) (hg : beginn.gueltig = true) (h0 : 1600 ≤ beginn.jahr) :
    endeNachLesart .kumulativ false jahre beginn s ≤ endeNachLesart .abEinbringen false jahre beginn s ∧
    endeNachLesart .abEinbringen false jahre beginn s ≤ endeNachLesart .kumulativ true jahre beginn s := by
  cases hz : s.zustaendigeStelle
  · simp [endeNachLesart, hz]
  · simp only [endeNachLesart, hz]
    exact ⟨endeMitHemmung_nie_frueher jahre beginn _ _ hg h0, endeMitHemmung_mono jahre beginn _ _ _ hg h0 (Nat.min_le_right _ _)⟩

/-- Hilfssatz: Die Antwort „rechtzeitig“ zu zwei möglichen Enden. -/
theorem rechtzeitig_aus (a b tag : Tag) (h : a ≤ b) :
    (Ende.aus a b).rechtzeitig tag = if tag ≤ a then .ja else if b < tag then .nein else .offen := by
  unfold Ende.aus
  by_cases hab : a = b
  · subst hab
    by_cases h1 : tag ≤ a
    · simp [Ende.rechtzeitig, Wertung.ofBool, h1]
    · simp [Ende.rechtzeitig, Wertung.ofBool, h1, Nat.lt_of_not_le h1]
  · simp [hab, Ende.rechtzeitig]

/-- Hilfssatz: Liegt der Spielraum `[a2, b2]` in `[a1, b1]`, verfeinert die engere Antwort die weitere. -/
theorem rechtzeitig_aus_verfeinert (a1 b1 a2 b2 tag : Tag) (h1 : a1 ≤ a2) (h2 : a2 ≤ b2) (h3 : b2 ≤ b1) :
    Wertung.Verfeinert ((Ende.aus a1 b1).rechtzeitig tag) ((Ende.aus a2 b2).rechtzeitig tag) := by
  rw [rechtzeitig_aus _ _ _ (Nat.le_trans h1 (Nat.le_trans h2 h3)), rechtzeitig_aus _ _ _ h2]
  by_cases c1 : tag ≤ a1
  · simp [c1, Nat.le_trans c1 h1, Wertung.Verfeinert]
  · by_cases c2 : b1 < tag
    · have d1 : b2 < tag := Nat.lt_of_le_of_lt h3 c2
      have d2 : ¬ tag ≤ a2 := Nat.not_le.mpr (Nat.lt_of_le_of_lt h2 d1)
      simp [c1, c2, d1, d2, Wertung.Verfeinert]
    · simp [c1, c2, Wertung.Verfeinert]

/-- Hilfssatz: Liegt das rechnerische Ende im engeren Spielraum `[a', b']` innerhalb von `[a, b]`, verfeinert die Antwort zur engeren Spanne die zur weiteren. -/
theorem spanne_verfeinert (a b a' b' tag : Tag) (h1 : a ≤ a') (h2 : a' ≤ b') (h3 : b' ≤ b) :
    Wertung.Verfeinert ((spanne a b).rechtzeitig tag) ((spanne a' b').rechtzeitig tag) := by
  have m1 := ende_mono Regel.zivilrecht (argKalender .offen) _ _ h1
  have m3 := ende_mono Regel.zivilrecht (argKalender .offen) _ _ h3
  have f := ende_frueh_le_spaet Regel.zivilrecht (argKalender .offen) a'
  have m2 := ende_mono Regel.zivilrecht (argKalender .offen) _ _ h2
  exact rechtzeitig_aus_verfeinert _ _ _ _ _ m1.1 (Nat.le_trans f m2.2) m3.2

/-- **Satz (Monotonie):** Entscheidet man, ob das Verfahren gehörig fortgesetzt wurde, verfeinert sich die Antwort, ob die Klage rechtzeitig ist. -/
theorem nicht_verjaehrt_monoton (jahre : Nat) (beginn : Datum) (s : Schlichtung) (tag : Datum) (hg : beginn.gueltig = true)
    (h0 : 1600 ≤ beginn.jahr) : Monoton (fun w : Wertung => nichtVerjaehrt jahre beginn { s with gehoerigeFortsetzung := w } tag) := by
  intro w w' h
  show Wertung.Verfeinert _ _
  rcases h with rfl | rfl
  · obtain ⟨h1, h2⟩ := lesarten_geordnet jahre beginn s hg h0
    have e : ∀ l g v, endeNachLesart l g jahre beginn { s with gehoerigeFortsetzung := v } = endeNachLesart l g jahre beginn s :=
      fun _ _ _ => rfl
    cases w'
    · simp only [nichtVerjaehrt, verjaehrungsende, e]
      exact spanne_verfeinert _ _ _ _ _ (Nat.le_trans h1 h2) (Nat.le_refl _) (Nat.le_refl _)
    · simp only [nichtVerjaehrt, verjaehrungsende, e]
      exact spanne_verfeinert _ _ _ _ _ (Nat.le_refl _) h1 h2
    · exact Wertung.verfeinert_refl _
  · exact Wertung.verfeinert_refl _

/-! ## Beispiele -/

/-- Hemmung: alle Ausgänge. `nein` ohne Beschwerde oder bei unzuständiger Stelle, `ja` bei gehöriger Fortsetzung, `offen`, wenn die Fortsetzung
    offen oder verneint ist (verneint: die strenge Lesart sagt `nein`, die andere `ja`). -/
theorem hemmung_beispiele :
    hemmung true true .ja = .ja ∧ hemmung true true .offen = .offen ∧ hemmung true true .nein = .offen ∧
    hemmungNach .kumulativ true true .nein = .nein ∧ hemmungNach .abEinbringen true true .nein = .ja ∧
    hemmung false true .ja = .nein ∧ hemmung true false .offen = .nein := by decide

/-- Beschwerde eingelangt am 1. Februar 2027, Ergebnis mitgeteilt am 4. Mai 2027, zuständige Stelle; der Verbraucher hat nach dem 28. Februar
    nichts mehr beigetragen (ob das schadet, ist offen). -/
def beispielSchlichtung : Schlichtung :=
  { einlangen := ⟨2027, 2, 1⟩, beendet := ⟨2027, 5, 4⟩, zustaendigeStelle := true, gehoerigBis := ⟨2027, 2, 28⟩ }

/-- **Fortlaufshemmung:** Eine Frist von drei Jahren ab 1. März 2024 endet ohne Hemmung am Montag, 1. März 2027. Die Beschwerde langt in der laufenden
    Frist ein. Gehörig fortgesetzt: 93 gehemmte Tage, Ende am Mittwoch, 2. Juni 2027. Nicht gehörig fortgesetzt: nach der strengen Lesart 1. März, nach der
    anderen 28 Tage später, rechnerisch am 29. März 2027; das ist der Ostermontag, die Frist endet erst am Dienstag, 30. März (`zivilEnde`, RS0017550).
    Offen: zwischen 1. März und 2. Juni. Eine Klage am 30. März ist also nur `offen`, nicht verspätet; am 31. März ist sie es. -/
theorem hemmung_fortlauf_beispiele :
    wirkung 3 ⟨2024, 3, 1⟩ (tagNr 2027 2 1) (tagNr 2027 5 4) = .fortlauf ∧
    verjaehrungsende 3 ⟨2024, 3, 1⟩ { beispielSchlichtung with gehoerigeFortsetzung := .ja } = .am (tagNr 2027 6 2) ∧
    verjaehrungsende 3 ⟨2024, 3, 1⟩ { beispielSchlichtung with gehoerigeFortsetzung := .nein } = .offen (tagNr 2027 3 1) (tagNr 2027 3 30) ∧
    verjaehrungsende 3 ⟨2024, 3, 1⟩ beispielSchlichtung = .offen (tagNr 2027 3 1) (tagNr 2027 6 2) ∧
    nichtVerjaehrt 3 ⟨2024, 3, 1⟩ { beispielSchlichtung with gehoerigeFortsetzung := .nein } ⟨2027, 3, 1⟩ = .ja ∧
    nichtVerjaehrt 3 ⟨2024, 3, 1⟩ { beispielSchlichtung with gehoerigeFortsetzung := .nein } ⟨2027, 3, 29⟩ = .offen ∧
    nichtVerjaehrt 3 ⟨2024, 3, 1⟩ { beispielSchlichtung with gehoerigeFortsetzung := .nein } ⟨2027, 3, 30⟩ = .offen ∧
    nichtVerjaehrt 3 ⟨2024, 3, 1⟩ { beispielSchlichtung with gehoerigeFortsetzung := .nein } ⟨2027, 3, 31⟩ = .nein ∧
    nichtVerjaehrt 3 ⟨2024, 3, 1⟩ beispielSchlichtung ⟨2027, 3, 30⟩ = .offen ∧
    nichtVerjaehrt 3 ⟨2024, 3, 1⟩ { beispielSchlichtung with gehoerigeFortsetzung := .ja } ⟨2027, 6, 2⟩ = .ja ∧
    nichtVerjaehrt 3 ⟨2024, 3, 1⟩ { beispielSchlichtung with gehoerigeFortsetzung := .ja } ⟨2027, 6, 3⟩ = .nein := by decide +kernel

/-- **Anfangshemmung:** Würde die Frist am 15. März 2027 zu laufen beginnen (während des Verfahrens), beginnt sie bei gehöriger Fortsetzung erst
    am 4. Mai 2027 und endet rechnerisch am Samstag, 4. Mai 2030; das Ende rückt auf Montag, den 6. Mai 2030. Endete die gehörige Fortsetzung schon am
    28. Februar, also vor dem Fristbeginn, gehen beide Lesarten gleich aus (Freitag, 15. März 2030); endete sie am 31. März, gehen sie auseinander
    (15. März oder, weil der 31. März 2030 ein Sonntag ist, 1. April 2030). -/
theorem hemmung_anfang_beispiele :
    wirkung 3 ⟨2027, 3, 15⟩ (tagNr 2027 2 1) (tagNr 2027 5 4) = .anfang ∧
    verjaehrungsende 3 ⟨2027, 3, 15⟩ { beispielSchlichtung with gehoerigeFortsetzung := .ja } = .am (tagNr 2030 5 6) ∧
    verjaehrungsende 3 ⟨2027, 3, 15⟩ { beispielSchlichtung with gehoerigeFortsetzung := .nein } = .am (tagNr 2030 3 15) ∧
    verjaehrungsende 3 ⟨2027, 3, 15⟩ { beispielSchlichtung with gehoerigeFortsetzung := .nein, gehoerigBis := ⟨2027, 3, 31⟩ } =
      .offen (tagNr 2030 3 15) (tagNr 2030 4 1) := by decide +kernel

/-- **Keine Wirkung:** Langt die Beschwerde erst nach dem Ende der Frist ein (Beginn 1. Februar 2024, Ende Montag, 1. Februar 2027, Beschwerde am
    2. Februar 2027), bleibt es beim Ende; am letzten Tag (Beschwerde am 1. Februar) hemmt sie noch. Bei unzuständiger Stelle nie. Wurde das Verfahren
    länger gehörig betrieben, als es dauerte, zählt nur die Zeit bis zur Mitteilung. Fiele das rechnerische Ende auf einen freien Tag (Beginn 31. Jänner 2024:
    Sonntag, 31. Jänner 2027), verschiebt sich das Ende (`zivilEnde`), aber `wirkung` vergleicht den Einlangenstag mit dem rechnerischen Ende (siehe
    „Nicht modelliert“). -/
theorem hemmung_grenzen :
    wirkung 3 ⟨2024, 2, 1⟩ (tagNr 2027 2 2) (tagNr 2027 5 4) = .keine ∧
    verjaehrungsende 3 ⟨2024, 2, 1⟩ { beispielSchlichtung with einlangen := ⟨2027, 2, 2⟩ } = .am (tagNr 2027 2 1) ∧
    wirkung 3 ⟨2024, 2, 1⟩ (tagNr 2027 2 1) (tagNr 2027 5 4) = .fortlauf ∧
    verjaehrungsende 3 ⟨2024, 2, 1⟩ { beispielSchlichtung with gehoerigeFortsetzung := .ja } = .am (tagNr 2027 5 5) ∧
    verjaehrungsende 3 ⟨2024, 3, 1⟩ { beispielSchlichtung with zustaendigeStelle := false } = .am (tagNr 2027 3 1) ∧
    verjaehrungsende 3 ⟨2024, 1, 31⟩ { beispielSchlichtung with zustaendigeStelle := false } = .am (tagNr 2027 2 1) ∧
    wirkung 3 ⟨2027, 2, 1⟩ (tagNr 2027 2 1) (tagNr 2027 5 4) = .anfang ∧
    wirkung 3 ⟨2027, 5, 4⟩ (tagNr 2027 2 1) (tagNr 2027 5 4) = .keine ∧
    { beispielSchlichtung with gehoerigBis := ⟨2028, 1, 1⟩ }.letzterGehemmterTag = tagNr 2027 5 4 := by decide +kernel

/-- Nicht-Leerheit zu `lesarten_unterscheiden_fortlauf` und `lesarten_geordnet` an der Frist ab 1. März 2024. -/
example : endeNachLesart .kumulativ false 3 ⟨2024, 3, 1⟩ beispielSchlichtung < endeNachLesart .abEinbringen false 3 ⟨2024, 3, 1⟩ beispielSchlichtung ∧
    endeNachLesart .abEinbringen false 3 ⟨2024, 3, 1⟩ beispielSchlichtung ≤ endeNachLesart .kumulativ true 3 ⟨2024, 3, 1⟩ beispielSchlichtung :=
  ⟨(lesarten_unterscheiden_fortlauf 3 ⟨2024, 3, 1⟩ beispielSchlichtung rfl (by decide +kernel) (by decide +kernel) (by decide +kernel)).2,
   (lesarten_geordnet 3 ⟨2024, 3, 1⟩ beispielSchlichtung (by decide) (by decide)).2⟩

end AustrianLawLean.AStG.Verjaehrungshemmung

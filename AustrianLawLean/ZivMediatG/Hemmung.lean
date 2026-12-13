import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Hemmung von Fristen durch Mediation (§ 22 und § 17 Abs 1 ZivMediatG)

Zivilrechts-Mediations-Gesetz (ZivMediatG), BGBl. I Nr. 29/2003, Gesetzesnummer 20002753. Fassung: RIS, geltende Fassung am
13. Dezember 2026, CC BY 4.0. § 22 (`NOR40041427`, ab 1. 5. 2004), § 17 (`NOR40041422`, ab 1. 5. 2004), ohne angekündigte künftige
Fassung im RIS.

Zitate:
* **§ 22 Abs 1 ZivMediatG:** „Der Beginn und die gehörige Fortsetzung einer Mediation durch einen eingetragenen Mediator hemmen
  Anfang und Fortlauf der Verjährung sowie sonstiger Fristen zur Geltendmachung der von der Mediation betroffenen Rechte und
  Ansprüche.“
* **§ 22 Abs 2 ZivMediatG:** „Die Parteien können schriftlich vereinbaren, dass die Hemmung auch andere zwischen ihnen bestehende
  Ansprüche, die von der Mediation nicht betroffen sind, umfasst. Betrifft die Mediation Rechte und Ansprüche aus dem
  Familienrecht, so umfasst die Hemmung auch ohne schriftliche Vereinbarung sämtliche wechselseitigen oder von den Parteien
  gegeneinander wahrzunehmenden Rechte und Ansprüche familienrechtlicher Art, sofern die Parteien nichts anderes schriftlich
  vereinbaren.“
* **§ 17 Abs 1 ZivMediatG:** „Der Mediator hat den Beginn, die Umstände, aus denen sich ergibt, ob die Mediation gehörig fortgesetzt
  wurde, sowie das Ende der Mediation zu dokumentieren. Als Beginn der Mediation gilt der Zeitpunkt, zu dem die Parteien
  übereingekommen sind, den Konflikt durch Mediation zu lösen. Die Mediation endet, wenn eine der Parteien oder der Mediator
  erklärt, sie nicht mehr fortsetzen zu wollen, oder ein Ergebnis erzielt wurde.“

## Lesarten

* **Hemmung heißt: der Zeitraum zählt nicht mit.** § 22 sagt nur, dass die Mediation Anfang und Fortlauf „hemmt“, nicht, wie lang
  die Frist danach noch läuft. Das Modell folgt der Rechnung der Fortlaufshemmung im ABGB (`ABGB.VerjaehrungHemmung.hemmungsEnde`):
  Das Ende der Frist verschiebt sich um die Zahl der Tage, in denen die Hemmung wirkt, beide Randtage mitgezählt (**Lesart**;
  das ZivMediatG sagt nichts über die Randtage). Der Tag des Beginns und der Tag des Endes der Mediation zählen nach dieser
  Lesart zum Hemmungszeitraum; ob der Tag der Beendigungserklärung selbst noch gehemmt ist, sagt § 17 Abs 1 nicht.
* **Nur eine Mediation innerhalb der laufenden Frist.** Das Modell rechnet nur den Fall, dass die Mediation beginnt, solange die
  Frist läuft (Beginn nicht nach dem ursprünglichen Ende `e0`). Beginnt sie später, ist die Forderung schon verjährt, und § 22 lässt
  die Frist nicht wieder aufleben (der Wortlaut hemmt „Anfang und Fortlauf“, von Wiederaufleben steht nichts da). Die Hemmung des
  Anfangs (Mediation vor Beginn der Frist) ist nicht modelliert.
* **„Gehörige Fortsetzung“ ist eine Wertung** (Einzelfall; § 17 Abs 1 verlangt die Dokumentation der Umstände, sagt aber nicht, wann
  eine Mediation „gehörig“ fortgesetzt wird). Das Modell führt sie als `Wertung` mit der Voreinstellung `offen`.
* **Nur ein eingetragener Mediator.** Die Hemmung setzt eine Mediation „durch einen eingetragenen Mediator“ voraus (Wortlaut). Die
  Mediation durch eine nicht eingetragene Person ist zulässig (VwGH 2006/06/0220, Rechtssatz X01: Eintragung „keine Voraussetzung
  für die Ausübung einer Tätigkeit als Mediator“), hemmt aber nicht.
* **Umfang nach Abs 2:** Eine schriftliche Vereinbarung nach Satz 1 erstreckt die Hemmung auf jeden anderen Anspruch zwischen den
  Parteien (**Lesart**: „andere zwischen ihnen bestehende Ansprüche“); die Ausnahme des Satzes 2 („nichts anderes schriftlich
  vereinbaren“) nimmt nur die automatisch miterfasste familienrechtliche Erstreckung zurück, nicht einen von Satz 1 erfassten Anspruch.

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "ZivMediatG §22"` bei Justiz (0 Treffer) und `"ZivMediatG 2003 §22"` bei VwGH (1 Treffer);
Volltextsuche „Mediator“ bei Justiz (0), VwGH (4 Rechtssätze). Zu § 22 steht im RIS nur der Rechtssatz X01 im Verfahren 2006/06/0220 (VwGH, 23. 6. 2010,
`ECLI:AT:VWGH:2010:2006060220.X01`): „Nach dem Willen des Gesetzgebers soll lediglich ein Mediationsverfahren bei in der Liste
eingetragenen Mediatoren die gesetzlichen Folgen des § 22 ZivMediatG 2003 (Fristenhemmung), sowie des § 320 Z. 4 ZPO und § 157 Abs. 1
Z. 3 StPO (Recht auf Aussageverweigerung als Zeuge) nach sich tragen.“ Das stützt die Voraussetzung „eingetragener Mediator“
(`nicht_eingetragen_keine_hemmung`); der Satz geht über den Wortlaut des § 22 nicht hinaus. Eine Entscheidung zur Frage, wie lang
die Frist nach der Hemmung noch läuft, oder zur „gehörigen Fortsetzung“ fand sich nicht.

## Befunde

* **Ohne eingetragenen Mediator keine Hemmung (`nicht_eingetragen_keine_hemmung`)**, auch wenn die Mediation „gehörig“ geführt
  wird und tatsächlich läuft; feststehend schlägt offen (die Wertung der gehörigen Fortsetzung ist dann egal).
* **Die Hemmung verkürzt die Frist nie (`fristende_nie_frueher`)** und verlängert sie genau um die Zahl der Hemmungstage
  (`fristende_verschiebung`; nur wenn die Hemmung wirkt, die Mediation beendet ist und innerhalb der laufenden Frist beginnt;
  `fristende_beispiel`, `fristendeSicher` für die Wirkung). Beginnt die Mediation erst nach dem Ende, ändert sich nichts
  (`fristende_spaet_unveraendert`).
* **Familienrecht erstreckt die Hemmung von selbst (`umfang_familienrecht`)**, sonst nur mit schriftlicher Vereinbarung
  (`umfang_ohne_vereinbarung`), und die schriftliche Abrede kann die Erstreckung auch ausschließen (`umfang_ausnahme`).

## Nicht modelliert

* Hemmung des Anfangs der Frist; Fristen, die der Verjährung nicht gleichen (etwa Ausschlussfristen mit eigener Regel); die
  Wirkung gegenüber Dritten (Streitgenossen, Gesamtschuldner).
* Die Rechtsfolge des Abbruchs: Die Hemmung endet mit der Beendigung (§ 17 Abs 1 Satz 3); ob danach eine Ablaufhemmung eintritt, regelt
  § 22 nicht.
* Das Aussageverweigerungsrecht nach § 320 Z 4 ZPO und § 157 Abs 1 Z 3 StPO (außerhalb des ZivMediatG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ZivMediatG.Hemmung

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Die Mediation (§ 17 Abs 1, § 22 Abs 1) -/

/-- Eine Mediation, soweit § 22 an sie anknüpft. -/
structure Mediation where
  /-- § 22 Abs 1: Die Mediation führt ein eingetragener Mediator (Tatsache). -/
  eingetragenerMediator : Bool
  /-- § 17 Abs 1 Satz 2: Beginn der Mediation: der Tag, an dem die Parteien übereingekommen sind, den Konflikt durch Mediation zu
      lösen. -/
  beginn : Datum
  /-- § 17 Abs 1 Satz 3: Ende der Mediation (Erklärung einer Partei oder des Mediators, nicht mehr fortsetzen zu wollen, oder
      Ergebnis); `none`: die Mediation läuft noch. -/
  ende : Option Datum
  /-- § 22 Abs 1: Die Mediation wurde gehörig fortgesetzt (Wertung). -/
  gehoerigFortgesetzt : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 22 Abs 1: Wirkt die Hemmung? Das tut sie bei einer Mediation durch einen eingetragenen Mediator, die gehörig fortgesetzt
    wurde: Kleene-`und` aus der Tatsache und der Wertung. Mit nicht eingetragenem Mediator ist es `nein`, auch bei offener
    Wertung. -/
def Mediation.hemmungWirkt (m : Mediation) : Wertung :=
  Wertung.und (Wertung.ofBool m.eingetragenerMediator) m.gehoerigFortgesetzt

/-- Die Hemmung wirkt am Tag `t`, wenn die Mediation an diesem Tag begonnen hat und noch nicht beendet ist (beide Randtage
    gehören dazu; **Lesart**). -/
def Mediation.laeuftAm (m : Mediation) (t : Datum) : Bool :=
  Datum.le m.beginn t && (match m.ende with | none => true | some e => Datum.le t e)

/-- § 22 Abs 1: Ist die Frist am Tag `t` gehemmt? `ja` nur mit Wirkung der Hemmung und laufender Mediation, `nein`, wenn die
    Mediation an dem Tag nicht läuft (feststehend schlägt offen) oder kein eingetragener Mediator beteiligt ist. -/
def Mediation.gehemmtAm (m : Mediation) (t : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (m.laeuftAm t)) m.hemmungWirkt

/-- Die Zahl der Tage der Hemmung, wenn die Mediation beendet ist (beide Randtage mitgezählt; **Lesart**); `none`, solange sie
    läuft. -/
def Mediation.hemmungstage (m : Mediation) : Option Nat :=
  m.ende.map fun e => e.toTag + 1 - m.beginn.toTag

/-- Ende der Frist, wenn die Hemmung wirkt: Beginnt die Mediation innerhalb der laufenden Frist (nicht nach dem
    ursprünglichen Ende `e0`), verschiebt sich das Ende um die Hemmungstage; sonst bleibt es `e0`. `none`: die Mediation läuft noch,
    das Ende ist noch nicht bestimmbar. Der Wert gilt nur, wenn `hemmungWirkt = ja`; bei `offen` liegt das Ende zwischen `e0`
    und diesem Wert, bei `nein` ist es `e0`. -/
def Mediation.fristende (m : Mediation) (e0 : Nat) : Option Nat :=
  m.hemmungstage.map fun n => if m.beginn.toTag ≤ e0 then e0 + n else e0

/-- Das Ende der Frist unter Berücksichtigung der Wertung: Wirkt die Hemmung (`ja`), gilt `fristende`; wirkt sie nicht (`nein`), bleibt
    es `e0`; ist die Wirkung offen, ist das Ende nicht bestimmbar (`none`, es liegt zwischen `e0` und `fristende`); läuft die Mediation
    noch, ebenfalls `none`. -/
def Mediation.fristendeSicher (m : Mediation) (e0 : Nat) : Option Nat :=
  match m.hemmungWirkt with
  | .nein => some e0
  | .ja => m.fristende e0
  | .offen => none

/-- Ein Mediationsfall (Annahmen des Beispiels): eingetragener Mediator, Mediation vom 1. 12. 2026 bis 15. 2. 2027, gehörig
    fortgesetzt. -/
def musterMediation : Mediation :=
  { eingetragenerMediator := true, beginn := ⟨2026, 12, 1⟩, ende := some ⟨2027, 2, 15⟩, gehoerigFortgesetzt := .ja }

/-- **Beispiel:** 77 Tage Hemmung (1. 12. 2026 bis 15. 2. 2027, beide Tage mitgezählt); eine Verjährung, die am 31. 3. 2027 endet,
    endet danach am 16. 6. 2027. Beginnt die Mediation einen Tag nach dem ursprünglichen Ende (1. 4. 2027), ändert sich
    nichts. -/
theorem fristende_beispiel :
    musterMediation.hemmungstage = some 77 ∧
    musterMediation.fristende (Datum.toTag ⟨2027, 3, 31⟩) = some (Datum.toTag ⟨2027, 6, 16⟩) ∧
    { musterMediation with beginn := ⟨2027, 4, 1⟩, ende := some ⟨2027, 4, 10⟩ }.fristende (Datum.toTag ⟨2027, 3, 31⟩) =
      some (Datum.toTag ⟨2027, 3, 31⟩) ∧
    { musterMediation with ende := none }.fristende (Datum.toTag ⟨2027, 3, 31⟩) = none := by
  decide

/-- **Grenze des Beginns (beidseitig):** Beginnt die Mediation genau am ursprünglichen Ende (31. 3. 2027, ein Tag Dauer), verschiebt
    sich das Ende um einen Tag; einen Tag später beginnend nicht. -/
theorem beginn_grenze :
    { musterMediation with beginn := ⟨2027, 3, 31⟩, ende := some ⟨2027, 3, 31⟩ }.fristende (Datum.toTag ⟨2027, 3, 31⟩) =
      some (Datum.toTag ⟨2027, 4, 1⟩) ∧
    { musterMediation with beginn := ⟨2027, 4, 1⟩, ende := some ⟨2027, 4, 1⟩ }.fristende (Datum.toTag ⟨2027, 3, 31⟩) =
      some (Datum.toTag ⟨2027, 3, 31⟩) := by
  decide

/-- **Satz (ohne eingetragenen Mediator bleibt das Ende; ausgewiesen):** Ist kein eingetragener Mediator beteiligt, ändert sich das
    Ende der Frist nicht, wie immer die Wertung der gehörigen Fortsetzung ausfällt. -/
theorem nicht_eingetragen_ende_bleibt (m : Mediation) (h : m.eingetragenerMediator = false) (e0 : Nat) :
    m.fristendeSicher e0 = some e0 := by
  have h1 : m.hemmungWirkt = .nein := by unfold Mediation.hemmungWirkt; rw [h]; rfl
  unfold Mediation.fristendeSicher; rw [h1]

/-- **Satz (Hemmung verkürzt nie):** Wo das Ende bestimmbar ist, liegt es nicht vor dem ursprünglichen Ende. -/
theorem fristende_nie_frueher (m : Mediation) (e0 f : Nat) (h : m.fristende e0 = some f) : e0 ≤ f := by
  unfold Mediation.fristende at h
  cases hh : m.hemmungstage with
  | none => simp [hh] at h
  | some n =>
    simp only [hh, Option.map_some, Option.some.injEq] at h
    split at h <;> omega

/-- **Satz (Verschiebung um die Hemmungstage):** Beginnt die Mediation innerhalb der laufenden Frist und ist sie beendet, ist das neue
    Ende genau das alte plus die Zahl der Hemmungstage. -/
theorem fristende_verschiebung (m : Mediation) (e0 n : Nat) (hb : m.beginn.toTag ≤ e0) (hn : m.hemmungstage = some n) :
    m.fristende e0 = some (e0 + n) := by
  unfold Mediation.fristende; rw [hn]; simp [hb]

/-- **Satz (späte Mediation ändert nichts):** Beginnt die Mediation nach dem ursprünglichen Ende, bleibt das Ende, wie es war
    (das Gesetz lässt die Frist nicht wieder aufleben; Lesart). -/
theorem fristende_spaet_unveraendert (m : Mediation) (e0 n : Nat) (hb : e0 < m.beginn.toTag) (hn : m.hemmungstage = some n) :
    m.fristende e0 = some e0 := by
  unfold Mediation.fristende; rw [hn]; simp; omega

/-- **Satz (Wortlaut des § 22 Abs 1, bestätigt von VwGH 2006/06/0220, Rechtssatz X01; ausgewiesen):** Ohne
    eingetragenen Mediator wirkt die Hemmung nicht, wie immer die Wertung der gehörigen Fortsetzung ausfällt und an welchem Tag. -/
theorem nicht_eingetragen_keine_hemmung (m : Mediation) (h : m.eingetragenerMediator = false) (t : Datum) :
    m.hemmungWirkt = .nein ∧ m.gehemmtAm t = .nein := by
  have h1 : m.hemmungWirkt = .nein := by unfold Mediation.hemmungWirkt; rw [h]; rfl
  refine ⟨h1, ?_⟩
  unfold Mediation.gehemmtAm; rw [h1]
  cases (Wertung.ofBool (m.laeuftAm t)) <;> rfl

/-- **Ausgänge der Hemmung:** Die Hemmung wirkt (`ja`) beim Muster und gilt am Tag des Beginns und des Endes, nicht am Tag davor
    und nicht am Tag danach; ist die gehörige Fortsetzung offen, ist es `offen`; ohne eingetragenen Mediator `nein`; läuft die
    Mediation noch, gilt die Hemmung für jeden späteren Tag. -/
theorem gehemmt_ausgaenge :
    musterMediation.gehemmtAm ⟨2026, 12, 1⟩ = .ja ∧ musterMediation.gehemmtAm ⟨2026, 11, 30⟩ = .nein ∧
    musterMediation.gehemmtAm ⟨2027, 2, 15⟩ = .ja ∧ musterMediation.gehemmtAm ⟨2027, 2, 16⟩ = .nein ∧
    { musterMediation with gehoerigFortgesetzt := .offen }.gehemmtAm ⟨2027, 1, 1⟩ = .offen ∧
    { musterMediation with gehoerigFortgesetzt := .nein }.gehemmtAm ⟨2027, 1, 1⟩ = .nein ∧
    { musterMediation with eingetragenerMediator := false, gehoerigFortgesetzt := .offen }.gehemmtAm ⟨2027, 1, 1⟩ = .nein ∧
    { musterMediation with ende := none }.gehemmtAm ⟨2030, 1, 1⟩ = .ja := by
  decide

/-! ## Umfang der Hemmung (§ 22 Abs 2) -/

/-- Ein Anspruch zwischen den Parteien, gemessen an der Mediation. -/
structure Anspruch where
  /-- Der Anspruch wird von der Mediation betroffen (§ 22 Abs 1). -/
  betroffen : Bool
  /-- Der Anspruch ist familienrechtlicher Art (§ 22 Abs 2 Satz 2). -/
  familienrechtlich : Bool
  deriving DecidableEq, Repr

/-- Die schriftlichen Vereinbarungen der Parteien über die Hemmung (§ 22 Abs 2). -/
structure Vereinbarung where
  /-- Satz 1: Die Parteien haben schriftlich vereinbart, dass die Hemmung auch andere zwischen ihnen bestehende Ansprüche
      umfasst. -/
  erweiterung : Bool
  /-- Satz 2: Die Parteien haben schriftlich vereinbart, dass die familienrechtliche Erstreckung nicht gilt. -/
  familienrechtAusgenommen : Bool
  deriving DecidableEq, Repr

/-- § 22 Abs 1 und 2: Erfasst die Hemmung den Anspruch `a`? Er ist erfasst, wenn die Mediation ihn betrifft, oder die Parteien die
    Hemmung schriftlich erweitert haben, oder die Mediation Familienrecht betrifft (`familienrechtlicheMediation`), der Anspruch
    familienrechtlicher Art ist und die Parteien die Erstreckung nicht schriftlich ausgeschlossen haben. Gilt nur, wenn die Hemmung
    nach `Mediation.hemmungWirkt` wirkt. -/
def umfasst (familienrechtlicheMediation : Bool) (a : Anspruch) (v : Vereinbarung) : Bool :=
  a.betroffen || v.erweiterung || (familienrechtlicheMediation && a.familienrechtlich && !v.familienrechtAusgenommen)

/-- **Familienrecht (Satz 2):** Betrifft die Mediation Familienrecht, erfasst die Hemmung jeden familienrechtlichen Anspruch,
    auch einen von der Mediation nicht betroffenen und ohne schriftliche Vereinbarung. -/
theorem umfang_familienrecht :
    umfasst true ⟨false, true⟩ ⟨false, false⟩ = true := by decide

/-- **Ohne Vereinbarung (Satz 1):** Ein nicht betroffener Anspruch, bei einer Mediation ohne Familienrecht oder bei einem Anspruch
    nicht familienrechtlicher Art, wird ohne schriftliche Vereinbarung nicht erfasst; mit ihr schon; ein betroffener Anspruch ist
    immer erfasst. -/
theorem umfang_ohne_vereinbarung :
    umfasst false ⟨false, true⟩ ⟨false, false⟩ = false ∧ umfasst true ⟨false, false⟩ ⟨false, false⟩ = false ∧
    umfasst false ⟨false, false⟩ ⟨true, false⟩ = true ∧ umfasst false ⟨true, false⟩ ⟨false, false⟩ = true := by
  decide

/-- **Ausnahme (Satz 2):** Haben die Parteien schriftlich anderes vereinbart, entfällt die familienrechtliche Erstreckung; ein
    betroffener Anspruch bleibt erfasst, und eine Erweiterung nach Satz 1 bleibt wirksam (Lesart). -/
theorem umfang_ausnahme :
    umfasst true ⟨false, true⟩ ⟨false, true⟩ = false ∧ umfasst true ⟨true, true⟩ ⟨false, true⟩ = true ∧
    umfasst true ⟨false, true⟩ ⟨true, true⟩ = true := by
  decide

end AustrianLawLean.ZivMediatG.Hemmung

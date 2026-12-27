import AustrianLawLean.AStG.Verjaehrungshemmung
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

## Aufbau: dieselbe Rechnung wie bei § 18 AStG

§ 22 Abs 1 hat denselben Wortlaut wie § 18 AStG (Beginn und gehörige Fortsetzung hemmen „Anfang und Fortlauf“); § 22 ist dessen Vorbild. Das Modul
übernimmt darum die Bausteine von `AStG.Verjaehrungshemmung`: die Lesart (`Lesart`), die Wirkung auf Anfang und Fortlauf (`wirkung`,
`endeMitHemmung`, gerechnet mit `ABGB.VerjaehrungHemmung.hemmungsEnde`) und das Ende auf einem freien Tag (`zivilEnde` nach
`ABGB.VerjaehrungHemmung.endeZivil`). Die Mediation wird dazu als Verfahren in dessen Sinn gelesen (`Mediation.alsVerfahren`: Beginn der Mediation =
Einlangen, Ende der Mediation = Beendigung des Verfahrens, eingetragener Mediator = zuständige Stelle).

## Lesarten

* **Was gilt, wenn die gehörige Fortsetzung fehlt? (offen, `Lesart`).** Der Wortlaut „Beginn und die gehörige Fortsetzung einer Mediation durch einen eingetragenen Mediator hemmen“ lässt zwei
  Lesarten zu: Nach `Lesart.kumulativ` sind Beginn und gehörige Fortsetzung zusammen Voraussetzung jeder Hemmung; fehlt die Fortsetzung, gab es nie eine
  Hemmung, auch nicht für die Zeit, in der die Mediation gehörig lief. Nach `Lesart.abEinbringen` hemmt schon der Beginn, und die Hemmung endet, wenn die
  Mediation nicht mehr gehörig fortgesetzt wird. Das Modell rechnet beide Enden und gibt dazwischen `offen` (dieselbe offene Frage wie in
  `AStG.Verjaehrungshemmung`, Issue #993; zu § 22 ZivMediatG fand sich keine Entscheidung). Verneint ist die gehörige Fortsetzung nur dann entscheidend, wenn
  sie vor dem Ende der Mediation wegfiel (`Mediation.gehoerigBis`); bei bejahter gehöriger Fortsetzung gehen beide Lesarten gleich aus
  (`lesarten_gleich_bei_gehoeriger_fortsetzung`), und `lesarten_unterscheiden_beispiel` zeigt den Unterschied an einem Fall.
* **Hemmung heißt: der Zeitraum zählt nicht mit.** § 22 sagt nur, dass die Mediation Anfang und Fortlauf „hemmt“, nicht, wie lang die Frist danach noch
  läuft. Das Modell folgt der Fortlaufshemmung im ABGB (`ABGB.VerjaehrungHemmung.hemmungsEnde`): Das Ende der Frist verschiebt sich um die Zahl der
  Tage, in denen die Hemmung wirkt, beide Randtage mitgezählt (**Lesart**; das ZivMediatG sagt nichts über die Randtage). Der Tag des Beginns und der Tag
  des Endes der Mediation zählen nach dieser Lesart zum Hemmungszeitraum.
* **Fristbeginn als Eingabe, Anfang und Fortlauf getrennt.** Das Ende der Verjährung hängt am Beginn der Frist (`Mediation.verjaehrungsende` mit `jahre` und
  `fristbeginn`): Beginnt die Mediation vor der Frist und dauert über deren Beginn hinaus, beginnt die Frist erst mit dem Ende der Mediation und läuft dann
  voll (Anfangshemmung); beginnt sie in der laufenden Frist, verlängert sich das Ende um die Hemmungstage (Fortlaufshemmung); beginnt sie nach dem Ende, ändert
  sie nichts (§ 22 lässt die Frist nicht wieder aufleben, der Wortlaut hemmt „Anfang und Fortlauf“; **Lesart**).
* **Das Ende an einem freien Tag (RS0017550, Art 5 EuFrÜb).** Das so gerechnete Ende rückt, wenn es auf einen Samstag, Sonntag oder Feiertag fällt, auf den
  nächsten Werktag (`zivilEnde`: Voreinstellung des Zivilrechts, § 903 Satz 3 ABGB auch für Verjährungsfristen nach RS0017550 und Art 5 EuFrÜb); beim
  Karfreitag ist das Ende offen (Notifikation, `Ende.offen`). Ob § 22 darüber hinaus eine eigene Regel enthält, sagt er nicht; der Rechtssatz zu
  § 903 betrifft Verjährungsfristen, die Übertragung auf die „sonstigen Fristen“ des § 22 ist **Analogie**.
* **„Gehörige Fortsetzung“ ist eine Wertung** (Einzelfall; § 17 Abs 1 verlangt die Dokumentation der Umstände, sagt aber nicht, wann
  eine Mediation „gehörig“ fortgesetzt wird). Das Modell führt sie als `Wertung` mit der Voreinstellung `offen`.
* **Nur ein eingetragener Mediator.** Die Hemmung setzt eine Mediation „durch einen eingetragenen Mediator“ voraus (Wortlaut). Die
  Mediation durch eine nicht eingetragene Person ist zulässig (VwGH 2006/06/0220, Rechtssatz X01: Eintragung »keine Voraussetzung
  für die Ausübung einer Tätigkeit als Mediator«), hemmt aber nicht.
* **Umfang nach Abs 2:** Eine schriftliche Vereinbarung nach Satz 1 erstreckt die Hemmung auf jeden anderen Anspruch zwischen den
  Parteien (**Lesart**: „andere zwischen ihnen bestehende Ansprüche“); die Ausnahme des Satzes 2 („nichts anderes schriftlich
  vereinbaren“) nimmt nur die automatisch miterfasste familienrechtliche Erstreckung zurück, nicht einen von Satz 1 erfassten Anspruch.

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "ZivMediatG §22"` bei Justiz (0 Treffer) und `"ZivMediatG 2003 §22"` bei VwGH (1 Treffer);
Volltextsuche ‚Mediator‘ bei Justiz (0), VwGH (4 Rechtssätze). Zu § 22 steht im RIS nur der Rechtssatz X01 im Verfahren 2006/06/0220 (VwGH, 23. 6. 2010,
`ECLI:AT:VWGH:2010:2006060220.X01`): »Nach dem Willen des Gesetzgebers soll lediglich ein Mediationsverfahren bei in der Liste eingetragenen Mediatoren die gesetzlichen Folgen des § 22 ZivMediatG 2003 (Fristenhemmung), sowie des § 320 Z. 4 ZPO und § 157 Abs. 1 Z. 3 StPO (Recht auf Aussageverweigerung als Zeuge) nach sich tragen.« Das stützt die Voraussetzung »eingetragener Mediator«
(`nicht_eingetragen_keine_hemmung`); der Satz geht über den Wortlaut des § 22 nicht hinaus. Eine Entscheidung zur Frage, wie lang
die Frist nach der Hemmung noch läuft, oder zur „gehörigen Fortsetzung“ fand sich nicht. Zum Ende einer Verjährungsfrist auf einem freien Tag
siehe `AStG.Verjaehrungshemmung` und `ABGB.VerjaehrungHemmung` (RS0017550).

## Befunde

* **Ohne eingetragenen Mediator keine Hemmung (`nicht_eingetragen_keine_hemmung`)**, auch wenn die Mediation „gehörig“ geführt
  wird und tatsächlich läuft; feststehend schlägt offen (die Wertung der gehörigen Fortsetzung ist dann egal). Die Verjährung endet dann
  am (verschobenen) Ende ohne Hemmung (`nicht_eingetragen_ende_bleibt`).
* **Bei gehöriger Fortsetzung steht das Ende fest, sonst liegt es zwischen den Lesarten.** Das Beispiel mit 77 Tagen Hemmung
  (`fristende_beispiel`) und die Lesarten (`lesarten_unterscheiden_beispiel`) zeigen beides; die Hemmung verkürzt die Frist nie
  (`lesarten_geordnet`).
* **Familienrecht erstreckt die Hemmung von selbst (`umfang_familienrecht`)**, sonst nur mit schriftlicher Vereinbarung
  (`umfang_ohne_vereinbarung`), und die schriftliche Abrede kann die Erstreckung auch ausschließen (`umfang_ausnahme`).

## Nicht modelliert

* Fristen, die nicht in ganzen Jahren laufen (§ 22 erfasst „sonstige Fristen“); die Wirkung gegenüber Dritten (Streitgenossen, Gesamtschuldner);
  Ausschlussfristen mit eigener Regel.
* **Mediation am Tag nach einem freien rechnerischen Ende:** `AStG.Verjaehrungshemmung.wirkung` vergleicht den Beginn der Mediation mit dem rechnerischen
  Ende; fällt dieses auf einen freien Tag, endet die Frist erst am nächsten Werktag, und eine Mediation, die an diesem Werktag beginnt, wäre noch in der Frist
  (dort als „Nicht modelliert“ beschrieben). Nur die Verschiebung des Endes, nicht die des Beginns, ist gerechnet.
* Die Rechtsfolge des Abbruchs: Die Hemmung endet mit der Beendigung (§ 17 Abs 1 Satz 3); ob danach eine Ablaufhemmung eintritt, regelt
  § 22 nicht.
* Das Aussageverweigerungsrecht nach § 320 Z 4 ZPO und § 157 Abs 1 Z 3 StPO (außerhalb des ZivMediatG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22, § 17 Abs 1 ZivMediatG, VwGH 2006/06/0220, Bausteine aus AStG.Verjaehrungshemmung (zwei Lesarten, Anfang und Fortlauf, Ende an freien Tagen) | `lesarten_unterscheiden_beispiel`, `lesarten_geordnet`, `nicht_eingetragen_keine_hemmung`

namespace AustrianLawLean.ZivMediatG.Hemmung

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.AStG.Verjaehrungshemmung (Lesart Schlichtung)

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
  /-- Letzter Tag, bis zu dem die Mediation jedenfalls gehörig fortgesetzt wurde. Zählt nur, wenn die gehörige Fortsetzung verneint ist
      (`gehoerigFortgesetzt = .nein`): Dann rechnet `Lesart.abEinbringen` die Hemmung bis zu diesem Tag. -/
  gehoerigBis : Datum
  /-- § 22 Abs 1: Die Mediation wurde bis zu ihrem Ende gehörig fortgesetzt (Wertung). -/
  gehoerigFortgesetzt : Wertung := .offen
  deriving DecidableEq, Repr

/-- Die Mediation als Verfahren im Sinn von `AStG.Verjaehrungshemmung` (§ 18 AStG hat denselben Wortlaut wie § 22 Abs 1): Beginn der Mediation als Einlangen,
    das Ende `ende` als Mitteilung des Ergebnisses, der eingetragene Mediator als zuständige Stelle. -/
def Mediation.alsVerfahren (m : Mediation) (ende : Datum) : Schlichtung :=
  { einlangen := m.beginn, beendet := ende, zustaendigeStelle := m.eingetragenerMediator, gehoerigBis := m.gehoerigBis,
    gehoerigeFortsetzung := m.gehoerigFortgesetzt }

/-- § 22 Abs 1: Hat die Mediation die Frist (wenigstens eine Zeit lang) gehemmt? Beide Lesarten gerechnet (`AStG.Verjaehrungshemmung.hemmung`): `ja` bei
    einem eingetragenen Mediator und gehöriger Fortsetzung, `nein` mit nicht eingetragenem Mediator (auch bei offener Wertung), `offen`, wenn die gehörige
    Fortsetzung offen oder verneint ist (verneint: die kumulative Lesart sagt `nein`, die andere `ja`). -/
def Mediation.hemmungWirkt (m : Mediation) : Wertung :=
  AStG.Verjaehrungshemmung.hemmung true m.eingetragenerMediator m.gehoerigFortgesetzt

/-- Die Mediation läuft am Tag `t`, wenn sie an diesem Tag begonnen hat und noch nicht beendet ist (beide Randtage gehören dazu; **Lesart**). -/
def Mediation.laeuftAm (m : Mediation) (t : Datum) : Bool :=
  Datum.le m.beginn t && (match m.ende with | none => true | some e => Datum.le t e)

/-- § 22 Abs 1: Ist die Frist am Tag `t` nach der Lesart `l` gehemmt? Ohne eingetragenen Mediator oder wenn die Mediation an dem Tag nicht läuft `nein`;
    sonst bei bejahter gehöriger Fortsetzung `ja`, bei offener `offen`, bei verneinter nach `Lesart.kumulativ` `nein` und nach `Lesart.abEinbringen` `ja` bis
    zum Tag `gehoerigBis`. -/
def Mediation.gehemmtAmNach (l : Lesart) (m : Mediation) (t : Datum) : Wertung :=
  if m.eingetragenerMediator && m.laeuftAm t then
    match m.gehoerigFortgesetzt, l with
    | .ja, _ => .ja
    | .offen, _ => .offen
    | .nein, .kumulativ => .nein
    | .nein, .abEinbringen => Wertung.ofBool (Datum.le t m.gehoerigBis)
  else .nein

/-- § 22 Abs 1: Ist die Frist am Tag `t` gehemmt? Beide Lesarten gerechnet: Stimmen sie überein, steht die Antwort fest, sonst ist sie `offen`. -/
def Mediation.gehemmtAm (m : Mediation) (t : Datum) : Wertung :=
  let streng := Mediation.gehemmtAmNach .kumulativ m t
  let weit := Mediation.gehemmtAmNach .abEinbringen m t
  if streng = weit then streng else .offen

/-- **§ 22 Abs 1:** Das Ende einer Verjährungsfrist von `jahre` Jahren ab `fristbeginn` unter der Hemmung durch die Mediation, verschoben auf einen Werktag
    (`AStG.Verjaehrungshemmung.verjaehrungsende`: Anfang und Fortlauf, beide Lesarten, `zivilEnde`). Bei gehöriger Fortsetzung steht es fest; ist sie
    verneint, liegt es zwischen den beiden Lesarten; ist sie offen, zwischen dem Ende ohne jede Hemmung und dem bei voller Hemmung. `none`: die Mediation
    läuft noch, das Ende ist noch nicht bestimmbar. -/
def Mediation.verjaehrungsende (m : Mediation) (jahre : Nat) (fristbeginn : Datum) : Option Ende :=
  m.ende.map fun e => AStG.Verjaehrungshemmung.verjaehrungsende jahre fristbeginn (m.alsVerfahren e)

/-- Ist eine Klage am Tag `klage` noch vor Ablauf der Verjährungsfrist erhoben? `none`, solange die Mediation läuft. -/
def Mediation.nichtVerjaehrt (m : Mediation) (jahre : Nat) (fristbeginn klage : Datum) : Option Wertung :=
  m.ende.map fun e => AStG.Verjaehrungshemmung.nichtVerjaehrt jahre fristbeginn (m.alsVerfahren e) klage

/-- Ein Mediationsfall (Annahmen des Beispiels): eingetragener Mediator, Mediation vom 1. 12. 2026 bis 15. 2. 2027, gehörig
    fortgesetzt (bis zum Ende). -/
def musterMediation : Mediation :=
  { eingetragenerMediator := true, beginn := ⟨2026, 12, 1⟩, ende := some ⟨2027, 2, 15⟩, gehoerigBis := ⟨2027, 2, 15⟩,
    gehoerigFortgesetzt := .ja }

/-- **Beispiel:** Eine Verjährungsfrist von drei Jahren ab 31. 3. 2024 endet ohne Mediation am Mittwoch, 31. 3. 2027. Die Mediation (1. 12. 2026 bis 15. 2. 2027,
    beide Tage mitgezählt, 77 Tage) hemmt sie: Das Ende ist Mittwoch, der 16. 6. 2027. Beginnt die Mediation einen Tag nach dem ursprünglichen Ende (1. 4. 2027),
    ändert sich nichts. Läuft die Mediation noch, ist das Ende nicht bestimmbar. -/
theorem fristende_beispiel :
    ABGB.Verjaehrung.endeNach 3 ⟨2024, 3, 31⟩ = AVG.Fristen.tagNr 2027 3 31 ∧
    musterMediation.verjaehrungsende 3 ⟨2024, 3, 31⟩ = some (.am (AVG.Fristen.tagNr 2027 6 16)) ∧
    { musterMediation with beginn := ⟨2027, 4, 1⟩, ende := some ⟨2027, 4, 10⟩, gehoerigBis := ⟨2027, 4, 10⟩ }.verjaehrungsende 3 ⟨2024, 3, 31⟩ =
      some (.am (AVG.Fristen.tagNr 2027 3 31)) ∧
    { musterMediation with ende := none }.verjaehrungsende 3 ⟨2024, 3, 31⟩ = none := by
  decide +kernel

/-- **Grenze des Beginns (beidseitig):** Beginnt die Mediation genau am ursprünglichen Ende (Mittwoch, 31. 3. 2027, ein Tag Dauer), verschiebt sich das Ende um
    einen Tag (Donnerstag, 1. 4. 2027); einen Tag später beginnend nicht. -/
theorem beginn_grenze :
    { musterMediation with beginn := ⟨2027, 3, 31⟩, ende := some ⟨2027, 3, 31⟩, gehoerigBis := ⟨2027, 3, 31⟩ }.verjaehrungsende 3 ⟨2024, 3, 31⟩ =
      some (.am (AVG.Fristen.tagNr 2027 4 1)) ∧
    { musterMediation with beginn := ⟨2027, 4, 1⟩, ende := some ⟨2027, 4, 1⟩, gehoerigBis := ⟨2027, 4, 1⟩ }.verjaehrungsende 3 ⟨2024, 3, 31⟩ =
      some (.am (AVG.Fristen.tagNr 2027 3 31)) := by
  decide +kernel

/-- **Anfangshemmung (Fristbeginn als Eingabe):** Beginnt die Frist erst während der Mediation (Fristbeginn 15. 12. 2026, Mediation bis 15. 2. 2027), läuft sie
    erst ab deren Ende und dann voll: drei Jahre ab 15. 2. 2027, also bis Freitag, 15. 2. 2030. Beginnt sie nach dem Ende der Mediation (16. 2. 2027), läuft sie
    wie ohne Mediation (Samstag, 16. 2. 2030, rückt auf Montag, 18. 2. 2030). Eine Mediation vor dem Fristbeginn wird also nicht einfach zur Frist addiert. -/
theorem anfangshemmung_beispiel :
    musterMediation.verjaehrungsende 3 ⟨2026, 12, 15⟩ = some (.am (AVG.Fristen.tagNr 2030 2 15)) ∧
    musterMediation.verjaehrungsende 3 ⟨2027, 2, 16⟩ = some (.am (AVG.Fristen.tagNr 2030 2 18)) := by
  decide +kernel

/-- **Satz (die Lesarten gehen bei gehöriger Fortsetzung gleich aus; ausgewiesen):** Wurde die Mediation bis zum Ende gehörig fortgesetzt, rechnen beide
    Lesarten dasselbe Ende. -/
theorem lesarten_gleich_bei_gehoeriger_fortsetzung (jahre : Nat) (fristbeginn : Datum) (m : Mediation) (e : Datum) :
    AStG.Verjaehrungshemmung.endeNachLesart .kumulativ true jahre fristbeginn (m.alsVerfahren e) =
      AStG.Verjaehrungshemmung.endeNachLesart .abEinbringen true jahre fristbeginn (m.alsVerfahren e) :=
  AStG.Verjaehrungshemmung.lesarten_gleich_bei_gehoeriger_fortsetzung jahre fristbeginn _

/-- **Beispiel (wo die Lesarten auseinandergehen):** Dieselbe Mediation (1. 12. 2026 bis 15. 2. 2027) wurde nur bis 31. 1. 2027 gehörig fortgesetzt. Nach
    `Lesart.kumulativ` gab es nie eine Hemmung: Die Frist (drei Jahre ab 31. 3. 2024) endet am 31. 3. 2027. Nach `Lesart.abEinbringen` gilt die Hemmung vom
    1. 12. 2026 bis 31. 1. 2027, 62 Tage: Ende am Dienstag, 1. 6. 2027. Dazwischen ist das Ende `offen`, eine Klage am 15. 5. 2027 also weder rechtzeitig
    noch verspätet; am 31. 3. 2027 ist sie `ja`, am 2. 6. 2027 `nein`. Am 31. 12. 2026 ist die Frist `offen` gehemmt, am 15. 2. 2027 (nach dem letzten
    gehörigen Tag) nach beiden Lesarten nicht. -/
theorem lesarten_unterscheiden_beispiel :
    let m : Mediation := { musterMediation with gehoerigFortgesetzt := .nein, gehoerigBis := ⟨2027, 1, 31⟩ }
    m.verjaehrungsende 3 ⟨2024, 3, 31⟩ = some (.offen (AVG.Fristen.tagNr 2027 3 31) (AVG.Fristen.tagNr 2027 6 1)) ∧
    m.nichtVerjaehrt 3 ⟨2024, 3, 31⟩ ⟨2027, 3, 31⟩ = some .ja ∧
    m.nichtVerjaehrt 3 ⟨2024, 3, 31⟩ ⟨2027, 5, 15⟩ = some .offen ∧
    m.nichtVerjaehrt 3 ⟨2024, 3, 31⟩ ⟨2027, 6, 2⟩ = some .nein ∧
    m.hemmungWirkt = .offen ∧ m.gehemmtAm ⟨2026, 12, 31⟩ = .offen ∧ m.gehemmtAm ⟨2027, 2, 15⟩ = .nein := by
  decide +kernel

/-- **Satz (Reihenfolge der Lesarten):** Für jede Frist (Beginn ab 1600) endet die Verjährung ohne gehörige Fortsetzung nach der strengen Lesart nie später
    als nach der Lesart ab Beginn der Mediation, und nach dieser nie später als bei gehöriger Fortsetzung (`AStG.Verjaehrungshemmung.lesarten_geordnet`). -/
theorem lesarten_geordnet (jahre : Nat) (fristbeginn : Datum) (m : Mediation) (e : Datum) (hg : fristbeginn.gueltig = true)
    (h0 : 1600 ≤ fristbeginn.jahr) :
    AStG.Verjaehrungshemmung.endeNachLesart .kumulativ false jahre fristbeginn (m.alsVerfahren e) ≤
      AStG.Verjaehrungshemmung.endeNachLesart .abEinbringen false jahre fristbeginn (m.alsVerfahren e) ∧
    AStG.Verjaehrungshemmung.endeNachLesart .abEinbringen false jahre fristbeginn (m.alsVerfahren e) ≤
      AStG.Verjaehrungshemmung.endeNachLesart .kumulativ true jahre fristbeginn (m.alsVerfahren e) :=
  AStG.Verjaehrungshemmung.lesarten_geordnet jahre fristbeginn _ hg h0

/-- **Satz (ohne eingetragenen Mediator bleibt das Ende; ausgewiesen):** Ist kein eingetragener Mediator beteiligt, endet die Frist am (auf einen Werktag
    verschobenen) Ende ohne Hemmung, wie immer die Wertung der gehörigen Fortsetzung ausfällt und wann die Mediation begann. -/
theorem nicht_eingetragen_ende_bleibt (m : Mediation) (h : m.eingetragenerMediator = false) (jahre : Nat) (fristbeginn e : Datum)
    (he : m.ende = some e) :
    m.verjaehrungsende jahre fristbeginn =
      some (AStG.Verjaehrungshemmung.zivilEnde (ABGB.Verjaehrung.endeNach jahre fristbeginn)) := by
  unfold Mediation.verjaehrungsende
  rw [he]
  exact congrArg some (AStG.Verjaehrungshemmung.unzustaendig_keine_hemmung jahre fristbeginn _ h)

/-- **Satz (Wortlaut des § 22 Abs 1, bestätigt von VwGH 2006/06/0220, Rechtssatz X01; ausgewiesen):** Ohne
    eingetragenen Mediator wirkt die Hemmung nicht, wie immer die Wertung der gehörigen Fortsetzung ausfällt und an welchem Tag. -/
theorem nicht_eingetragen_keine_hemmung (m : Mediation) (h : m.eingetragenerMediator = false) (t : Datum) :
    m.hemmungWirkt = .nein ∧ m.gehemmtAm t = .nein := by
  have h1 : m.hemmungWirkt = .nein := by
    unfold Mediation.hemmungWirkt; rw [h]
    cases m.gehoerigFortgesetzt <;> decide
  refine ⟨h1, ?_⟩
  simp [Mediation.gehemmtAm, Mediation.gehemmtAmNach, h]

/-- **Satz (Monotonie):** Entscheidet man die Wertung zur gehörigen Fortsetzung, verfeinert sich die Antwort, ob die Klage rechtzeitig ist
    (`AStG.Verjaehrungshemmung.nicht_verjaehrt_monoton`). -/
theorem nicht_verjaehrt_monoton (m : Mediation) (e : Datum) (jahre : Nat) (fristbeginn klage : Datum) (hg : fristbeginn.gueltig = true)
    (h0 : 1600 ≤ fristbeginn.jahr) :
    WertungSchnittstelle.Monoton (fun w : Wertung =>
      AStG.Verjaehrungshemmung.nichtVerjaehrt jahre fristbeginn ({ m with gehoerigFortgesetzt := w }.alsVerfahren e) klage) :=
  AStG.Verjaehrungshemmung.nicht_verjaehrt_monoton jahre fristbeginn (m.alsVerfahren e) klage hg h0

/-- **Ausgänge der Hemmung am Tag:** Die Hemmung wirkt (`ja`) beim Muster und gilt am Tag des Beginns und des Endes, nicht am Tag davor
    und nicht am Tag danach; ist die gehörige Fortsetzung offen, ist es `offen`; ist sie verneint, ist es bis zum letzten gehörigen Tag `offen` (die Lesarten
    gehen auseinander) und danach `nein`; ohne eingetragenen Mediator `nein`; läuft die Mediation noch, gilt die Hemmung für jeden späteren Tag. -/
theorem gehemmt_ausgaenge :
    musterMediation.gehemmtAm ⟨2026, 12, 1⟩ = .ja ∧ musterMediation.gehemmtAm ⟨2026, 11, 30⟩ = .nein ∧
    musterMediation.gehemmtAm ⟨2027, 2, 15⟩ = .ja ∧ musterMediation.gehemmtAm ⟨2027, 2, 16⟩ = .nein ∧
    { musterMediation with gehoerigFortgesetzt := .offen }.gehemmtAm ⟨2027, 1, 1⟩ = .offen ∧
    { musterMediation with gehoerigFortgesetzt := .nein, gehoerigBis := ⟨2027, 1, 31⟩ }.gehemmtAm ⟨2027, 1, 1⟩ = .offen ∧
    { musterMediation with gehoerigFortgesetzt := .nein, gehoerigBis := ⟨2027, 1, 31⟩ }.gehemmtAm ⟨2027, 1, 31⟩ = .offen ∧
    { musterMediation with gehoerigFortgesetzt := .nein, gehoerigBis := ⟨2027, 1, 31⟩ }.gehemmtAm ⟨2027, 2, 1⟩ = .nein ∧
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

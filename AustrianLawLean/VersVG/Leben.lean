import AustrianLawLean.VersVG.Anzeigepflicht
import AustrianLawLean.VersVG.Form
import AustrianLawLean.VersVG.Gefahrerhoehung
import AustrianLawLean.VersVG.Praemienverzug

/-!
# Lebensversicherung: Abschluss, falsche Angaben, Tod (§§ 159 bis 164a, 169 bis 171, 178 Abs 1 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 159 (`NOR40200793`, bis Juni 2018 `NOR12026595`), § 160 (`NOR12026596`), § 161 (`NOR12026597`), § 162 (`NOR12026598`), § 163 (`NOR12037703`, bis 1994 `NOR12026599`), § 164 (`NOR40138468`, bis Juni 2012 `NOR12037704`, bis 1994 `NOR12026600`), § 164a (`NOR12026601`), § 169 (`NOR12026607`), § 170 (`NOR12026608`), § 171 (`NOR12026609`), § 178 (`NOR40204676`, bis 2018 `NOR40138471`, bis Juni 2012 `NOR12037710`, bis 1994 `NOR12026617`).

* **Auf das Leben eines anderen:** Zahlt die Versicherung bei seinem Tod mehr als ein gewöhnliches Begräbnis kostet, muss er schriftlich zustimmen. Sonst ist der Vertrag ungültig. Eltern dürfen ihr minderjähriges Kind meist ohne dessen Zustimmung versichern.
* **Falsches Alter angegeben:** War die Prämie deswegen zu niedrig, wird die Leistung im selben Verhältnis gekürzt. Zurücktreten kann der Versicherer nur, wenn er Personen dieses Alters gar nicht versichert.
* **Krankheit verschwiegen:** Nach drei Jahren kann der Versicherer nicht mehr zurücktreten, außer bei Arglist. Stirbt der Versicherte erst danach, muss der Versicherer zahlen.
* **Höhere Gefahr nach dem Abschluss** zählt nur, wenn der Vertrag sie ausdrücklich nennt, und nur drei Jahre lang, außer bei Arglist.
* **Selbsttötung:** Der Versicherer ist nach dem Gesetz frei, außer eine krankhafte Störung hatte den freien Willen ausgeschlossen. Viele Verträge zahlen nach drei Jahren trotzdem.
* **Tötung des Versicherten:** Tötet ihn der Kunde, der die Versicherung auf ihn genommen hat, zahlt der Versicherer nichts. Tötet ihn der Bezugsberechtigte, verliert nur dieser sein Recht.
* **Den Tod melden:** binnen drei Tagen absenden. Melden muss, wer das Geld bekommt.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 159 bis 178n (Justiz, VwGH, VfGH) und Suche in den Entscheidungstexten nach jedem Paragraphen. Zu §§ 160, 161, 162, 164a, 170 und 171 fand die Suche in den Texten nichts.

* **OGH RS0080812** (`ECLI:AT:OGH0002:1984:RS0080812`): § 159 Abs 2 soll »vor Spekulationen auf seinen Tod schützen« und gilt immer, wenn der Kunde »ein vermögenswertes Interesse am Tod des Versicherten hat«.
* **OGH RS0019354** (`ECLI:AT:OGH0002:1984:RS0019354`): Die Form soll zum Nachdenken zwingen. Darum genügt »eine mündliche Vollmacht nicht«, wenn ein anderer für den Versicherten zustimmt.
* **OGH 5 Ob 122/15z** (`ECLI:AT:OGH0002:2015:0050OB00122.15Z.0714.000`): Bei der Versicherung auf ein fremdes Leben gehört der Anspruch dem Kunden, »ohne Rücksicht darauf, ob er an der Versicherung des fremden Lebens ein (wirtschaftliches) Interesse hat«.
* **OGH RS0131745** (`ECLI:AT:OGH0002:2017:RS0131745`): Tritt der Versicherungsfall nach Ablauf der drei Jahre ein, muss der Versicherer ohne Arglist zahlen, auch wenn er erst dadurch von der falschen Angabe erfährt. Nach 7 Ob 119/17a (`ECLI:AT:OGH0002:2019:E119773`) sind es Jahre ab dem Vertragsabschluss, unabhängig von der Kenntnis des Versicherers.
* **OGH 7 Ob 21/18s** (`ECLI:AT:OGH0002:2018:0070OB00021.18S.0221.000`): § 163 gilt sinngemäß »sowohl bei der Berufsunfähigkeitsversicherung als auch bei der Berufsunfähigkeitszusatzversicherung«.
* **OGH RS0080856** (`ECLI:AT:OGH0002:1963:RS0080856`): Der freie Wille fehlt auch, wenn Gefühle so stark sind, dass jemand »außerstande ist, vernünftigen Erwägungen zu folgen«, und das auf einer krankhaften Störung beruht.
* **OGH RS0080808** (`ECLI:AT:OGH0002:1934:RS0080808`): Sieht der Tod nach dem äußeren Bild wie ein Unfall aus, muss der Versicherer die Selbsttötung beweisen. Ergangen vor dem heutigen Gesetz.
* **OGH RS0108161** (`ECLI:AT:OGH0002:1997:RS0108161`): Zahlt der Vertrag nach drei Jahren auch bei Selbsttötung, zählen diese ab Beginn des vollen Schutzes durch die erste Prämie. Ein früheres Datum in der Urkunde ändert daran nichts.

## Befunde

* **Drei Jahre machen den Vertrag fest** (`versvg_leben_ruecktritt`, `versvg_leben_leistung`): Eine leicht oder grob fahrlässig verschwiegene Krankheit schadet nicht mehr, wenn der Versicherte später stirbt.
* **Falsches Alter kostet Geld, nicht den Vertrag** (`versvg_leben_alter`): Zu hoch gezahlte Prämien regelt § 162 aber nicht.
* **Der Ehepartner muss unterschreiben** (`versvg_leben_einwilligung`): Ohne seine schriftliche Zustimmung ist eine hohe Ablebensversicherung auf ihn ungültig.
* **Täter bekommt nichts, die anderen schon** (`versvg_leben_toetung`): Hat der Bezugsberechtigte den Versicherten getötet, zahlt der Versicherer trotzdem, nur an jemand anderen.

## Auslegung

* **Schriftliche Vollmacht:** RS0019354 verwirft nur die mündliche. Dass eine schriftliche genügt, ist eine Folgerung.
* **Ist der Versicherte nicht entscheidungsfähig** und wäre der Kunde sein Vertreter, muss jemand anderer für ihn zustimmen, etwa ein Kurator. Unterschreibt ein gesetzlicher Vertreter für jemanden, der selbst entscheiden kann, ist es `offen`.
* **§ 161:** Wissen und Verschulden des Versicherten zählen neben denen des Kunden. Das Modell prüft den Rücktritt für beide und lässt einen genügen.
* **Drei Jahre bei älteren Verträgen:** §§ 163 und 164 Abs 2 gelten seit 1. Jänner 1995 auch für sie, denn § 191b Abs 2 nimmt sie nicht aus. Vorher waren es zehn Jahre. Es zählt der Tag des Rücktritts oder des Versicherungsfalls (Folgerung).
* **Letzter Tag:** Fällt er auf einen freien Tag, genügt für eine Erklärung oder Meldung der nächste Werktag, wie sonst im Zivilrecht. Für den Versicherungsfall gilt das nicht: Er ist ein Ereignis, keine Erklärung. Tritt er einen Tag nach den drei Jahren ein, muss der Versicherer zahlen, auch an einem Sonntag.
* **Versicherungsfall in den drei Jahren:** Dann gelten die allgemeinen Regeln (`Anzeigepflicht.leistung`), auch wenn der Versicherer erst später davon erfährt.
* **Bezugsberechtigter als Täter:** Fällt seine Bezeichnung weg, bekommt das Geld nach § 168 der Kunde oder sein Nachlass, wenn sonst niemand bezeichnet ist (`VersVG.Bezugsrecht`).
* **Meldung des Todes:** Wie bei anderen Versicherungen genügt es auch später, wenn man meldet, sobald man davon weiß (§ 33 Abs 1).

## Zeitlicher Bereich

§§ 160 bis 162, 164a und 169 bis 171 seit 6. April 1959 unverändert, §§ 163 und 164 Abs 2 mit drei Jahren seit 1. Jänner 1995. Die geschriebene Form in § 164 Abs 1 gilt für Verträge nach dem 1. Juli 2012. § 159 Abs 2 spricht seit Juli 2018 von Entscheidungsfähigkeit; am Ergebnis ändert das hier nichts.

## Nicht modelliert

* @nicht-modelliert p160/t1: Eine vereinbarte ärztliche Untersuchung kann der Versicherer nicht erzwingen. Verweigert sie der Kunde, kann der Versicherer den Antrag ablehnen.
* Wie hoch gewöhnliche Beerdigungskosten sind und welchen Höchstbetrag die Aufsicht festgesetzt hat: Eingaben.
* Wann eine Krankheit erheblich, eine Tat vorsätzlich oder der freie Wille ausgeschlossen ist; die Funktionen fragen danach.
* Anfechtung wegen Arglist nach dem ABGB (`Anzeigepflicht.nachAnfechtung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 159 bis 164a, 169 bis 171, 178 Abs 1 VersVG (Lebensversicherung: Zustimmung des Versicherten, falsches Alter, Rücktritt nach drei Jahren, Gefahrerhöhung, Selbsttötung, Tötung, Meldung des Todes), OGH RS0131745, RS0019354, RS0108161, 7 Ob 21/18s | `versvg_leben_einwilligung`, `versvg_leben_zustimmung`, `versvg_leben_anderer`, `versvg_leben_alter`, `versvg_leben_ruecktritt`, `versvg_leben_leistung`, `versvg_leben_gefahr`, `versvg_leben_selbsttoetung`, `versvg_leben_toetung`, `versvg_leben_melden`, `versvg_leben_klausel`

namespace AustrianLawLean.VersVG.Leben

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Form (Abgabe formSeit2012)
open AustrianLawLean.VersVG.Gefahrerhoehung (Vergleich klauselHaelt)
open AustrianLawLean.VersVG.Praemienverzug (tageNach)

/-! ## Versicherung auf das Leben eines anderen -/

/-- Eine Versicherung auf das Leben eines anderen. Beträge in Cent. -/
structure FremdesLeben where
  /-- Sie zahlt bei seinem Tod, nicht nur wenn er einen Tag erlebt. -/
  beiTod : Bool
  /-- Vereinbarte Leistung bei seinem Tod. -/
  leistung : Nat
  /-- `some b`: Der andere ist das minderjährige Kind des Kunden; `b` ist die Leistung bei einem Tod vor dem siebenten Geburtstag, 0 wenn dann nichts gezahlt wird. -/
  eigenesKind : Option Nat
  /-- Gewöhnliche Beerdigungskosten. -/
  begraebnis : Nat
  /-- Höchstbetrag dafür, den die Aufsichtsbehörde festgesetzt hat. -/
  festgesetzt : Option Nat
  deriving DecidableEq, Repr

/-- **§ 159:** Muss der andere zustimmen?

* @key p159/abs1/satz1
* @key p159/abs2/satz1
* @key p159/abs3/satz1
* @key p159/abs4/satz1 -/
def einwilligungNoetig (v : FremdesLeben) : Bool :=
  v.beiTod && decide (v.festgesetzt.getD v.begraebnis < v.eigenesKind.getD v.leistung)

/-- Wie der andere zugestimmt hat. -/
inductive Einwilligung where
  /-- Gar nicht oder nur mündlich. -/
  | keineSchriftliche
  /-- Er selbst schriftlich. -/
  | selbst
  /-- Jemand mit seiner Vollmacht schriftlich. `schriftlich`: Auch die Vollmacht ist schriftlich. -/
  | bevollmaechtigter (schriftlich : Bool)
  /-- Der Kunde als sein gesetzlicher Vertreter, etwa als Vater oder Mutter. -/
  | kundeAlsVertreter
  /-- Ein anderer gesetzlicher Vertreter schriftlich, etwa ein Kurator. -/
  | andererVertreter
  deriving DecidableEq, Repr

/-- **§ 159 Abs 2 mit OGH RS0019354:** Genügt diese Zustimmung? `faehig`: Der andere ist entscheidungsfähig, bei einer Vollmacht an dem Tag, an dem er sie gab. Fehlt eine nötige Zustimmung, ist der Vertrag ungültig.

* @key p159/abs2/satz2 -/
def zustimmungGenuegt (faehig : Bool) : Einwilligung → Wertung
  | .selbst | .bevollmaechtigter true => Wertung.ofBool faehig
  | .andererVertreter => if faehig then .offen else .ja
  | .keineSchriftliche | .kundeAlsVertreter | .bevollmaechtigter false => .nein

/-! ## Falsche Angaben -/

/-- **§ 161 mit §§ 16 bis 19:** Kann der Versicherer wegen einer falschen oder fehlenden Angabe zurücktreten, wenn das Leben eines anderen versichert ist? `versicherter`: Wissen und Verschulden dieses anderen. Danach ist § 163 zu prüfen (`nochRuecktritt`).

* @key p161/t1/satz1 -/
def ruecktrittsrecht (a : Anzeigepflicht.Angabe) (versicherter : Anzeigepflicht.Person) : Option Bool :=
  (Anzeigepflicht.ruecktrittsrecht a).bind fun x => (Anzeigepflicht.ruecktrittsrecht { a with kunde := versicherter }).map (x || ·)

/-- **§ 162 Satz 1:** Leistung bei falsch angegebenem Alter, abgerundet. `vereinbart`: Prämie nach dem Vertrag; `richtig`: Prämie nach dem wirklichen Alter.

* @key p162/t1/satz1 -/
def leistungBeiFalschemAlter (leistung vereinbart richtig : Nat) : Nat := if richtig ≤ vereinbart then leistung else leistung * vereinbart / richtig

/-- **§ 162 Satz 2:** Kann der Versicherer wegen des falschen Alters zurücktreten? `sonst`: Er könnte es nach den allgemeinen Regeln; `nichtVersicherbar`: Das wirkliche Alter liegt außerhalb der Grenzen seines Geschäftsplans.

* @key p162/t1/satz2 -/
def ruecktrittWegenAlter (sonst nichtVersicherbar : Bool) : Bool := sonst && nichtVersicherbar

/-- Letzter Tag der drei Jahre nach dem Beginn. Vor 1995 waren es zehn. `tag`: der Tag, auf den es ankommt. -/
def endeDerJahre (beginn tag : Datum) : Datum := beginn.plusJahre (if Datum.lt tag ⟨1995, 1, 1⟩ then 10 else 3)

/-- Liegt eine Erklärung an diesem Tag noch in den drei Jahren? Endet die Frist an einem freien Tag, genügt der nächste Werktag. -/
def inDenJahren (beginn tag : Datum) (k : Fristkalender) : Wertung := inFrist k (endeDerJahre beginn tag) tag

/-- **§ 163:** Ist der Rücktritt wegen einer falschen oder fehlenden Angabe an diesem Tag noch möglich, soweit es auf die Jahre seit dem Abschluss ankommt? Dazu müssen die Voraussetzungen erfüllt sein, auch der Monat ab Kenntnis (`Anzeigepflicht.erklaert`).

* @key p163/t1/satz1
* @key p163/t1/satz2 -/
def nochRuecktritt (abschluss ruecktritt : Datum) (arglist : Wertung) (k : Fristkalender := argKalender) : Wertung :=
  arglist.oder (inDenJahren abschluss ruecktritt k)

/-- **§ 163 mit OGH RS0131745:** Muss der Versicherer trotz der falschen Angabe jedenfalls zahlen, weil der Versicherungsfall erst nach den drei Jahren eintrat? Er ist ein Ereignis, ein freier Tag verlängert die drei Jahre dafür nicht. Bei `nein` entscheiden die allgemeinen Regeln (`Anzeigepflicht.leistung`). -/
def jedenfallsLeistung (abschluss fall : Datum) (arglist : Wertung) : Wertung :=
  arglist.nicht.und (Wertung.ofBool (Datum.lt (endeDerJahre abschluss fall) fall))

/-! ## Höhere Gefahr -/

/-- **§ 164 Abs 1:** Zählt eine Änderung als Erhöhung der Gefahr? `genannt`: Der Vertrag nennt sie ausdrücklich; `a`: Form, in der der Kunde das erklärt hat.

* @key p164/abs1/satz1 -/
def zaehltAlsErhoehung (vertrag : Datum) (genannt : Bool) (a : Abgabe) : Wertung := (Wertung.ofBool genannt).und (formSeit2012 vertrag a)

/-- **§ 164 Abs 2:** Kann der Versicherer die Erhöhung an diesem Tag noch geltend machen? `arglist`: Der Kunde hat arglistig nicht gefragt oder nicht gemeldet. Was dann folgt, sagen §§ 23 bis 30 (`Gefahrerhoehung.leistung`).

* @key p164/abs2/satz1
* @key p164/abs2/satz2 -/
def nochGeltend (erhoehung tag : Datum) (arglist : Wertung) (k : Fristkalender := argKalender) : Wertung :=
  arglist.oder (inDenJahren erhoehung tag k)

/-! ## Selbsttötung und Tötung -/

/-- **§ 169:** Ist der Versicherer frei, weil sich der Versicherte selbst getötet hat? `krankhaft`: Eine krankhafte Störung schloss seinen freien Willen aus; `vertragZahlt`: Der Vertrag zahlt auch sonst, etwa nach drei Jahren. Gilt nur für Versicherungen auf den Todesfall.

* @key p169/t1/satz1
* @key p169/t1/satz2 -/
def freiNachSelbsttoetung (krankhaft : Wertung) (vertragZahlt : Bool) : Wertung := if vertragZahlt then .nein else krankhaft.nicht

/-- Wer den Versicherten getötet hat. -/
inductive Taeter where
  /-- Der Kunde, der das Leben eines anderen versichert hat. -/
  | kunde
  /-- Ein Dritter, der als Bezugsberechtigter bezeichnet ist. -/
  | bezugsberechtigter
  /-- Jemand anderer. -/
  | sonst
  deriving DecidableEq, Repr

/-- Was nach einer Tötung gilt. -/
inductive NachToetung where
  /-- Der Versicherer zahlt nichts, auch keinen Rückkaufswert (§ 176 Abs 2 Satz 2). -/
  | versichererFrei
  /-- Er zahlt, aber nicht an diesen Bezugsberechtigten. -/
  | bezugsrechtWeg
  /-- Er zahlt wie sonst. -/
  | unveraendert
  deriving DecidableEq, Repr

/-- **§ 170:** Folge für die Versicherung. `vorsatz`: Der Täter wollte den Tod oder nahm ihn in Kauf; `widerrechtlich`: nicht etwa Notwehr.

* @key p170/abs1/satz1
* @key p170/abs2/satz1 -/
def nachToetung (t : Taeter) (vorsatz widerrechtlich : Bool) : NachToetung :=
  if !(vorsatz && widerrechtlich) then .unveraendert
  else match t with
    | .kunde => .versichererFrei
    | .bezugsberechtigter => .bezugsrechtWeg
    | .sonst => .unveraendert

/-! ## Meldung -/

/-- Wer den Versicherungsfall melden muss. -/
inductive Meldepflichtiger where
  /-- Niemand. -/
  | niemand
  /-- Der Kunde. -/
  | kunde
  /-- Wer die Leistung bekommt. Er muss auch Auskunft geben und Belege beschaffen. -/
  | berechtigter
  deriving DecidableEq, Repr

/-- **§ 171 Abs 1 Satz 1, Abs 2:** Wer muss melden? `tod`: Versicherungsfall ist der Tod, nicht das Erleben eines Tages; `andererBerechtigt`: Die Leistung steht nicht dem Kunden zu.

* @key p171/abs1/satz1
* @key p171/abs2/satz1 -/
def meldepflichtiger (tod andererBerechtigt : Bool) : Meldepflichtiger := if !tod then .niemand else if andererBerechtigt then .berechtigter else .kunde

/-- **§ 171 Abs 1 Satz 2, § 33 Abs 1:** Ist der Tod rechtzeitig gemeldet? `abgesandt`: Tag des Absendens; `unverzueglich`: ohne schuldhaftes Zögern, nachdem er davon wusste.

* @key p171/abs1/satz2 -/
def rechtzeitigGemeldet (tod abgesandt : Datum) (unverzueglich : Bool) (k : Fristkalender := argKalender) : Wertung :=
  (inFrist k (tageNach tod 3) abgesandt).oder (Wertung.ofBool unverzueglich)

/-! ## Ausnahmen und Klauseln -/

/-- **§ 164a, § 41a:** Kann der Kunde verlangen, dass die Prämie sinkt, weil ein Umstand weggefallen ist, der sie erhöht hat? `sonst`: Nach § 41a könnte er es (`Praemie.herabsetzung`). In der Lebensversicherung nicht.

* @key p164a/t1/satz1 -/
def praemieSinkt (lebensversicherung sonst : Bool) : Bool := !lebensversicherung && sonst

/-- **§ 178 Abs 1 Satz 1, Abs 2:** Kann sich der Versicherer auf eine Klausel berufen, die von §§ 162 bis 165, 169, § 171 Abs 1 Satz 2 oder §§ 172 bis 177 abweicht? `frei` wie bei `Gefahrerhoehung.klauselHaelt`.

* @key p178/abs1/satz1
* @key p178/abs2/satz1 -/
def klausel (v : Vergleich) (frei : Bool) : Bool := klauselHaelt v frei

/-! ## Sätze -/

/-- **Zustimmung nötig?** Ablebensversicherung über 100.000 Euro auf den Ehepartner: ja. Nur 8.000 Euro für das Begräbnis bei festgesetztem Höchstbetrag 9.000: nein. Beim eigenen minderjährigen Kind zählt nur, was bei einem Tod vor dem siebenten Geburtstag gezahlt wird. -/
theorem versvg_leben_einwilligung :
    let p : FremdesLeben := { beiTod := true, leistung := 10000000, eigenesKind := none, begraebnis := 800000, festgesetzt := some 900000 }
    einwilligungNoetig p = true ∧ einwilligungNoetig { p with beiTod := false } = false ∧ einwilligungNoetig { p with leistung := 900000 } = false ∧
    einwilligungNoetig { p with leistung := 900001 } = true ∧ einwilligungNoetig { p with leistung := 850000, festgesetzt := none } = true ∧
    einwilligungNoetig { p with eigenesKind := some 0 } = false ∧ einwilligungNoetig { p with eigenesKind := some 1000000 } = true := by decide

/-- **Welche Zustimmung genügt:** schriftlich vom Versicherten selbst. Ein Bevollmächtigter braucht eine schriftliche Vollmacht. Der Kunde kann nicht für den anderen zustimmen. Kann der Versicherte nicht selbst entscheiden, unterschreibt ein anderer Vertreter. -/
theorem versvg_leben_zustimmung :
    zustimmungGenuegt true .selbst = .ja ∧ zustimmungGenuegt false .selbst = .nein ∧ zustimmungGenuegt true .keineSchriftliche = .nein ∧ zustimmungGenuegt true (.bevollmaechtigter true) = .ja ∧
    zustimmungGenuegt false (.bevollmaechtigter true) = .nein ∧ zustimmungGenuegt true (.bevollmaechtigter false) = .nein ∧ zustimmungGenuegt false .kundeAlsVertreter = .nein ∧
    zustimmungGenuegt false .andererVertreter = .ja ∧ zustimmungGenuegt true .andererVertreter = .offen := by decide

/-- **Auch der Versicherte muss richtig antworten:** Weiß nur er von seiner Krankheit und verschweigt er sie, kann der Versicherer zurücktreten. -/
theorem versvg_leben_anderer :
    let a : Anzeigepflicht.Angabe := { Anzeigepflicht.beispiel with unrichtig := false, kunde := ⟨.unbekannt, .keine⟩ }
    Anzeigepflicht.ruecktrittsrecht a = some false ∧ ruecktrittsrecht a ⟨.bekannt, .leicht⟩ = some true ∧ ruecktrittsrecht a ⟨.unbekannt, .keine⟩ = some false ∧
    ruecktrittsrecht { a with kunde := ⟨.bekannt, .leicht⟩ } ⟨.unbekannt, .keine⟩ = some true ∧ ruecktrittsrecht { a with vertrag := ⟨1959, 4, 5⟩ } ⟨.bekannt, .leicht⟩ = none := by decide

/-- **Zu jung gemacht:** Prämie 40 Euro statt richtig 50. Von 100.000 Euro bleiben 80.000. War die Prämie zu hoch, bleibt die Leistung. Zurücktreten kann der Versicherer nur, wenn er dieses Alter gar nicht versichert. -/
theorem versvg_leben_alter :
    leistungBeiFalschemAlter 10000000 4000 5000 = 8000000 ∧ leistungBeiFalschemAlter 10000000 5000 4000 = 10000000 ∧
    ruecktrittWegenAlter true false = false ∧ ruecktrittWegenAlter true true = true ∧ ruecktrittWegenAlter false true = false := by decide

/-- **Drei Jahre:** Vertrag vom 6. Oktober 2020, Rücktritt bis 6. Oktober 2023, danach nur bei Arglist. Bis Ende 1994 waren es zehn Jahre. -/
theorem versvg_leben_ruecktritt :
    let v : Datum := ⟨2020, 10, 6⟩
    nochRuecktritt v ⟨2023, 10, 6⟩ .nein = .ja ∧ nochRuecktritt v ⟨2023, 10, 7⟩ .nein = .nein ∧ nochRuecktritt v ⟨2023, 10, 7⟩ .ja = .ja ∧ nochRuecktritt v ⟨2023, 10, 7⟩ .offen = .offen ∧
    nochRuecktritt ⟨1988, 5, 4⟩ ⟨1994, 12, 31⟩ .nein = .ja ∧ nochRuecktritt ⟨1988, 5, 4⟩ ⟨1995, 1, 1⟩ .nein = .nein ∧ nochRuecktritt ⟨1984, 5, 4⟩ ⟨1994, 6, 1⟩ .nein = .nein ∧ nochRuecktritt ⟨1985, 2, 1⟩ ⟨1994, 12, 1⟩ .nein = .ja := by decide +kernel

/-- **Tod nach drei Jahren:** Der Versicherer muss zahlen, außer bei Arglist. Bei einem Tod davor gelten die allgemeinen Regeln. Enden die drei Jahre an einem Samstag, zählt ein Tod am Sonntag schon als später; zurücktreten kann der Versicherer noch bis Montag. -/
theorem versvg_leben_leistung :
    let v : Datum := ⟨2020, 10, 6⟩
    jedenfallsLeistung v ⟨2023, 10, 7⟩ .nein = .ja ∧ jedenfallsLeistung v ⟨2023, 10, 6⟩ .nein = .nein ∧ jedenfallsLeistung v ⟨2023, 10, 7⟩ .ja = .nein ∧
    jedenfallsLeistung v ⟨2023, 10, 7⟩ .offen = .offen ∧
    jedenfallsLeistung ⟨2022, 10, 4⟩ ⟨2025, 10, 5⟩ .nein = .ja ∧ jedenfallsLeistung ⟨2022, 10, 4⟩ ⟨2025, 10, 6⟩ .nein = .ja ∧ jedenfallsLeistung ⟨2022, 10, 4⟩ ⟨2025, 10, 4⟩ .nein = .nein ∧
    nochRuecktritt ⟨2022, 10, 4⟩ ⟨2025, 10, 6⟩ .nein = .ja ∧ nochRuecktritt ⟨2022, 10, 4⟩ ⟨2025, 10, 7⟩ .nein = .nein ∧
    jedenfallsLeistung ⟨1988, 5, 4⟩ ⟨1994, 12, 31⟩ .nein = .nein ∧ jedenfallsLeistung ⟨1988, 5, 4⟩ ⟨1995, 1, 1⟩ .nein = .ja := by decide +kernel

/-- **Gefährlicher Beruf oder Sport nach dem Abschluss:** zählt nur, wenn der Vertrag ihn ausdrücklich nennt und der Kunde das in Textform erklärt hat, und nur drei Jahre lang. -/
theorem versvg_leben_gefahr :
    zaehltAlsErhoehung ⟨2020, 1, 1⟩ true (.text true) = .ja ∧ zaehltAlsErhoehung ⟨2020, 1, 1⟩ false .unterschrieben = .nein ∧ zaehltAlsErhoehung ⟨2020, 1, 1⟩ true .muendlich = .nein ∧
    zaehltAlsErhoehung ⟨2012, 6, 30⟩ true (.text true) = .nein ∧ zaehltAlsErhoehung ⟨2012, 6, 30⟩ true .unterschrieben = .ja ∧
    nochGeltend ⟨2020, 10, 6⟩ ⟨2023, 10, 6⟩ .nein = .ja ∧ nochGeltend ⟨2020, 10, 6⟩ ⟨2023, 10, 7⟩ .nein = .nein ∧ nochGeltend ⟨2020, 10, 6⟩ ⟨2023, 10, 7⟩ .ja = .ja := by decide +kernel

/-- **Selbsttötung:** Der Versicherer ist frei. Nicht, wenn eine krankhafte Störung den freien Willen ausschloss oder der Vertrag trotzdem zahlt. -/
theorem versvg_leben_selbsttoetung :
    freiNachSelbsttoetung .nein false = .ja ∧ freiNachSelbsttoetung .ja false = .nein ∧ freiNachSelbsttoetung .offen false = .offen ∧ freiNachSelbsttoetung .nein true = .nein := by decide

/-- **Mord:** Der Kunde als Täter macht den Versicherer frei. Der Bezugsberechtigte als Täter verliert nur sein eigenes Recht. Bei Fahrlässigkeit oder Notwehr ändert sich nichts. -/
theorem versvg_leben_toetung :
    nachToetung .kunde true true = .versichererFrei ∧ nachToetung .bezugsberechtigter true true = .bezugsrechtWeg ∧ nachToetung .sonst true true = .unveraendert ∧
    nachToetung .kunde false true = .unveraendert ∧ nachToetung .bezugsberechtigter true false = .unveraendert := by decide

/-- **Melden:** Tod am Dienstag, 6. Oktober 2026, Absenden bis Freitag, 9. Oktober. Später genügt es, wenn man vorher nichts wusste und dann sofort meldet. Wer das Geld bekommt, muss melden. -/
theorem versvg_leben_melden :
    rechtzeitigGemeldet ⟨2026, 10, 6⟩ ⟨2026, 10, 9⟩ false = .ja ∧ rechtzeitigGemeldet ⟨2026, 10, 6⟩ ⟨2026, 10, 10⟩ false = .nein ∧ rechtzeitigGemeldet ⟨2026, 10, 6⟩ ⟨2026, 10, 20⟩ true = .ja ∧
    rechtzeitigGemeldet ⟨2026, 10, 7⟩ ⟨2026, 10, 12⟩ false = .ja ∧
    meldepflichtiger true true = .berechtigter ∧ meldepflichtiger true false = .kunde ∧ meldepflichtiger false true = .niemand := by decide +kernel

/-- **Klauseln:** Schlechter als das Gesetz darf der Vertrag hier nicht sein. Die Prämie sinkt in der Lebensversicherung nicht, wenn ein Risiko wegfällt. -/
theorem versvg_leben_klausel :
    klausel .schlechter false = false ∧ klausel .mindestensGleich false = true ∧ klausel .schlechter true = true ∧
    praemieSinkt true true = false ∧ praemieSinkt false true = true ∧ praemieSinkt false false = false := by decide

end AustrianLawLean.VersVG.Leben

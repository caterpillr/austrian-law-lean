import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Landes-Vertragsbedienstetengesetz (NÖ LVBG): Teilweise Dienstfreistellung und Sonderurlaub

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Landes-Vertragsbedienstetengesetz, Gesetzesnummer `20000667`,
§ 27 (`LNO40071268`), § 49 (`LNO40058412`). Quelle aller Zitate: RIS, CC BY 4.0.

Zitate:
* **§ 27 Abs 1:** „Vertragsbedienstete können über Antrag vom Dienst freigestellt werden, wenn berücksichtigungswürdige Gründe vorliegen
  und wichtige dienstliche Interessen nicht entgegenstehen. Wenn der Vertragsbedienstete für ein minderjähriges Kind oder für einen
  pflegebedürftigen nahen Angehörigen zu sorgen hat, ist eine Freistellung bis auf die Hälfte der regelmäßigen Wochenarbeitszeit
  (§ 14a Abs. 1) zu gewähren. Das Ausmaß der Freistellung ist so festzulegen, dass die verbleibende Wochenarbeitszeit ein ganzzahliges
  Stundenausmaß umfasst.“
* **§ 27 Abs 2:** „Der Kinderzuschuß, die Studienbeihilfen und die Lehrlingsbeihilfe werden nicht verringert, wenn das
  Beschäftigungsausmaß zumindest die Hälfte der Normalleistung beträgt.“
* **§ 49 Abs 1:** „Soferne nicht wesentliche Interessen entgegenstehen, kann dem Vertragsbediensteten ein Sonderurlaub unter Entfall der
  Bezüge gewährt werden.“ „kann ein Sonderurlaub auch unter Fortzahlung der Bezüge, jedoch längstens für die Dauer eines Jahres gewährt
  werden.“
* **§ 49 Abs 2:** „Dies ist zu verfügen, wenn der Sonderurlaub schon ein Jahr gedauert hat; es sei denn, dass eine weitere Beurlaubung im
  Interesse des Landes liegt. Mehrere Sonderurlaube gelten für die Berechnung der einjährigen Urlaubsdauer als ein Sonderurlaub, solange
  sie nicht durch eine Dienstleistung unterbrochen werden, die mindestens halb so lang ist wie der unmittelbar vorangegangene Sonderurlaub.“
* **§ 49 Abs 5:** „Einem Vertragsbediensteten ist auf sein Ansuchen für den Zeitraum von der Geburt seines Kindes bis längstens zum Ende
  des Beschäftigungsverbotes der Mutter“ … „ein Sonderurlaub unter Entfall der Bezüge (Frühkarenzurlaub) im Ausmaß von bis zu vier Wochen
  zu gewähren, wenn er mit dem Kind und der Mutter im gemeinsamen Haushalt lebt und keine wichtigen dienstlichen Interessen
  entgegenstehen.“
* **§ 49 Abs 6:** „Der Vertragsbedienstete hat die beabsichtigte Inanspruchnahme des Sonderurlaubes gemäß Abs. 5 spätestens zwei Monate
  vor dem voraussichtlichen Geburtstermin bekanntzugeben. Die Dauer und den Beginn dieses Sonderurlaubes hat der Vertragsbedienstete
  spätestens eine Woche vor dem beabsichtigten Antritt bekanntzugeben“.

## Für wen

Das NÖ LVBG betrifft ältere Dienstverhältnisse (seit 1. Juli 2006 gilt für das Land das NÖ Landes-Bedienstetengesetz, siehe
`AustrianLawLean.NOeLVBG.Kuendigung`). **Nicht für Vertragslehrpersonen** an den Privatschulen des Landes: § 69 Abs 2 nimmt für sie § 27 (Teilfreistellung) aus; § 49 Abs 2 gilt für sie nur sinngemäß mit der Lehrverpflichtung. Das Modell prüft nicht,
ob das Gesetz auf eine Person anwendbar ist; Sonderverträge (§ 3) können abweichen.

## Geltungsbeginn

Fassungen laut RIS (Abruf 28. 12. 2026): § 27 seit 30. 1. 2024 (bis 31. 12. 2029; danach entfällt Abs 6, Abs 1 und 2 bleiben), § 49 seit
17. 8. 2021. § 27 Abs 1 ist seit 2015 gleich. § 49 Abs 2, 5 und 6 gelten in der geprüften Fassung seit 30. 1. 2018; davor hieß Abs 5
‚Frühkarenzurlaub für Väter‘, darum sagt `fruehkarenz` für Urlaube vor dem 30. 1. 2018 `none`.

Nach § 71 Abs 7 gilt für vor dem 1. Mai 1995 angetretene Sonderurlaube § 49 Abs 2 in der alten Fassung; nach § 71 Abs 13 gilt für
Kinder, die bis zum 3. September 2004 geboren sind, § 49 Abs 4 in der früheren Rechtslage.

## Lesarten

* **§ 27 Abs 1 Satz 2** („ist … zu gewähren“): Bei Sorge für ein minderjähriges Kind oder einen pflegebedürftigen nahen Angehörigen ist
  die Freistellung bis auf die Hälfte zu gewähren; die Voraussetzungen des Satz 1 (wichtige dienstliche Interessen) prüft das Modell dann
  nicht. ‚Bis auf die Hälfte‘ heißt: Es bleibt mindestens die Hälfte der regelmäßigen Wochenarbeitszeit.
* **„Ein Jahr“ (§ 49 Abs 2):** Das Modell zählt Tage. Ab 366 Tagen ist ein Jahr sicher erreicht, bis 364 Tage sicher nicht; bei genau 365
  Tagen ist das Ergebnis `offen`, weil ein Zeitraum mit 29. Februar 366 Tage hat.
* **§ 49 Abs 6:** ‚zwei Monate vor dem Geburtstermin‘ und ‚eine Woche vor dem Antritt‘: spätestens der Tag zwei Monate (bzw. sieben
  Tage) davor. Fällt dieser Tag auf einen Sonntag oder Feiertag, ist zwischen dem vorangehenden Werktag und dem rechnerischen Tag
  `offen`, ob die Bekanntgabe noch rechtzeitig ist (Verschiebung zurückgerechneter Fristen: offene Lesart).

## Rechtsprechung

Keine zu den modellierten Bestimmungen. Abgefragt am 28. 12. 2026 in den Entscheidungstexten (Justiz und Vwgh) mit ‚NÖ LVBG‘ (Justiz 28 Treffer beim OGH und 5 beim OLG Wien, Vwgh 1 Treffer) und mit ‚LVBG UND
Niederösterreich‘ samt Stichwort (Vorrückung 0, Sonderurlaub 1 je Gericht, befristet 1, Sonderzahlung 1 Justiz).

## Befunde

* Eine Dienstleistung von genau der halben Länge des vorangegangenen Sonderurlaubs unterbricht die Kette schon, eine um einen Tag
  kürzere nicht.
* Die Frühkarenz ist mit höchstens vier Wochen begrenzt, auch wenn das Beschäftigungsverbot der Mutter länger dauert.

## Nicht modelliert

* § 27 Abs 2 (Bezugskürzung außer dem Kinderzuschuss-Grenzfall), Abs 3 und 4 (Lage der Zeiten, vorzeitige Änderung), Abs 5
  (Pflegeteilzeit, Verweis auf § 51a NÖ LBG), Abs 6 (Wiedereingliederungsteilzeit).
* § 49 Abs 3 (Karenzen mit Rechtsanspruch zählen für die Dienstzeit), Abs 4 (weiterer Sonderurlaub bis zum Kindergartenjahr), Abs 7 (nur als
  Teil der Eingabe zu Abs 8) und Abs 9.
* § 49 Abs 6 Satz 3 (Ende der Frühkarenz bei Aufhebung des gemeinsamen Haushalts).
* Ob die Gründe nach § 49 Abs 1 berücksichtigungswürdig sind (Ermessen).
-/

-- Modultabelle: §§ 27 Abs 1 und 2, 49 Abs 1, 2, 5 und 6 NÖ LVBG (Teilfreistellung, Sonderurlaub, Frühkarenz) | `sorge_anspruch`, `halbe_dienstzeit_unterbricht`

namespace AustrianLawLean.NOeLVBG.Sonderurlaub

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die hier modellierten Fassungen gelten ab diesem Tag (siehe Geltungsbeginn). -/
def seit2015 : Datum := ⟨2015, 1, 1⟩

/-- § 49 in der geprüften Gestalt ohne Beschränkung auf Väter. -/
def seit2018 : Datum := ⟨2018, 1, 30⟩

/-! ## Teilweise Dienstfreistellung (§ 27) -/

/-- Antrag auf Teilfreistellung; Zeiten in vollen Wochenstunden. -/
structure Antrag where
  /-- Regelmäßige Wochenarbeitszeit nach § 14a Abs 1 (Eingabe). -/
  vollzeit : Nat
  /-- Beantragte verbleibende Wochenarbeitszeit. -/
  verbleibend : Nat
  /-- Sorge für ein minderjähriges Kind oder einen pflegebedürftigen nahen Angehörigen. -/
  sorge : Bool
  /-- Berücksichtigungswürdige Gründe (Satz 1). -/
  gruende : Wertung := .offen
  /-- Stehen wichtige dienstliche Interessen entgegen (Satz 1)? -/
  interessenEntgegen : Wertung := .offen

/-- Wie ein Antrag nach § 27 Abs 1 steht. -/
inductive Lage where
  /-- Zu gewähren (Satz 2). -/
  | zuGewaehren
  /-- Kann gewährt werden (Satz 1): Ermessen, ein Anspruch folgt daraus nicht. -/
  | moeglich
  /-- Satz 1 trägt nicht (keine Gründe oder Interessen stehen entgegen). -/
  | keineFreistellung
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 27 Abs 1: Lage des Antrags. Ohne Datum: Abs 1 gilt in dieser Form seit 2015, für frühere Anträge ist das Modell nicht gedacht. `none`, wenn nichts freigestellt wird (`verbleibend` nicht unter `vollzeit`). -/
def lage (a : Antrag) : Option Lage :=
  if decide (a.vollzeit ≤ a.verbleibend) then none
  else if a.sorge && decide (a.vollzeit ≤ 2 * a.verbleibend) then some .zuGewaehren
  else some (match a.gruende.und a.interessenEntgegen.nicht with
    | .ja => .moeglich
    | .nein => .keineFreistellung
    | .offen => .offen)

/-- § 27 Abs 1 Satz 2: Mit Sorgepflicht und mindestens halber Wochenarbeitszeit ist zu gewähren, was auch die Wertungen sagen. -/
theorem sorge_anspruch (a : Antrag) (hs : a.sorge = true) (h1 : a.verbleibend < a.vollzeit) (h2 : a.vollzeit ≤ 2 * a.verbleibend) :
    lage a = some .zuGewaehren := by
  have : ¬ a.vollzeit ≤ a.verbleibend := by omega
  unfold lage
  simp [this, hs, h2]

/-- § 27 Abs 2: Werden Kinderzuschuss, Studienbeihilfen und Lehrlingsbeihilfe gekürzt? Nur unter der Hälfte. -/
def zuschussGekuerzt (vollzeit verbleibend : Nat) : Bool := decide (2 * verbleibend < vollzeit)

example : lage ⟨40, 20, true, .nein, .ja⟩ = some .zuGewaehren := by decide
example : lage ⟨40, 19, true, .ja, .nein⟩ = some .moeglich := by decide
example : lage ⟨40, 19, true, .nein, .nein⟩ = some .keineFreistellung := by decide
example : lage ⟨40, 30, false, .offen, .nein⟩ = some .offen := by decide
example : lage ⟨40, 40, true, .ja, .nein⟩ = none := by decide
example : zuschussGekuerzt 40 20 = false ∧ zuschussGekuerzt 40 19 = true := by decide
example : lage ⟨40, 25, true, .offen, .offen⟩ = some .zuGewaehren := sorge_anspruch _ rfl (by decide) (by decide)

/-! ## Sonderurlaub (§ 49 Abs 1 und 2) -/

/-- § 49 Abs 1: Darf ein Sonderurlaub dieser Länge (in Tagen ab `von` bis einschließlich `bis`) unter Fortzahlung der Bezüge gewährt
werden? Er endet spätestens am Tag vor dem Jahrestag (`bis < von + 1 Jahr`). Ohne Bezüge gibt es keine Höchstdauer. -/
def mitBezuegenImRahmen (von bis : Datum) : Bool :=
  let g := Datum.plusJahre von 1
  if g.tag < von.tag then Datum.le bis g else Datum.lt bis g

example : mitBezuegenImRahmen ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ = true ∧ mitBezuegenImRahmen ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩ = false := by
  decide

example : mitBezuegenImRahmen ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩ = true ∧ mitBezuegenImRahmen ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = false := by
  decide

/-- Ein Sonderurlaub mit der danach geleisteten Dienstzeit bis zum nächsten, beides in Tagen. -/
structure Urlaubsabschnitt where
  /-- Dauer des Sonderurlaubs in Kalendertagen. -/
  urlaub : Nat
  /-- Dienstleistung danach, in Kalendertagen. -/
  dienst : Nat
  /-- § 49 Abs 3, 4 und 9: Bleibt dieser Urlaub für dienstzeitabhängige Rechte voll wirksam (etwa Karenz mit Rechtsanspruch oder
  Frühkarenz)? -/
  vollWirksam : Bool

/-- § 49 Abs 2 Satz 3: Unterbricht die Dienstleistung die Kette? Sie muss mindestens halb so lang sein wie der unmittelbar vorangegangene
Sonderurlaub. -/
def unterbricht (vorher : Urlaubsabschnitt) : Bool := decide (vorher.urlaub ≤ 2 * vorher.dienst)

/-- § 49 Abs 2 Satz 3: Tage der zusammengerechneten Kette, `bisher` Tage aus den früheren Urlauben, `rest` die folgenden Abschnitte; die
Kette zählt bis einschließlich des letzten Urlaubs. -/
def kette : Nat → List Urlaubsabschnitt → Nat
  | bisher, [] => bisher
  | bisher, [a] => bisher + a.urlaub
  | bisher, a :: b :: rest => kette (if unterbricht a then 0 else bisher + a.urlaub) (b :: rest)

/-- § 49 Abs 2 Satz 2: Ist zu verfügen, dass die Zeit für dienstzeitabhängige Rechte unberücksichtigt bleibt? Feststehend nur, wenn die
Kette ein Jahr erreicht hat, die weitere Beurlaubung nicht im Interesse des Landes liegt und der letzte Urlaub der Kette nicht kraft
Abs 3, 4 oder 9 voll wirksam bleibt. Frühere voll wirksame Urlaube zählen in der Kette mit (Lesart: Satz 3 nimmt keinen aus). -/
def unberuecksichtigtZuVerfuegen (abschnitte : List Urlaubsabschnitt) (interesseLand : Wertung) : Wertung :=
  if abschnitte.getLast?.any (·.vollWirksam) then .nein
  else
    let n := kette 0 abschnitte
    (if 366 ≤ n then Wertung.ja else if 365 ≤ n then Wertung.offen else Wertung.nein).und interesseLand.nicht

/-- Eine Dienstleistung von mindestens der halben Länge des vorangegangenen Urlaubs beginnt die Zählung neu. -/
theorem halbe_dienstzeit_unterbricht (bisher : Nat) (a b : Urlaubsabschnitt) (h : a.urlaub ≤ 2 * a.dienst) :
    kette bisher [a, b] = b.urlaub := by
  simp [kette, unterbricht, h]

example : kette 0 [⟨200, 100, false⟩, ⟨200, 0, false⟩] = 200 := by decide
example : kette 0 [⟨200, 99, false⟩, ⟨200, 0, false⟩] = 400 := by decide
example : unberuecksichtigtZuVerfuegen [⟨200, 99, false⟩, ⟨166, 0, false⟩] .nein = .ja := by decide
example : unberuecksichtigtZuVerfuegen [⟨200, 99, false⟩, ⟨165, 0, false⟩] .nein = .offen := by decide
example : unberuecksichtigtZuVerfuegen [⟨200, 99, false⟩, ⟨164, 0, false⟩] .nein = .nein := by decide
example : unberuecksichtigtZuVerfuegen [⟨400, 0, false⟩] .offen = .offen := by decide
example : unberuecksichtigtZuVerfuegen [⟨400, 0, false⟩] .ja = .nein := by decide
example : unberuecksichtigtZuVerfuegen [⟨400, 0, true⟩] .nein = .nein := by decide
example : kette 50 [⟨200, 100, false⟩, ⟨10, 0, false⟩] = 10 := halbe_dienstzeit_unterbricht _ _ _ (by decide)

/-! ## Frühkarenzurlaub (§ 49 Abs 5 und 6) -/

/-- § 49 Abs 5: Angaben; Tage als Tageszahlen (`Datum.toTag`). -/
structure Fruehkarenz where
  /-- Geburt des Kindes. -/
  geburt : Nat
  /-- Letzter Tag des Beschäftigungsverbots der Mutter. -/
  verbotEnde : Nat
  /-- Erster Tag des Urlaubs. -/
  von : Nat
  /-- Letzter Tag des Urlaubs. -/
  bis : Nat
  /-- Gemeinsamer Haushalt mit Kind und Mutter. -/
  haushalt : Bool
  /-- § 49 Abs 8: Nimmt eine andere Person den Frühkarenzurlaub (Abs 5 oder 7) für dasselbe Kind, oder geht ihr Ersuchen als das der
  älteren Bediensteten vor? `none`: unbekannt. -/
  andereNimmt : Option Bool
  /-- Stehen wichtige dienstliche Interessen entgegen? -/
  interessenEntgegen : Wertung := .offen

/-- § 49 Abs 5: Anspruch auf den beantragten Frühkarenzurlaub: zwischen Geburt und Ende des Beschäftigungsverbots, höchstens vier Wochen
(28 Tage), im gemeinsamen Haushalt, ohne entgegenstehende wichtige Interessen. Nach Abs 8 darf nur eine Person den Urlaub für dasselbe
Kind nehmen: nimmt ihn eine andere oder geht ihr Ersuchen vor, `nein`; ist das unbekannt, höchstens `offen`. `none` für Urlaube vor dem
30. 1. 2018. -/
def fruehkarenz (f : Fruehkarenz) : Option Wertung :=
  if decide (f.von < Datum.toTag seit2018) then none
  else some <|
    if f.haushalt && decide (f.geburt ≤ f.von) && decide (f.von ≤ f.bis) && decide (f.bis ≤ f.verbotEnde) && decide (f.bis - f.von < 28)
    then match f.andereNimmt with
      | some true => .nein
      | some false => f.interessenEntgegen.nicht
      | none => f.interessenEntgegen.nicht.und .offen
    else .nein

/-- Beispiel: Geburt am 1. März 2027, Verbot bis 26. April (Tag 56), Urlaub ab `von` bis `bis` Tage nach der Geburt. -/
def beispielFruehkarenz (von bis : Nat) (haushalt : Bool) (entgegen : Wertung) (andere : Option Bool := none) : Fruehkarenz :=
  let g := Datum.toTag ⟨2027, 3, 1⟩
  ⟨g, g + 56, g + von, g + bis, haushalt, andere, entgegen⟩

example : fruehkarenz (beispielFruehkarenz 0 27 true .nein (some false)) = some .ja := by decide +kernel
/-- § 49 Abs 8: Nimmt schon eine andere Person den Urlaub, `nein`; ist das unbekannt, `offen`. -/
example : fruehkarenz (beispielFruehkarenz 0 27 true .nein (some true)) = some .nein := by decide +kernel
example : fruehkarenz (beispielFruehkarenz 0 27 true .nein) = some .offen := by decide +kernel
example : fruehkarenz (beispielFruehkarenz 0 28 true .nein) = some .nein := by decide +kernel
example : fruehkarenz { beispielFruehkarenz 0 10 true .nein with von := Datum.toTag ⟨2027, 2, 28⟩ } = some .nein := by decide +kernel
example : fruehkarenz (beispielFruehkarenz 40 57 true .nein) = some .nein := by decide +kernel
example : fruehkarenz (beispielFruehkarenz 0 10 false .nein) = some .nein := by decide +kernel
example : fruehkarenz (beispielFruehkarenz 0 10 true .offen) = some .offen := by decide +kernel
example : fruehkarenz { beispielFruehkarenz 0 10 true .nein with von := Datum.toTag ⟨2018, 1, 29⟩ } = none := by decide +kernel

/-- Grenztage: Der erste Tag der Fassung (30. 1. 2018) zählt; ein einzelner Tag und das Ende am letzten Tag des Beschäftigungsverbots
sind zulässig. -/
example : fruehkarenz ⟨Datum.toTag ⟨2018, 1, 30⟩, Datum.toTag ⟨2018, 3, 30⟩, Datum.toTag ⟨2018, 1, 30⟩, Datum.toTag ⟨2018, 1, 30⟩,
    true, some false, .nein⟩ = some .ja := by decide +kernel
example : fruehkarenz (beispielFruehkarenz 40 56 true .nein (some false)) = some .ja := by decide +kernel

/-- Rechtzeitigkeit einer Bekanntgabe, deren letzter rechnerischer Tag `letzter` ist: bis zum vorangehenden Werktag `ja`, nach dem
rechnerischen Tag `nein`, dazwischen `offen` (ob sich eine zurückgerechnete Frist verschiebt, sagt das Gesetz nicht). -/
def bisLetztem (k : Fristende.Fristkalender) (letzter bekanntgabe : Nat) : Wertung :=
  if bekanntgabe ≤ Fristende.vorangehenderWerktag k letzter then .ja
  else if letzter < bekanntgabe then .nein
  else .offen

/-- § 49 Abs 6 Satz 1: Bekanntgabe der Absicht spätestens zwei Monate vor dem voraussichtlichen Geburtstermin (`termin`). `none` vor
dem 30. 1. 2018. -/
def absichtRechtzeitig (k : Fristende.Fristkalender) (termin bekanntgabe : Datum) : Option Wertung :=
  if Datum.lt termin seit2018 then none
  else some (bisLetztem k (DatumZurueck.monateZurueck termin 2).toTag bekanntgabe.toTag)

/-- § 49 Abs 6 Satz 2: Dauer und Beginn spätestens eine Woche vor dem Antritt; Tage als Tageszahlen. -/
def beginnRechtzeitig (k : Fristende.Fristkalender) (antritt bekanntgabe : Nat) : Option Wertung :=
  if decide (antritt < Datum.toTag seit2018) then none else some (bisLetztem k (antritt - 7) bekanntgabe)

-- Termin 15. Juni 2027: letzter Tag 15. April (Donnerstag).
example : absichtRechtzeitig Fristende.argKalender ⟨2027, 6, 15⟩ ⟨2027, 4, 15⟩ = some .ja := by decide +kernel
example : absichtRechtzeitig Fristende.argKalender ⟨2027, 6, 15⟩ ⟨2027, 4, 16⟩ = some .nein := by decide +kernel
-- Termin 18. Juni 2027: der 18. April ist ein Sonntag; bis Samstag, 17. April, ja, am 18. offen.
example : absichtRechtzeitig Fristende.argKalender ⟨2027, 6, 18⟩ ⟨2027, 4, 17⟩ = some .ja := by decide +kernel
example : absichtRechtzeitig Fristende.argKalender ⟨2027, 6, 18⟩ ⟨2027, 4, 18⟩ = some .offen := by decide +kernel
example : absichtRechtzeitig Fristende.argKalender ⟨2027, 6, 18⟩ ⟨2027, 4, 19⟩ = some .nein := by decide +kernel
example : beginnRechtzeitig Fristende.argKalender (Datum.toTag ⟨2027, 4, 22⟩) (Datum.toTag ⟨2027, 4, 15⟩) = some .ja := by
  decide +kernel
example : beginnRechtzeitig Fristende.argKalender (Datum.toTag ⟨2027, 4, 22⟩) (Datum.toTag ⟨2027, 4, 16⟩) = some .nein := by
  decide +kernel

end AustrianLawLean.NOeLVBG.Sonderurlaub

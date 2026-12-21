import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.VollstreckungVermoegensanordnung

/-!
# Erlöschen der Verbindlichkeit zur Zahlung von Geldstrafen mit dem Tod des Verurteilten (§ 411 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 411 (`NOR12039128`).

Das Modul rechnet, **wie viel von einer Geldstrafe mit dem Tod des Verurteilten erlischt** (`erloschenerBetrag`): der noch nicht vollzogene Teil; der vollzogene Teil bleibt. Für den Verfalls- und Wertersatz gilt das nach dem Text ‚dem Sinne nach‘; ob und wie weit, ist Wertung und Eingabe. Die Brücke `aufforderungNachTod` ruft die Zahlungsaufforderung nach § 409 (`VollstreckungVermoegensanordnung.zahlungsaufforderung`) auf und schließt sie aus, wo die Verbindlichkeit erloschen ist (Allsätze `aufforderung_nach_tod_nie_bei_erloschener_verbindlichkeit` und `aufforderung_ohne_tod_wie_409`); ist offen, ob die Verbindlichkeit erlischt (die Wertung ‚dem Sinne nach‘ beim Verfall), bleibt auch die Aufforderung offen (Satz `aufforderung_offen_bei_offener_wertung`), und bei einer unmöglichen Eingabe (mehr vollzogen als verhängt) gibt die Brücke keine Aussage (nicht geregelt).

Zitate:
* **§ 411 StPO:**
  * § 411 Satz 1: „Mit dem Tod des Verurteilten erlischt die Verbindlichkeit zur Zahlung von Geldstrafen, soweit sie noch nicht vollzogen worden sind.“
  * § 411 Satz 2: „Dies gilt dem Sinne nach für den Verfalls- und Wertersatz.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer). Treffer: § 411: 16 (gelesen: 10). **Die weiteren 6 Treffer sind nicht gelesen.** Nicht abgefragt: VwGH und VfGH.

Gelesen und nicht übernommen: Alle zehn gelesenen Rechtssätze (RS0037316, RS0101494, RS0101491, RS0101500, RS0053388, RS0100337, RS0088485, RS0101510, RS0096316, RS0100257) betreffen das Gnadenverfahren und nennen Absätze (Abs 2, Abs 4) und einen Wortlaut zu § 411, die es in der geltenden Fassung nicht gibt (die geltende Bestimmung hat zwei Sätze ohne Absatzzählung und regelt den Tod des Verurteilten). Sie sind zu einer früheren Fassung ergangen und tragen keine Rechenregel für den heutigen Text. Nicht geprüft: ob die Rechtssätze dort heute noch gelten, wo das Gnadenrecht geregelt ist.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚soweit sie noch nicht vollzogen worden sind‘ (Satz 1):** Das Modell rechnet den Betrag als Differenz in Cent; ob eine teilweise vollzogene Ersatzfreiheitsstrafe oder eine Teilzahlung ‚vollzogen‘ ist und wie sie anzurechnen wäre, regelt der Text nicht (Eingabe: bereits vollzogener Betrag in Cent).
* **‚dem Sinne nach‘ (Satz 2):** Ob die Regel für den Verfalls- und Wertersatz genauso wirkt wie für die Geldstrafe, ist Wertung (Eingabe, Voreinstellung offen). Die Konfiskation (§ 19a StGB) nennt der Text nicht: nicht geregelt.
* **‚Verfalls- und Wertersatz‘ (Satz 2):** Das Modell ordnet den Verfallsbetrag nach § 20 Abs 3 StGB zu (`VollstreckungVermoegensanordnung.Zahlungsanspruch.verfallNach20Abs3`); eine genauere Abgrenzung von Verfall und Wertersatz ist nicht modelliert.
* **Erlöschen und Zahlungsaufforderung:** Dass nach dem Erlöschen keine Aufforderung nach § 409 mehr ergeht, folgt aus ‚erlischt die Verbindlichkeit zur Zahlung‘ (Folgerung, Annahme; der Text sagt es nicht ausdrücklich).

## Befunde

* **Erlöschen (`erloschener_betrag_beispiele`):** Mit dem Tod erlischt der noch nicht vollzogene Teil der Geldstrafe; nie mehr als der Betrag (`erloschenes_nie_mehr_als_betrag`) und zusammen mit dem vollzogenen Teil genau der Betrag (`erloschenes_plus_vollzogenes_ist_betrag`).
* **Nur mit dem Tod:** Ohne den Tod sagt § 411 nichts (nicht geregelt).
* **Verfall (`verfallsbetrag_nach_wertung_beispiele`):** Für den Verfallsbetrag hängt das Erlöschen an der Wertung ‚dem Sinne nach‘; offen bleibt offen.
* **Brücke (`aufforderung_nach_tod_nie_bei_erloschener_verbindlichkeit`, `aufforderung_offen_bei_offener_wertung`):** Wo die Verbindlichkeit erloschen ist, ergeht keine Zahlungsaufforderung nach § 409; wo offen ist, ob sie erloschen ist, bleibt die Aufforderung offen (erloschen: ausgeschlossen, sonst § 409: zwei verschiedene Ausgänge).

**Annahmen:** Beträge sind Cent. Der Tod ist Eingabe. Die Zuordnung des Verfalls- und Wertersatzes zum Zahlungsanspruch ‚Verfall nach § 20 Abs 3 StGB‘ ist Annahme; die Konfiskation ist nicht genannt.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 16 Mutanten, 12 gültig, 12 getötet, 0 überlebt, 4 ungültig. Alle 8 Sätze brechen mindestens einen Mutanten; keine Definition ohne Killer. Dazu 3 gezielte Mutanten an `aufforderungNachTod` (offen zu nach § 409, Betrag zu nicht geregelt, § 409 ignoriert), alle getötet. Siehe den Bericht zum Paket (`reviews/2026-12-21-stpo-paket-16.md`).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 411 StPO, §§ 409, 20 StGB | `erloschener_betrag_beispiele`, `erloschenes_nie_mehr_als_betrag`, `erloschenes_plus_vollzogenes_ist_betrag`, `verfallsbetrag_nach_wertung_beispiele`, `aufforderung_nach_tod_nie_bei_erloschener_verbindlichkeit`

namespace AustrianLawLean.StPO.ErloeschenGeldstrafeTod

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.VollstreckungVermoegensanordnung (Zahlungsanspruch BedingteNachsicht zahlungsaufforderung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Was mit dem Tod erlischt: der erloschene Betrag in Cent, ‚nicht geregelt‘, ‚offen‘ (die Wertung ‚dem Sinne nach‘ ist offen) oder eine unmögliche Eingabe (mehr vollzogen als verhängt). -/
inductive Erloeschen where
  | betrag (cent : Nat)
  | nichtGeregelt
  | offen
  | unmoeglicheEingabe
  deriving DecidableEq, Repr

/-- § 411 Satz 1 und 2: Mit dem Tod des Verurteilten erlischt die Verbindlichkeit zur Zahlung von Geldstrafen, soweit sie noch nicht vollzogen worden sind: der Betrag ist die Geldstrafe abzüglich des schon vollzogenen Teils; der vollzogene Teil bleibt. Dasselbe gilt dem Sinne nach für den Verfalls- und Wertersatz (hier der Verfallsbetrag nach § 20 Abs 3 StGB): hängt an der Wertung ‚dem Sinne nach‘ (ja: derselbe Betrag; nein: nicht geregelt; offen: offen). Die Konfiskation und der Fall ohne Tod regelt § 411 nicht (nicht geregelt). Mehr vollzogen als verhängt ist eine unmögliche Eingabe.
    * @key p411/t1/satz1
    * @key p411/t1/satz2 -/
def erloschenerBetrag (a : Zahlungsanspruch) (verurteilterGestorben : Bool) (betragCent vollzogenCent : Nat) (demSinneNach : Wertung) : Erloeschen :=
  if !verurteilterGestorben then .nichtGeregelt
  else if betragCent < vollzogenCent then .unmoeglicheEingabe
  else
    match a with
    | .geldstrafe => .betrag (betragCent - vollzogenCent)
    | .verfallNach20Abs3 =>
      (match demSinneNach with
        | .ja => .betrag (betragCent - vollzogenCent)
        | .nein => .nichtGeregelt
        | .offen => .offen)
    | .konfiskationNach19aAbs1a => .nichtGeregelt

/-- Beispiele zu § 411, beidseitig: Geldstrafe 1000 Cent, nichts vollzogen, 400 vollzogen, ganz vollzogen (nichts erlischt, Grenze), mehr vollzogen als verhängt (unmöglich); ohne Tod nichts; Verfall nach der Wertung; Konfiskation nicht genannt. -/
theorem erloschener_betrag_beispiele :
    erloschenerBetrag .geldstrafe true 1000 0 .nein = .betrag 1000 ∧ erloschenerBetrag .geldstrafe true 1000 400 .nein = .betrag 600 ∧
    erloschenerBetrag .geldstrafe true 1000 1000 .nein = .betrag 0 ∧ erloschenerBetrag .geldstrafe true 1000 1001 .nein = .unmoeglicheEingabe ∧
    erloschenerBetrag .geldstrafe false 1000 0 .ja = .nichtGeregelt ∧
    erloschenerBetrag .konfiskationNach19aAbs1a true 1000 0 .ja = .nichtGeregelt := by
  decide

/-- Verfallsbetrag: ‚dem Sinne nach‘ ja: derselbe Betrag wie bei der Geldstrafe; nein: nicht geregelt; offen: offen. -/
theorem verfallsbetrag_nach_wertung_beispiele :
    erloschenerBetrag .verfallNach20Abs3 true 1000 400 .ja = .betrag 600 ∧ erloschenerBetrag .verfallNach20Abs3 true 1000 400 .nein = .nichtGeregelt ∧
    erloschenerBetrag .verfallNach20Abs3 true 1000 400 .offen = .offen ∧ erloschenerBetrag .verfallNach20Abs3 false 1000 400 .ja = .nichtGeregelt := by
  decide

/-- Der erloschene Betrag ist nie größer als der verhängte Betrag (Allsatz über Anspruch, Betrag, Vollzug und Wertung). -/
theorem erloschenes_nie_mehr_als_betrag (a : Zahlungsanspruch) (t : Bool) (b v : Nat) (w : Wertung) (x : Nat)
    (h : erloschenerBetrag a t b v w = .betrag x) : x ≤ b := by
  unfold erloschenerBetrag at h
  split at h <;> try (simp at h; done)
  split at h <;> try (simp at h; done)
  cases a <;> simp at h
  · omega
  · cases w <;> simp at h <;> omega

/-- Der erloschene Teil und der vollzogene Teil ergeben zusammen genau den verhängten Betrag (Allsatz): der vollzogene Teil bleibt, der Rest erlischt. -/
theorem erloschenes_plus_vollzogenes_ist_betrag (a : Zahlungsanspruch) (t : Bool) (b v : Nat) (w : Wertung) (x : Nat)
    (h : erloschenerBetrag a t b v w = .betrag x) : x + v = b := by
  unfold erloschenerBetrag at h
  split at h <;> try (simp at h; done)
  split at h <;> try (simp at h; done)
  cases a <;> simp at h
  · omega
  · cases w <;> simp at h <;> omega

/-- Brücke zu § 409: Die Zahlungsaufforderung nach § 409 Abs 1 (`VollstreckungVermoegensanordnung.zahlungsaufforderung`) ergeht nicht, soweit die Verbindlichkeit zur Zahlung mit dem Tod erloschen ist (`ausgeschlossen`, Folgerung aus ‚erlischt die Verbindlichkeit‘, Annahme im Kopf); erlischt sie nicht (kein Tod, Konfiskation, Verfall nach der Wertung nicht), gilt § 409. Ist offen, ob sie erlischt (Wertung ‚dem Sinne nach‘ offen), ist die Aufforderung offen (§ 409 kennt keinen Ausschluss: Erlischt die Verbindlichkeit, ist sie ausgeschlossen, sonst gilt § 409, zwei verschiedene Ausgänge). Bei einer unmöglichen Eingabe (mehr vollzogen als verhängt) gibt die Brücke keine Aussage (nicht geregelt).
    * @key p411/t1/satz1 -/
def aufforderungNachTod (a : Zahlungsanspruch) (rechtskraeftig : Bool) (betragCent : Nat) (n : BedingteNachsicht) (nichtUnverzueglichErlegt : Bool)
    (verurteilterGestorben : Bool) (vollzogenCent : Nat) (demSinneNach : Wertung) : Ausgang :=
  let nach409 := zahlungsaufforderung a rechtskraeftig betragCent n nichtUnverzueglichErlegt
  match erloschenerBetrag a verurteilterGestorben betragCent vollzogenCent demSinneNach with
  | .betrag _ => .ausgeschlossen
  | .offen => .offen
  | .unmoeglicheEingabe => .nichtGeregelt
  | .nichtGeregelt => nach409

/-- Allsatz: Ist die Verbindlichkeit erloschen, ergeht keine Zahlungsaufforderung, welche Geldstrafe, Rechtskraft, Nachsicht und Erlegung auch vorliegen. -/
theorem aufforderung_nach_tod_nie_bei_erloschener_verbindlichkeit (a : Zahlungsanspruch) (rk : Bool) (b : Nat) (n : BedingteNachsicht) (e t : Bool) (v : Nat) (w : Wertung) (x : Nat)
    (h : erloschenerBetrag a t b v w = .betrag x) : aufforderungNachTod a rk b n e t v w = .ausgeschlossen := by
  simp [aufforderungNachTod, h]

/-- Allsatz: Ohne den Tod gilt § 409 unverändert (die Aufforderung ist die des § 409). -/
theorem aufforderung_ohne_tod_wie_409 (a : Zahlungsanspruch) (rk : Bool) (b : Nat) (n : BedingteNachsicht) (e : Bool) (v : Nat) (w : Wertung) :
    aufforderungNachTod a rk b n e false v w = zahlungsaufforderung a rk b n e := by
  simp [aufforderungNachTod, erloschenerBetrag]

/-- Ist offen, ob die Verbindlichkeit erlischt, bleibt die Aufforderung offen (Allsatz über Anspruch, Betrag, Nachsicht, Erlegung und Vollzug): § 409 allein (besteht oder nicht geregelt) und das Erlöschen (ausgeschlossen) sind zwei verschiedene Ausgänge. -/
theorem aufforderung_offen_bei_offener_wertung (a : Zahlungsanspruch) (rk : Bool) (b : Nat) (n : BedingteNachsicht) (e : Bool) (v : Nat)
    (h : erloschenerBetrag a true b v .offen = .offen) :
    aufforderungNachTod a rk b n e true v .offen = .offen := by
  simp [aufforderungNachTod, h]

/-- Beispiele zur Brücke: Nach dem Tod keine Aufforderung für die Geldstrafe; ohne Tod besteht sie; beim Verfall mit offener Wertung bleibt die Aufforderung offen; eine unmögliche Eingabe gibt keine Aussage. -/
theorem aufforderung_nach_tod_beispiele :
    aufforderungNachTod .geldstrafe true 1000 .keine true true 0 .nein = .ausgeschlossen ∧
    aufforderungNachTod .geldstrafe true 1000 .keine true false 0 .nein = .besteht ∧
    aufforderungNachTod .verfallNach20Abs3 true 1000 .keine true true 0 .ja = .ausgeschlossen ∧
    aufforderungNachTod .verfallNach20Abs3 true 1000 .keine true true 0 .offen = .offen ∧
    aufforderungNachTod .verfallNach20Abs3 false 1000 .keine true true 0 .offen = .offen ∧
    aufforderungNachTod .verfallNach20Abs3 true 1000 .keine true true 0 .nein = .besteht ∧
    aufforderungNachTod .geldstrafe true 1000 .keine true true 1001 .nein = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.ErloeschenGeldstrafeTod

import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Gemeindebeamten-Kranken- und Unfallfürsorge: Hinterbliebenenrenten und ihre Höchstgrenze (§§ 46, 48, 49, 50, 51 TGKUFG 2026)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung des Gemeindebeamten-Kranken- und Unfallfürsorgegesetzes 2026 (Tirol, LGBl. Nr. 71/2026, Gesetzesnummer 20001069; RIS-Abkürzung „GKUFG 2026“), Abruf für den
31. Dezember 2026; das Gesetz tritt am 1. Oktober 2026 in Kraft (§ 82 Abs 1 `LTI40055805`). Dokumentnummern: § 46 `LTI40055769`,
§ 47 `LTI40055770`, § 48 `LTI40055771`, § 49 `LTI40055772`, § 50 `LTI40055773`, § 51 `LTI40055774`.
Für Ereignisse vor dem 1. Oktober 2026 gibt es keine Übergangsregel (§ 82 Abs 3 betrifft nur Verfahren nach dem alten § 87a).
Das Inkrafttreten prüft nur `witwenAnspruchNeu` (Eingabe); die übrigen Funktionen setzen einen Todesfall ab dem
1. Oktober 2026 voraus (siehe `## Geltungsbeginn`).

## Geltungsbeginn

Gelesen: § 82 Abs 1 (Inkrafttreten am 1. Oktober 2026) und Abs 3 (Übergangsregel nur für Verfahren nach dem alten § 87a). Für Todesfälle
vor dem 1. Oktober 2026 gibt es in diesem Gesetz keine Regel: `witwenAnspruchNeu` gibt dort `offen` aus (Grenzfall: `tir_witwen_vor_inkraft_offen`).

## Zitate

* **§ 46 Abs 1:** „Im Fall des durch einen Dienstunfall oder durch eine Berufskrankheit verursachten Todes eines Beamten gebührt der
  Witwe (dem Witwer) bis zu ihrem (seinem) Tod oder ihrer (seiner) Wiederverehelichung eine Witwen-(Witwer-)Rente von 20 v.H. der
  Bemessungsgrundlage.“
* **§ 46 Abs 2:** „Die Witwen-(Witwer-)Rente beträgt 40 v.H. der Bemessungsgrundlage, wenn die Witwe das 60., der Witwer das 65.
  Lebensjahr vollendet hat. Das gleiche gilt für die Dauer einer durch Krankheit oder Gebrechen verursachten Minderung der
  Erwerbsfähigkeit einer Witwe (eines Witwers) um mindestens 50 v. H., wenn diese Minderung länger als drei Monate gedauert hat.“
* **§ 46 Abs 3:** „Die Witwe (der Witwer) hat keinen Anspruch auf Witwen- (Witwer-)Rente, wenn die Ehe erst nach dem Entstehen des
  Anspruches (§ 20) geschlossen wurde und der Tod des Beamten innerhalb des ersten Jahres der Ehe eingetreten ist, es sei denn, dass in
  der Ehe oder vor der Eheschließung ein gemeinsames Kindes geboren wurde.“
* **§ 46 Abs 4:** „Der Witwe (dem Witwer) gebührt im Fall ihrer (seiner) Wiederverehelichung eine Abfindung in der Höhe des 35fachen der
  Witwen-(Witwer-)Rente nach Abs. 1.“
* **§ 48 Abs 2:** „Die Waisenrente beträgt für jede Halbwaise 20 v.H., für jede Vollwaise 30 v.H. der Bemessungsgrundlage.“
* **§ 49:** „… Eltern- bzw. Geschwisterrente von zusammen 20 v.H. der Bemessungsgrundlage, wenn der Anspruchsberechtigte ihren
  Lebensunterhalt überwiegend bestritten hat.“
* **§ 50 Abs 1 und 2:** „Das Gesamtausmaß der Renten nach den §§ 46, 47 und 48 darf 80 v.H. der Bemessungsgrundlage nicht übersteigen.
  Innerhalb dieses Höchstausmaßes sind die einzelnen Renten verhältnismäßig zu kürzen.“ „Ansprüche nach § 49 bestehen nur insoweit, als
  die Renten nach den §§ 46, 47 und 48 das im Abs. 1 vorgesehene Höchstausmaß nicht erschöpfen.“
* **§ 51:** „… eine einmalige Beihilfe im Ausmaß des Sechsfachen der Bemessungsgrundlage der letzten Rente des verstorbenen
  Schwerversehrten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `judikatur "GdBKUFG Tir 1998" --gericht Vwgh` (25 Treffer) und `"GdBUFG Tir" --gericht Vwgh` (5 Treffer); zur Höchstgrenze
des § 50 und zur Witwenrente keine Rechtssätze zum Vorgängergesetz gefunden, die über den Wortlaut hinausgehen. Lvwg, Vfgh und Justiz:
keine Treffer. Die Treffer betreffen die Versehrtenrente (siehe `Versehrtenrente.lean`); hier kein Rechtssatz.

## Befunde

* **Die Abfindung nach § 46 Abs 4 kennt nur den Satz des Absatzes 1 (`wiederverheiratungsAbfindung`):** Sie beträgt das 35fache der
  Rente mit 20 v. H., also das Siebenfache der Bemessungsgrundlage, auch wenn die Witwe nach Abs 2 eine Rente von 40 v. H. bezog. Der
  Wortlaut verweist auf „Abs. 1“, nicht auf die Rente nach Abs 2; das ist der Wortlaut, keine Lesart. Ob die nach § 50 Abs 1
  gekürzte Rente zu vervielfachen ist, ist offen; `wiederverheiratungsAbfindung` rechnet ungekürzt.
* **Für den Satz von 40 v. H. genügt einer von zwei Tatbeständen (`witwenSatz`):** Die Altersgrenze (60 für die Witwe, 65 für den Witwer) und die
  Minderung von mindestens 50 v. H. über drei Monate sind Eingaben; ein `ja` in einer von beiden ergibt 40 v. H., beide `nein` 20 v. H.,
  sonst `offen`. Die Altersgrenze hängt am Geschlecht des Hinterbliebenen; der Aufrufer rechnet sie aus dem Geburtsdatum.
* **Die Ehe nach dem Anspruch (§ 46 Abs 3) ist ein Ausschluss mit Ausnahme (`witwenAnspruch`; „geboren wurde“ gilt auch für ein verstorbenes Kind):** Sie schließt nur aus, wenn die Ehe erst
  nach dem Entstehen des Anspruchs geschlossen wurde, der Tod im ersten Ehejahr eintrat und nicht in der Ehe oder vor der
  Eheschließung ein gemeinsames Kind geboren wurde. Jedes
  dieser Merkmale ist eine Eingabe; eine offene Eingabe ergibt `offen`.
* **Die Höchstgrenze kürzt verhältnismäßig, der Elternanspruch bekommt nur den Rest (`elternRente`, `anteilGekuerzt`):** Die Summe der
  Renten nach §§ 46 bis 48 ist auf 80 v. H. begrenzt; § 49 ist nur der Rest bis 80 v. H., höchstens 20 v. H. Die verhältnismäßige Kürzung
  ist nur ganzzahlig in Cent, sonst `none`.
* **Keine Rundung im Gesetz:** wie bei § 40 der Versehrtenrente gibt es keine Rundungsregel; `none` heißt „nicht ganzzahlig in Cent“.

## Nicht modelliert

* § 47 (frühere Ehefrau, früherer Ehemann): Unterhaltsbetrag und Anpassung über die Dienstklasse V (§ 47 Abs 4) und die Befristung (§ 47 Abs 3) brauchen Eingaben, die der Text nicht festlegt; nicht modelliert (die Antragsfrist rechnet `TirGemKUFG.Fristen.anfallTag`).
* § 46 Abs 5 bis 7 (Wiederaufleben der Witwenrente nach einer neuen Ehe, Anrechnung von Unterhalt, Kapitalabfindung; § 47 Abs 7 lit b): nicht modelliert.
* § 52 (eingetragene Partner): der Text ordnet an, dass §§ 46 und 47 (ohne Abs 7 lit b) und § 51 sinngemäß auf eingetragene Partner anzuwenden sind. Das Modell rechnet die Partner nicht gesondert.
* § 46 Abs 1 und § 48 Abs 1 (Tod durch Dienstunfall oder Berufskrankheit): die Modelle nehmen den Todesfall als Voraussetzung an, prüfen ihn aber nicht; er ist vom Aufrufer zu prüfen.
* § 46 Abs 2 und § 49 (Bedürftigkeit, überwiegender Unterhalt, Rangfolge Eltern, Großeltern, Geschwister, Antrag nach § 47 Abs 2 sinngemäß): nicht modelliert; der Antrag steht in `TirGemKUFG.Fristen`.
* § 51 (Witwenbeihilfe): nur der Betrag (Sechsfaches); die Voraussetzung ‚Schwerversehrter, Tod nicht durch Unfall‘ ist nicht geprüft, ebenso wenig der nach § 51 zweiter Satz
  sinngemäß geltende Ausschluss des § 46 Abs 3.
* § 26 (Erlöschen): Renten nach §§ 46 bis 48 erlöschen auch mit dem Verlust des Anspruchs auf Versorgungsbezüge nach dem
  Pensionsgesetz 1965 (§ 26 Abs 1 lit c); befristete Renten und Renten nach § 49 haben eigene Erlöschensgründe.
* § 29 Abs 2 (Neufestsetzung): bei geänderter Minderung nur ab 5 v. H. Änderung und nicht vor Ablauf eines Jahres nach der letzten
  Festsetzung.
* § 16 Abs 1 (Stadtgemeinde Innsbruck ausgenommen) und § 81 (Innsbruck): nicht modelliert.
* § 31 (Verwirkung bei Freiheitsstrafe über ein Jahr; Hinterbliebene nach § 31 Abs 2): nicht modelliert.
* § 48 Abs 1 (Kinder und Stiefkinder als Waisen, Dauer nach § 2 Abs 2): Angehörigeneigenschaft ist nicht Gegenstand dieses Moduls.
* § 50 Abs 1 (verhältnismäßige Kürzung der Renten nach §§ 46 bis 48): `anteilGekuerzt` rechnet den gekürzten Anteil einer
  einzelnen Rente; wer mitzählt, ist Eingabe.

## Beispiele und Sätze

-/
-- Modultabelle: §§ 46, 48, 49, 50, 51 GKUFG 2026 (Witwen-, Waisen- und Elternrente, Höchstausmaß, Witwenbeihilfe) | `witwen_ausschluss_alle_drei`, `eltern_hoechstens_20`, `eltern_nichts_bei_erschoepfung`, `gesamt_hoechstens_80`, `anteil_nicht_mehr_als_p`

namespace AustrianLawLean.TirGemKUFG.Hinterbliebene

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Der Satz einer Witwen-(Witwer-)Rente in v. H. der Bemessungsgrundlage (§ 46 Abs 1 und 2). `offen`, wenn die Tatsachen fehlen. -/
inductive WitwenSatz where
  | zwanzig
  | vierzig
  | offen
  deriving DecidableEq, Repr

/-- Der Hundertsatz des Satzes (`none` bei `offen`). -/
def WitwenSatz.prozent : WitwenSatz → Option Nat
  | .zwanzig => some 20
  | .vierzig => some 40
  | .offen => none

/-- Satz nach § 46 Abs 1 und 2: 40 v. H., wenn die Altersgrenze erreicht ist (Witwe 60, Witwer 65) oder die Erwerbsminderung von mindestens
50 v. H. länger als drei Monate gedauert hat. Beide Tatsachen sind Eingaben. -/
def witwenSatz (altersgrenze erwerbsgemindert : Wertung) : WitwenSatz :=
  match AustrianLawLean.Grundlagen.Wertung.Wertung.oder altersgrenze erwerbsgemindert with
  | ja => .vierzig
  | nein => .zwanzig
  | offen => .offen

/-- Anspruch auf Witwen-(Witwer-)Rente nach § 46 Abs 3: `nein`, wenn die Ehe erst nach dem Anspruch geschlossen wurde, der Tod im
ersten Ehejahr eintrat und kein gemeinsames Kind geboren wurde (alle drei Tatsachen `ja`). Ein Kind (`ja`) hebt den Ausschluss auf. -/
def witwenAnspruch (ehejungNachAnspruch todImErstenJahr gemeinsamesKindGeboren : Wertung) : Wertung :=
  AustrianLawLean.Grundlagen.Wertung.Wertung.nicht
    (AustrianLawLean.Grundlagen.Wertung.Wertung.und ehejungNachAnspruch
      (AustrianLawLean.Grundlagen.Wertung.Wertung.und todImErstenJahr
        (AustrianLawLean.Grundlagen.Wertung.Wertung.nicht gemeinsamesKindGeboren)))

/-- Anspruch nach § 46 Abs 3 für Todesfälle nach dem 1. Oktober 2026 (§ 82 Abs 1). Davor gibt es keine Übergangsregel: `offen`. -/
def witwenAnspruchNeu (nachInkraft ehejungNachAnspruch todImErstenJahr gemeinsamesKindGeboren : Wertung) : Wertung :=
  match nachInkraft with
  | ja => witwenAnspruch ehejungNachAnspruch todImErstenJahr gemeinsamesKindGeboren
  | nein => offen
  | offen => offen

/-- Abfindung bei Wiederverehelichung (§ 46 Abs 4): das 35fache der Rente nach Abs 1, also 35 × 20 v. H. = 7 × der Bemessungsgrundlage
(in Cent). Ganzzahlig für jede Bemessungsgrundlage, keine Rundung nötig. -/
def wiederverheiratungsAbfindung (bgl : Nat) : Nat := 7 * bgl

/-- Waisen (§ 48 Abs 2). -/
inductive Waise where
  | halb
  | voll
  deriving DecidableEq, Repr

/-- Hundertsatz der Waisenrente (§ 48 Abs 2). -/
def waisenSatz : Waise → Nat
  | .halb => 20
  | .voll => 30

/-- Eltern- und Geschwisterrente in v. H. (§ 49 in Verbindung mit § 50 Abs 2): zusammen höchstens 20 v. H., nur soweit die Renten nach
§§ 46 bis 48 mit der Summe `summe` die Grenze von 80 v. H. nicht erschöpfen. Ist die Summe über 80, gibt es nichts. -/
def elternRente (summe : Nat) : Nat :=
  if summe ≤ 80 then min 20 (80 - summe) else 0

/-- Gesamtausmaß nach § 50 Abs 1: die Summe wird auf 80 v. H. begrenzt. -/
def gesamtGekuerzt (summe : Nat) : Nat := min summe 80

/-- Eine einzelne Rente nach der verhältnismäßigen Kürzung des § 50 Abs 1 (Cent): ungekürzt, wenn die Summe `summe` (v. H.) höchstens
80 ist, sonst `p · 80 / summe`. `none`, wenn das nicht ganzzahlig in Cent ist (keine Rundungsregel im Gesetz). -/
def anteilGekuerzt (p summe : Nat) : Option Nat :=
  if summe ≤ 80 then some p
  else if (p * 80) % summe = 0 then some (p * 80 / summe)
  else none

/-- Witwenbeihilfe nach § 51: das Sechsfache der Bemessungsgrundlage der letzten Rente (Cent). Geltend zu machen binnen zwei Jahren
    nach dem Tod (§ 24 Abs 4, siehe `TirGemKUFG.Fristen`). -/
def witwenbeihilfe (bgl : Nat) : Nat := 6 * bgl

/-! ## Sätze -/

/-- Grenzfall: Todesfall vor dem Inkrafttreten (1. Oktober 2026): kein Ergebnis aus diesem Gesetz, auch nicht `nein`. -/
theorem tir_witwen_vor_inkraft_offen (e t k : Wertung) : witwenAnspruchNeu nein e t k = offen := rfl

/-- Beispiel: Bemessungsgrundlage 2 000,00 Euro ⇒ Abfindung 14 000,00 Euro (35 × 400,00 Euro); nicht 35 × 800,00 Euro. -/
example : wiederverheiratungsAbfindung 200000 = 1400000 := by decide

/-- Die Satzwahl ist `offen`, solange eine Tatsache fehlt und die andere nicht `ja` ist. -/
example : witwenSatz offen nein = .offen ∧ witwenSatz offen ja = .vierzig ∧ witwenSatz nein nein = .zwanzig := by
  decide

/-- Ein Anspruch wird ausgeschlossen, wenn alle drei Umstände des § 46 Abs 3 erfüllt sind. -/
theorem witwen_ausschluss_alle_drei :
    witwenAnspruch ja ja nein = nein := by
  decide

/-- Beispiel: Ehe nach dem Anspruch, Tod im ersten Jahr, aber ein gemeinsames Kind ⇒ kein Ausschluss. -/
example : witwenAnspruch ja ja ja = ja := by decide

/-- Die Eltern- und Geschwisterrente erreicht höchstens 20 v. H. -/
theorem eltern_hoechstens_20 (s : Nat) : elternRente s ≤ 20 := by
  unfold elternRente
  split
  · exact Nat.min_le_left _ _
  · omega

/-- Wenn die Renten nach §§ 46 bis 48 die 80 v. H. erschöpfen, bekommen die Eltern nichts. -/
theorem eltern_nichts_bei_erschoepfung (s : Nat) (h : 80 ≤ s) : elternRente s = 0 := by
  unfold elternRente
  split
  · omega
  · rfl

/-- Beispiel: Renten von 60 v. H. ⇒ Eltern 20 v. H.; Renten von 70 v. H. ⇒ Eltern 10 v. H. (Rest bis 80). -/
example : elternRente 60 = 20 ∧ elternRente 70 = 10 := by decide

/-- Das Gesamtausmaß nach § 50 Abs 1 ist nie über 80 v. H. -/
theorem gesamt_hoechstens_80 (s : Nat) : gesamtGekuerzt s ≤ 80 :=
  Nat.min_le_right _ _

/-- Eine gekürzte Rente ist nie größer als die ungekürzte, wenn die Summe über 80 liegt und die Kürzung ganzzahlig ist. -/
theorem anteil_nicht_mehr_als_p (p s q : Nat) (hs : 80 < s) (h : anteilGekuerzt p s = some q) : q ≤ p := by
  unfold anteilGekuerzt at h
  split at h
  · omega
  · split at h
    · injection h with h
      subst h
      apply Nat.div_le_of_le_mul
      calc p * 80 ≤ p * s := Nat.mul_le_mul_left p (Nat.le_of_lt hs)
        _ = s * p := Nat.mul_comm p s
    · cases h

/-- Beispiel: Witwe 40, eine Vollwaise 30 und zwei Halbwaisen je 20 v. H. (zusammen 110) ⇒ Gesamtausmaß 80; Eltern bekommen nichts. -/
example : gesamtGekuerzt 110 = 80 ∧ elternRente 110 = 0 := by decide

/-- Beispiel: Witwenbeihilfe nach § 51 bei einer Bemessungsgrundlage von 1 000,00 Euro: 6 000,00 Euro. -/
example : witwenbeihilfe 100000 = 600000 := by decide

/-- Beispiel: Eine Vollwaise (30 v. H.) mit Bemessungsgrundlage 1 000,00 Euro erhält 300,00 Euro. -/
example : (waisenSatz .voll * 100000 / 100 = 30000) := by decide

end AustrianLawLean.TirGemKUFG.Hinterbliebene

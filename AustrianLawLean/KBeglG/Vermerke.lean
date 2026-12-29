import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Konsularbeglaubigungsgesetz (KBeglG): Vermerke der Vertretungsbehörde (§ 4), elektronische Urkunden (§ 5), Verweigerung (§ 3 Abs 4)

Keine Rechtsauskunft. Siehe README.

## Zitierte Bestimmungen

Quelle: RIS, Bundesrecht, Konsularbeglaubigungsgesetz, Gesetzesnummer 20008049, Fassung in Kraft am 29. Dezember 2026.
CC BY 4.0. Dokumentnummern: § 3 `NOR40143251`, § 4 `NOR40143252`, § 5 `NOR40143253`, § 10 `NOR40143258`.

§ 3 Abs 4: „Bestehen begründete Zweifel an der Echtheit eines Beglaubigungsvermerks, an der Echtheit einer Urkunde, an der
inhaltlichen Richtigkeit einer ausländischen öffentlichen oder einer privaten Urkunde, an der Richtigkeit einer Übersetzung oder
an der Echtheit einer Unterschrift, oder besteht der Verdacht der Verletzung oder Umgehung von Rechtsvorschriften oder einer
sonstigen missbräuchlichen Verwendung, so hat die Konsularbehörde die Beglaubigung zu verweigern.“

§ 4 Abs 1: „Die Vertretungsbehörden können bestätigen, dass“ Z 1 „die Abschrift (Kopie) einer in Österreich errichteten Urkunde
mit dem ihnen vorgelegten Original übereinstimmt (Vidimierung), sofern eine solche Bestätigung zur Verwendung im Amtsbereich der
Vertretungsbehörde dient“; Z 2 „es sich bei einem auf einer Urkunde angegebenen Übersetzer um einen im Amtsbereich der
Vertretungsbehörde staatlich anerkannten Übersetzer handelt“.

§ 4 Abs 2: „Vertretungsbehörden können nach Maßgabe der vorhandenen technischen Voraussetzungen die Übereinstimmung einer von der
Vertretungsbehörde angefertigten elektronischen Kopie einer Urkunde mit dieser Urkunde durch eine Amtssignatur … bestätigen, sofern
die Bestätigung zur Verwendung in Österreich dient.“

§ 4 Abs 3 Satz 1: „Auf die Erteilung von Vermerken gemäß Abs. 1 und Abs. 2 sind § 3 Abs. 2 und Abs. 4 sinngemäß anzuwenden.“
§ 4 Abs 3 Satz 2: „In einem Vermerk gemäß Abs. 1 Z 1 und Abs. 2 ist darauf hinzuweisen, dass die Bestätigung keine Beglaubigung
darstellt.“

§ 5: „Die Anbringung von Beglaubigungs- und sonstigen Vermerken auf elektronisch errichteten Urkunden ist nur an den dafür
ausgestatteten Konsularbehörden und nur in jenen Fällen möglich, die durch Verordnung … festgelegt wurden.“

§ 10: „Dieses Bundesgesetz tritt mit 1. Jänner 2013 in Kraft.“ Zugleich tritt die Verordnung von 1984 (BGBl. Nr. 140/1984)
außer Kraft.

## Geltungsbeginn

Seit 1. Jänner 2013 (§ 10). Für Vermerke, die früher ausgestellt wurden, gilt die Verordnung von 1984, die nicht modelliert ist.
Das Modell gibt dort kein Ergebnis (`none`).

## Rechtsprechung

Abfragen vom 29. Dezember 2026: ‚Konsularbeglaubigung‘ und ‚Konsularbeglaubigungsgesetz‘ (Justiz, Vwgh, Vfgh, Lvwg) ohne
Treffer. ‚Vidimierung‘ (Justiz 5, Vwgh 1) betrifft nur die inländische Vidimierung. Die Überbeglaubigung ist nicht abgefragt.

## Befunde

* Eine Vidimierung ist nur für den Amtsbereich der Vertretungsbehörde erlaubt (§ 4 Abs 1 Z 1). Für eine Verwendung außerhalb
  des Amtsbereichs gibt das Modell `nein` (`vidimierung_ausserhalb_amtsbereich`). Die Vidimierung ist außerdem nur für eine in
  Österreich errichtete Urkunde vorgesehen; für eine ausländische Urkunde gibt es nach § 4 Abs 1 Z 1 keine Vidimierung.
* Der Hinweis „keine Beglaubigung“ ist nach § 4 Abs 3 Satz 2 Pflicht für Vidimierung und elektronische Kopie, nicht für die
  Übersetzerbestätigung. Das Gesetz nennt dafür keine Rechtsfolge. Das Modell führt einen fehlenden Hinweis als Mangel des
  Inhalts (`hinweisMangel`), nicht als Ausschluss des Vermerks; das Ergebnis `vermerkErgebnis` ändert er nicht.
* § 3 Abs 4 macht die Verweigerung zur Pflicht, sobald einer der Gegenstände begründet zweifelhaft ist **oder** der Verdacht der
  Verletzung oder Umgehung von Rechtsvorschriften oder missbräuchlicher Verwendung besteht. Die Eingaben `zweifel` und `verdacht`
  sind Wertungen, weil „begründet“ und „Verdacht“ Wertungen sind. Beide zusammen ergeben den Verweigerungsgrund (Kleene-Oder):
  ein `ja` ergibt `nein`, ein `offen` ohne `ja` ergibt `offen`. Die Eingabe `zweifel` meint nur die Gegenstände, die für den
  Vermerk gelten: bei einer Vidimierung einer österreichischen öffentlichen Urkunde fehlt die „inhaltliche Richtigkeit“.
* Ob ein Vermerk erteilt wird, entscheidet die Behörde. Das Modell sagt nur, ob die Voraussetzungen vorliegen, also ob der
  Vermerk „nicht ausgeschlossen“ ist. Deshalb heißt die Funktion `…NichtAusgeschlossen`.
* **Annahme:** Vertretungsbehörde im Sinne des § 2 Z 2 (örtlich zuständige Berufsvertretungsbehörde oder betrauter Honorarkonsul) und
  die örtliche Zuständigkeit sind gegeben.
* **§ 5 (Lesart):** Auf einer elektronisch errichteten Urkunde ist ein Vermerk ohne ausgestattete Behörde oder ohne Fall der Verordnung
  ausgeschlossen. Ob die Amtssignatur nach § 4 Abs 2 selbst unter § 5 fällt, sagt der Text nicht: ohne beides `offen`.

## Nicht modelliert

* § 1 und § 2 (Anwendungsbereich, Begriffe; § 2 Z 2 nur als Annahme).
* § 3 Abs 1 (die Fälle der Überbeglaubigung und der Beglaubigung nach dem Übereinkommen von 1968 und dem Apostillegesetz,
  Z 1 lit a bis d und Z 2 lit a bis c): Zuständigkeiten, die an Verordnungen des Bundesministers hängen.
* § 3 Abs 2 und Abs 3 (Umfang der Beglaubigung, Überprüfung auf Kosten der vorlegenden Person): Befugnisse, keine Ergebnisse.
* § 4 Abs 2 Satz 1 (Amtssignatur nach § 19 E-GovG): Technik. § 4 Abs 3 Satz 1 verweist auf § 3 Abs 2 und 4; der Verweis ist
  in `zweifel` übernommen, § 3 Abs 2 (Umfang) nicht.
* § 6 (Verfahren nach Verordnung des Bundesministers, Aussetzung für bestimmte Staaten), § 7 bis § 9.
* KBeglVO § 6 (Vidimierung nur bei eindeutig lesbarer Abschrift und Original) ist nicht modelliert: Es ist eine weitere
  Voraussetzung neben § 4 Abs 1 Z 1 und gehört in ein eigenes Paket.
* Die Verordnung nach § 5 (welche elektronischen Urkunden zugelassen sind) ist nicht gelesen; `elektronischNichtAusgeschlossen`
  nimmt sie als Eingabe.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 3 Abs 4, 4, 5 KBeglG | `vidimierung_ausserhalb_amtsbereich`, `verweigerung_bei_verdacht`, `hinweis_mangel_nur_bei_pflicht`

namespace AustrianLawLean.KBeglG.Vermerke

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (oder)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fassungsstichtag (abStichtag)

/-! ## Vermerke nach § 4 -/

inductive Vermerkart where
  /-- § 4 Abs 1 Z 1: Vidimierung, die Abschrift stimmt mit dem vorgelegten Original überein. -/
  | vidimierung
  /-- § 4 Abs 1 Z 2: Bestätigung, dass ein auf einer Urkunde angegebener Übersetzer staatlich anerkannt ist. -/
  | uebersetzerAnerkennung
  /-- § 4 Abs 2: Übereinstimmung einer elektronischen Kopie, bestätigt durch Amtssignatur. -/
  | elektronischeKopie
  deriving DecidableEq, Repr

/-- Tatsachen für einen Vermerk. Alle Felder sind Pflichtangaben ohne Voreinstellung. Ein Feld, das für die Art nicht
gilt, bleibt ohne Wirkung (etwa `uebersetzerAnerkannt` bei einer Vidimierung). -/
structure Vermerkfall where
  art : Vermerkart
  /-- § 4 Abs 1 Z 1: die Abschrift ist von einer in Österreich errichteten Urkunde. -/
  inOesterreichErrichtet : Bool
  /-- § 4 Abs 1 Z 1: das Original wurde der Vertretungsbehörde vorgelegt. -/
  originalVorgelegt : Bool
  /-- § 4 Abs 1 Z 1: die Bestätigung dient der Verwendung im Amtsbereich der Vertretungsbehörde. -/
  amtsbereichsVerwendung : Bool
  /-- § 4 Abs 1 Z 2: der auf der Urkunde angegebene Übersetzer ist im Amtsbereich staatlich anerkannt. -/
  uebersetzerAnerkannt : Bool
  /-- § 4 Abs 2: die elektronische Kopie hat die Vertretungsbehörde selbst angefertigt. -/
  vonVertretungsbehoerdeAngefertigt : Bool
  /-- § 4 Abs 2: die technischen Voraussetzungen sind vorhanden. -/
  technischVorhanden : Bool
  /-- § 4 Abs 2: die Bestätigung dient der Verwendung in Österreich. -/
  verwendungInOesterreich : Bool
  /-- § 4 Abs 3 Satz 2: der Vermerk enthält den Hinweis, dass die Bestätigung keine Beglaubigung darstellt. -/
  hinweisKeineBeglaubigung : Bool
  /-- § 5: die Urkunde, auf der der Vermerk angebracht wird, ist elektronisch errichtet. -/
  aufElektronischerUrkunde : Bool
  /-- § 5: die Konsularbehörde ist dafür ausgestattet. -/
  ausgestattet : Bool
  /-- § 5: ein Fall der Verordnung liegt vor. -/
  verordnungsfall : Bool
  deriving DecidableEq, Repr

/-- § 4 Abs 1 und 2: Die Vertretungsbehörde kann den Vermerk nur erteilen, wenn die Voraussetzungen der Art vorliegen
(„sofern“, „nach Maßgabe“). Das ist eine notwendige Bedingung, keine Befugnis allein; deshalb `…NichtAusgeschlossen`. -/
def vermerkNichtAusgeschlossen (f : Vermerkfall) : Bool :=
  (match f.art with
  | .vidimierung => f.inOesterreichErrichtet && f.originalVorgelegt && f.amtsbereichsVerwendung
  | .uebersetzerAnerkennung => f.uebersetzerAnerkannt
  | .elektronischeKopie => f.vonVertretungsbehoerdeAngefertigt && f.technischVorhanden && f.verwendungInOesterreich) &&
  (!f.aufElektronischerUrkunde || (f.ausgestattet && f.verordnungsfall))

/-- § 4 Abs 3 Satz 2: Der Hinweis „keine Beglaubigung“ ist Pflicht für Vidimierung und elektronische Kopie. Bei der
Übersetzerbestätigung ist er nicht vorgeschrieben. -/
def hinweisErfuellt (f : Vermerkfall) : Bool :=
  match f.art with
  | .uebersetzerAnerkennung => true
  | _ => f.hinweisKeineBeglaubigung

/-- Fehlt der Hinweis nach § 4 Abs 3 Satz 2, ist der Vermerk mangelhaft im Inhalt. Das Gesetz nennt keine Rechtsfolge
(Ordnungsvorschrift), deshalb ist das kein Ausschluss im Ergebnis. -/
def hinweisMangel (f : Vermerkfall) : Bool := !hinweisErfuellt f

/-- Ergebnis für einen Vermerk nach § 4 mit den Verweigerungsgründen `zweifel` und `verdacht` nach § 3 Abs 4 (über § 4 Abs 3
Satz 1 anzuwenden). Fehlt eine Voraussetzung der Art, ist der Vermerk `nein`: Das Gesetz nennt sie als Bedingung („sofern“,
„nach Maßgabe“). Ein bejahter Verweigerungsgrund ergibt `nein`; ist keiner begründet, `ja`; ist einer offen, `offen`. `ja` heißt nur „nicht
ausgeschlossen“ (§ 4: „können“). Bei der elektronischen Kopie ohne Ausstattung oder Verordnungsfall ist ein sonst `ja` `offen`
(Lesart zu § 5). -/
def vermerkErgebnis (f : Vermerkfall) (zweifel verdacht : Wertung) : Wertung :=
  if vermerkNichtAusgeschlossen f then
    match oder zweifel verdacht with
    | .ja => .nein
    | .nein => if f.art = .elektronischeKopie && !(f.ausgestattet && f.verordnungsfall) then .offen else .ja
    | .offen => .offen
  else .nein

/-- Die Vidimierung und die anderen Vermerke gelten nur ab dem 1. Jänner 2013 (§ 10). Vor diesem Tag gibt das Modell kein
Ergebnis (`none`), denn die Verordnung von 1984 ist nicht modelliert. -/
def stichtag2013 : Datum := ⟨2013, 1, 1⟩

def vermerkNachStichtag (ausgestellt : Datum) (f : Vermerkfall) (zweifel verdacht : Wertung) : Option Wertung :=
  abStichtag stichtag2013 ausgestellt (vermerkErgebnis f zweifel verdacht)

/-- § 5: Elektronisch errichtete Urkunden erhalten einen Vermerk nur an einer ausgestatteten Behörde und nur in den
Fällen der Verordnung. Beides ist notwendig; ob ein Fall der Verordnung vorliegt, ist eine Eingabe. -/
def elektronischNichtAusgeschlossen (ausgestattet verordnungsfall : Bool) : Bool :=
  ausgestattet && verordnungsfall

/-! ## Beispiele -/

/-- Beispiel: Vidimierung einer österreichischen Urkunde auf Papier; Amtsbereichsverwendung und Hinweis sind wählbar. -/
def beispielVidimierung (amtsbereich hinweis : Bool) : Vermerkfall :=
  { art := .vidimierung, inOesterreichErrichtet := true, originalVorgelegt := true,
    amtsbereichsVerwendung := amtsbereich, uebersetzerAnerkannt := false,
    vonVertretungsbehoerdeAngefertigt := false, technischVorhanden := false,
    verwendungInOesterreich := false, hinweisKeineBeglaubigung := hinweis,
    aufElektronischerUrkunde := false, ausgestattet := false, verordnungsfall := false }

/-- Beispiel: eine Übersetzerbestätigung mit anerkanntem Übersetzer, ohne Hinweis. -/
def beispielUebersetzer : Vermerkfall :=
  { art := .uebersetzerAnerkennung, inOesterreichErrichtet := false, originalVorgelegt := false,
    amtsbereichsVerwendung := false, uebersetzerAnerkannt := true,
    vonVertretungsbehoerdeAngefertigt := false, technischVorhanden := false,
    verwendungInOesterreich := false, hinweisKeineBeglaubigung := false,
    aufElektronischerUrkunde := false, ausgestattet := false, verordnungsfall := false }

/-- Beispiel: eine elektronische Kopie mit den Tatsachen (Ausstattung t, Verwendung in Österreich v). -/
def elektronischFall (t v : Bool) : Vermerkfall :=
  { art := .elektronischeKopie, inOesterreichErrichtet := false, originalVorgelegt := false,
    amtsbereichsVerwendung := false, uebersetzerAnerkannt := false,
    vonVertretungsbehoerdeAngefertigt := true, technischVorhanden := t,
    verwendungInOesterreich := v, hinweisKeineBeglaubigung := true,
    aufElektronischerUrkunde := false, ausgestattet := true, verordnungsfall := true }

/-! ## Sätze -/

/-- Nicht-Leerheit: Vidimierung für den Amtsbereich mit Hinweis ist möglich; ohne Zweifel gibt es `ja`. -/
example : vermerkErgebnis (beispielVidimierung true true) .nein .nein = .ja := by decide

/-- Nicht-Leerheit: der Hinweis fehlt; das ist ein Mangel des Inhalts, das Ergebnis bleibt `ja`. -/
example : hinweisMangel (beispielVidimierung true false) = true := by decide
example : vermerkErgebnis (beispielVidimierung true false) .nein .nein = .ja := by decide

/-- Eine Vidimierung für eine Verwendung außerhalb des Amtsbereichs ist ausgeschlossen. -/
theorem vidimierung_ausserhalb_amtsbereich (f : Vermerkfall) (ha : f.art = .vidimierung)
    (hn : f.amtsbereichsVerwendung = false) : vermerkNichtAusgeschlossen f = false := by
  unfold vermerkNichtAusgeschlossen
  simp [ha, hn]

/-- Nicht-Leerheit: eine Vidimierung für ein Dokument außerhalb des Amtsbereichs (Beispiel mit `false`). -/
example : vermerkErgebnis (beispielVidimierung false true) .nein .nein = .nein := by decide

/-- Ein Hinweis-Mangel liegt genau dann vor, wenn die Art den Hinweis verlangt (nicht die Übersetzerbestätigung) und er fehlt. -/
theorem hinweis_mangel_nur_bei_pflicht (f : Vermerkfall) :
    hinweisMangel f = true ↔ f.art ≠ .uebersetzerAnerkennung ∧ f.hinweisKeineBeglaubigung = false := by
  unfold hinweisMangel hinweisErfuellt
  cases f.art <;> simp

/-- Bejahter Verdacht verlangt die Verweigerung: der Vermerk ist `nein`. -/
theorem verweigerung_bei_verdacht (f : Vermerkfall) (zweifel : Wertung) :
    vermerkErgebnis f zweifel .ja = .nein := by
  unfold vermerkErgebnis
  cases vermerkNichtAusgeschlossen f <;> cases zweifel <;> simp [oder]

/-- Begründete Zweifel verlangen ebenso die Verweigerung. -/
theorem verweigerung_bei_zweifel (f : Vermerkfall) (verdacht : Wertung) :
    vermerkErgebnis f .ja verdacht = .nein := by
  unfold vermerkErgebnis
  cases vermerkNichtAusgeschlossen f <;> cases verdacht <;> simp [oder]

/-- Offene Gründe bleiben `offen`, ein bejahter schlägt sie. -/
example : vermerkErgebnis (beispielVidimierung true true) .offen .nein = .offen := by decide
example : vermerkErgebnis (beispielVidimierung true true) .offen .ja = .nein := by decide

/-- Vidimierung: ohne Original oder ohne in Österreich errichtete Urkunde ausgeschlossen. -/
example : vermerkErgebnis { beispielVidimierung true true with originalVorgelegt := false } .nein .nein = .nein := by decide
example : vermerkErgebnis { beispielVidimierung true true with inOesterreichErrichtet := false } .nein .nein = .nein := by decide
example : vermerkErgebnis { beispielUebersetzer with uebersetzerAnerkannt := false } .nein .nein = .nein := by decide
example : vermerkErgebnis { elektronischFall true true with vonVertretungsbehoerdeAngefertigt := false } .nein .nein = .nein := by
  decide

/-- § 5: Vermerk auf einer elektronisch errichteten Urkunde ohne Ausstattung ist ausgeschlossen; die elektronische Kopie ohne
Ausstattung bleibt `offen`. -/
example : vermerkErgebnis { beispielVidimierung true true with aufElektronischerUrkunde := true } .nein .nein = .nein := by decide
example : vermerkErgebnis { elektronischFall true true with ausgestattet := false } .nein .nein = .offen := by decide

/-- § 10: am 1. Jänner 2013 gibt es ein Ergebnis. -/
example : vermerkNachStichtag ⟨2013, 1, 1⟩ (beispielVidimierung true true) .nein .nein = some .ja := by decide

/-- Nicht-Leerheit: Übersetzerbestätigung ohne Hinweis ist `ja`, wenn kein Verweigerungsgrund besteht. -/
example : vermerkErgebnis beispielUebersetzer .nein .nein = .ja := by decide

/-- Elektronische Kopie: ohne Ausstattung oder ohne Verwendung in Österreich ist sie ausgeschlossen; mit beidem und ohne
Zweifel ist sie möglich. -/
example : vermerkErgebnis (elektronischFall false true) .nein .nein = .nein := by decide
example : vermerkErgebnis (elektronischFall true false) .nein .nein = .nein := by decide
example : vermerkErgebnis (elektronischFall true true) .nein .nein = .ja := by decide

/-- § 10: Vor dem 1. Jänner 2013 gibt das Modell kein Ergebnis. -/
theorem vor_2013_kein_vermerk (d : Datum) (f : Vermerkfall) (z v : Wertung) (h : Datum.lt d stichtag2013 = true) :
    vermerkNachStichtag d f z v = none := by
  simp [vermerkNachStichtag, abStichtag, h]

example : vermerkNachStichtag ⟨2012, 12, 31⟩ (beispielVidimierung true true) .nein .nein = none := by decide

/-- § 5: Ohne Ausstattung oder ohne Fall der Verordnung ist ein Vermerk auf elektronischen Urkunden ausgeschlossen. -/
theorem elektronisch_nur_mit_beiden (a v : Bool) :
    elektronischNichtAusgeschlossen a v = true ↔ a = true ∧ v = true := by
  unfold elektronischNichtAusgeschlossen
  simp

end AustrianLawLean.KBeglG.Vermerke

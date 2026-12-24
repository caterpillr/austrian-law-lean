import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.BesichtigungAnzeigeFrachtzahlung
import AustrianLawLean.UGB.FrachtvertragZufall

/-!
# Seehandel: Distanzfracht, Sorge für die Ladung nach der Auflösung und zusammengesetzte Reise (§§ 630 bis 632, 634 Abs 5 bis 7, 640 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 630 (`NOR12022164`), § 631 (`NOR12022165`), § 632 (`NOR12022166`), § 634 (`NOR12022168`), § 640 (`NOR12022175`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘, im Anschluss an das Ende des Frachtvertrags durch Zufall. Alle genannten Paragraphen stehen laut RIS seit 1. 3. 1939 in Kraft; eine frühere Fassung ist nicht gespeichert. **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung:** Es gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w. Wo der Text schweigt, ist das Ergebnis `offen` oder es gibt keinen Betrag.

Zitate:
* **§ 630 UGB:**
  * § 630 Abs 1 Satz 1: „Geht das Schiff nach dem Antritte der Reise durch einen Zufall verloren (§ 628, Abs. 1, Nr. 1), so endet der Frachtvertrag.“
  * § 630 Abs 1 Satz 2: „Jedoch hat der Befrachter, soweit Güter geborgen oder gerettet werden, die Fracht im Verhältnisse der zurückgelegten zur ganzen Reise zu zahlen (Distanzfracht).“
  * § 630 Abs 2: „Die Distanzfracht ist nur soweit zu zahlen, als der gerettete Wert der Güter reicht.“
* **§ 631 UGB:**
  * § 631: „Bei der Berechnung der Distanzfracht kommt in Anschlag nicht allein das Verhältnis der bereits zurückgelegten zu der noch zurückzulegenden Entfernung, sondern auch das Verhältnis des Aufwandes an Kosten und Zeit, der Gefahren und Mühen, welche durchschnittlich mit dem vollendeten Teile der Reise verbunden sind, zu denen des nicht vollendeten Teiles.“
* **§ 632 UGB:**
  * § 632 Abs 1 Satz 1: „Die Auflösung des Frachtvertrags ändert nichts in den Verpflichtungen des Schiffers, bei Abwesenheit der Beteiligten auch nach dem Verluste des Schiffes für das Beste der Ladung zu sorgen (§§ 535 bis 537).“
  * § 632 Abs 1 Satz 2: „Der Schiffer ist demzufolge berechtigt und verpflichtet, und zwar im Falle der Dringlichkeit auch ohne vorherige Anfrage, je nachdem es den Umständen entspricht, entweder die Ladung für Rechnung der Beteiligten mittelst eines anderen Schiffes nach dem Bestimmungshafen befördern zu lassen oder die Auflagerung oder den Verkauf der Ladung zu bewirken und im Falle der Weiterbeförderung oder Auflagerung, behufs der Beschaffung der hiezu sowie zur Erhaltung der Ladung nötigen Mittel, einen Teil davon zu verkaufen oder im Falle der Weiterbeförderung die Ladung ganz oder zu einem Teile zu verbodmen.“
  * § 632 Abs 2: „Der Schiffer ist jedoch nicht verpflichtet, die Ladung auszuantworten oder zur Weiterbeförderung einem anderen Schiffer zu übergeben, bevor die Distanzfracht nebst den sonstigen Forderungen des Verfrachters (§ 614) und die auf der Ladung haftenden Beiträge zur großen Haverei, Bergungs- und Hilfskosten und Bodmereigelder bezahlt oder sichergestellt sind.“
  * § 632 Abs 3: „Auch für die Erfüllung der nach Abs. 1 dem Schiffer obliegenden Pflichten haftet der Reeder mit dem Schiffe, soweit etwas davon gerettet ist, und mit der Fracht.“
* **§ 634 UGB:**
  * § 634 Abs 1: „Ereignet sich nach dem Antritte der Reise einer der im § 629 erwähnten Zufälle, so ist jeder Teil befugt, von dem Vertrage zurückzutreten, ohne zur Entschädigung verpflichtet zu sein.“
  * § 634 Abs 2: „Tritt jedoch einer der im § 629, Abs. 1, Nr. 1, bezeichneten Zufälle ein, so muß, bevor der Rücktritt stattfindet, auf die Beseitigung des Hindernisses drei oder fünf Monate gewartet werden, je nachdem sich das Schiff in einem europäischen oder in einem außereuropäischen Hafen befindet.“
  * § 634 Abs 3: „Die Frist wird, wenn der Schiffer das Hindernis während des Aufenthalts in einem Hafen erfährt, von dem Tage der erhaltenen Kunde, andernfalls von dem Tage an berechnet, an welchem der Schiffer, nachdem er davon in Kenntnis gesetzt worden ist, mit dem Schiffe zuerst einen Hafen erreicht.“
  * § 634 Abs 4: „Die Ausladung des Schiffes erfolgt mangels einer anderweitigen Vereinbarung in dem Hafen, in welchem es sich zur Zeit der Erklärung des Rücktritts befindet.“
  * § 634 Abs 5: „Für den zurückgelegten Teil der Reise ist der Befrachter Distanzfracht (§§ 630, 631) zu zahlen verpflichtet.“
  * § 634 Abs 6: „Ist das Schiff infolge des Hindernisses in den Abgangshafen oder in einen anderen Hafen zurückgekehrt, so wird bei der Berechnung der Distanzfracht der dem Bestimmungshafen nächste Punkt, welchen das Schiff erreicht hat, behufs der Feststellung der zurückgelegten Entfernung zum Anhalte genommen.“
  * § 634 Abs 7: „Der Schiffer ist auch in den vorstehenden Fällen verpflichtet, vor und nach der Auflösung des Frachtvertrags für das Beste der Ladung nach Maßgabe der §§ 535 bis 537, 632 zu sorgen.“
* **§ 640 UGB:**
  * § 640 Abs 1 Satz 1: „Die §§ 628 bis 639 kommen auch zur Anwendung, wenn das Schiff zur Einnahme der Ladung eine Zureise in Ballast nach dem Abladungshafen zu machen hat.“
  * § 640 Abs 1 Satz 2: „Die Reise gilt aber in einem solchen Falle erst dann als angetreten, wenn sie aus dem Abladungshafen angetreten ist.“
  * § 640 Abs 1 Satz 3: „Wird der Vertrag, nachdem das Schiff den Abladungshafen erreicht hat, wenn auch vor dem Antritte der Reise aus dem letzteren, aufgelöst, so erhält der Verfrachter für die Zureise eine nach den Grundsätzen der Distanzfracht (§ 631) zu bemessende Entschädigung.“
  * § 640 Abs 2: „In anderen Fällen einer zusammengesetzten Reise kommen die §§ 628 bis 639 insoweit zur Anwendung, als die Natur und der Inhalt des Vertrags nicht entgegenstehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, mit Text: ‚UGB §N‘ und ‚HGB §N‘ für N = 630, 631, 632, 634 und 640 (je 0 Treffer); die Suche nach ‚Distanzfracht‘ in Rechtssätzen und Entscheidungstexten ergab 0 Treffer. VwGH und VfGH sind nur mit den Suchworten ‚Konnossement‘, ‚Verfrachter‘ und ‚Seefracht‘ abgefragt; nichts Einschlägiges. Zu diesen Paragraphen keine Rechtssätze gefunden.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 630 Abs 1 Satz 2 bemisst die Distanzfracht ‚im Verhältnisse der zurückgelegten zur ganzen Reise‘, § 631 lässt ‚nicht allein‘ die Entfernung, sondern auch Kosten, Zeit, Gefahren und Mühen zählen, ohne eine Formel. Der Anteil ist eine Eingabe; die Anteile ergeben bei ungerader Teilung zwei Beträge.
* § 630 Abs 2 begrenzt die Distanzfracht auf den geretteten Wert. Ob die Grenze auch für die Distanzfracht nach § 634 Abs 5 und die Entschädigung nach § 640 Abs 1 Satz 3 gilt, wenn keine Güter verlorengegangen sind, sagt der Text nicht; das Modell lässt die Grenze vom Aufrufer wählen.
* § 632 Abs 1 Satz 2 erlaubt die Verbodmung nur ‚im Falle der Weiterbeförderung‘; bei der Auflagerung nennt er nur den Teilverkauf.

## Befunde

* **Distanzfracht (`distanzfracht_630_beispiele`, `distanzfracht_hoechstens`):** Anteil an der Fracht der geretteten Güter, nie mehr als deren Wert.
* **Entfernung nach Rückkehr (`entfernung_634_beispiele`):** Maßgeblich ist der dem Bestimmungshafen nächste erreichte Punkt.
* **Sorge des Schiffers (`weg_632_gdw`, `sorge_632_gdw`):** Er ist berechtigt und verpflichtet, den Weg zu wählen, der den Umständen entspricht (Weiterbeförderung, Auflagerung oder Verkauf), bei Dringlichkeit auch ohne vorher zu fragen. Mittel zur Weiterbeförderung oder Auflagerung durch Teilverkauf, bei Weiterbeförderung auch durch Verbodmung; er muss nicht ausliefern, bevor Distanzfracht und Forderungen samt Haverei, Bergung und Bodmerei bezahlt oder sichergestellt sind.
* **Zureise (`zureise_640_beispiele`):** Bei Zureise in Ballast ist die Reise erst mit dem Antritt aus dem Abladungshafen angetreten; bei Auflösung nach Erreichen des Abladungshafens steht eine Entschädigung für die Zureise zu.

**Annahmen:**
* Beträge in ganzen Cent. ‚Bezahlt oder sichergestellt‘ ist je Posten eine Wertung des Aufrufers.

## Nicht modelliert

* @nicht-modelliert p631/t1: Berechnungsmaßstab ohne Formel; der Anteil ist eine Eingabe von `distanzfrachtCent`.
* @nicht-modelliert p632/abs1/satz1: Die Auflösung ändert nichts an den Pflichten des Schiffers; die Pflichten selbst sind in `SchifferLadungVerbodmung` (§§ 535 bis 537) und in diesem Modul (§ 632) modelliert.
* @nicht-modelliert p634/abs7: Die Pflicht, für das Beste der Ladung zu sorgen, ist in `SchifferLadungVerbodmung` (§§ 535 bis 537) und in diesem Modul (§ 632) modelliert; Abs 7 erstreckt sie auf die Zeit vor und nach der Auflösung.
* Haftung des Reeders im Einzelnen und Höhe der Beiträge zur großen Haverei, Bergungs- und Hilfskosten und Bodmereigelder.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 630 bis 632, 634 Abs 5 bis 7, 640 UGB (Seehandel: Distanzfracht mit Wertgrenze, zurückgelegte Entfernung, Mittel des Schiffers, Zurückhalten der Ladung, Haftung mit Schiff und Fracht, Zureise in Ballast) | `distanzfracht_630_beispiele`, `distanzfracht_hoechstens`, `entfernung_634_beispiele`, `weg_632_gdw`, `sorge_632_gdw`, `zureise_640_beispiele`

namespace AustrianLawLean.UGB.DistanzfrachtZusammengesetzteReise

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Schiffer (nurJa)

/-! ## §§ 630 und 631: Distanzfracht -/

/-- Ob und wie die Distanzfracht durch den geretteten Wert begrenzt ist (§ 630 Abs 2). -/
inductive Wertgrenze where
  | ohne
  | geretteterWert (cent : Nat)
  | unbekannt
  deriving DecidableEq, Repr

/-- § 630 Abs 1 Satz 2 und Abs 2: Die Distanzfracht in Cent (abgerundet und aufgerundet) aus der Fracht für die geborgenen oder geretteten Güter und dem Anteil der zurückgelegten an der ganzen Reise (nach § 631 nicht allein nach der Entfernung; daher eine Eingabe), höchstens bis zum geretteten Wert. Kein Wert ohne Anteil, bei einem Anteil über eins oder unbekanntem geretteten Wert.
    @key p630/abs1/satz2, p630/abs2, p634/abs5 -/
def distanzfrachtCent (frachtDerGeretteteGueterCent : Nat) (anteil : Option (Nat × Nat)) (grenze : Wertgrenze) : Option (Nat × Nat) :=
  match anteil with
  | none => none
  | some (z, n) =>
    if n = 0 ∨ n < z then none
    else
      let unten := frachtDerGeretteteGueterCent * z / n
      let oben := (frachtDerGeretteteGueterCent * z + (n - 1)) / n
      match grenze with
      | .ohne => some (unten, oben)
      | .geretteterWert w => some (min unten w, min oben w)
      | .unbekannt => none

/-- § 634 Abs 6: Ist das Schiff in den Abgangshafen oder einen anderen Hafen zurückgekehrt, ist die zurückgelegte Entfernung bis zu dem dem Bestimmungshafen nächsten erreichten Punkt zu nehmen: die ganze Entfernung weniger die kleinste erreichte Restentfernung. Kein Wert ohne erreichte Punkte oder bei Restentfernungen über der ganzen. Voraussetzung, die der Aufrufer prüft: Das Schiff ist infolge des Hindernisses in den Abgangshafen oder einen anderen Hafen zurückgekehrt.
    @key p634/abs6 -/
def zurueckgelegteEntfernung634 (ganzeEntfernung : Nat) (restentfernungenDerErreichtenPunkte : List Nat) : Option Nat :=
  match restentfernungenDerErreichtenPunkte.min? with
  | none => none
  | some r => if ganzeEntfernung < r then none else some (ganzeEntfernung - r)

/-! ## § 632: Sorge für die Ladung nach der Auflösung -/

/-- Wie der Schiffer nach der Auflösung mit der Ladung verfahren kann (§ 632 Abs 1 Satz 2). -/
inductive Weg632 where
  | weiterbefoerderung
  | auflagerung
  | verkauf
  deriving DecidableEq, Repr

/-- Womit er die Mittel beschaffen kann. -/
inductive Mittel632 where
  | teilverkauf
  | verbodmung
  deriving DecidableEq, Repr

/-- § 632 Abs 1 Satz 2: Ob der Schiffer zur Beschaffung der Mittel für den Weg und zur Erhaltung der Ladung das Mittel einsetzen darf: Teilverkauf bei Weiterbeförderung oder Auflagerung, Verbodmung nur bei Weiterbeförderung; sonst sagt der Satz nichts (`offen`).
    @key p632/abs1/satz2 -/
def mittelbeschaffung632 (w : Weg632) (m : Mittel632) : Wertung :=
  match w, m with
  | .weiterbefoerderung, _ => .ja
  | .auflagerung, .teilverkauf => .ja
  | _, _ => .offen

/-- § 632 Abs 1 Satz 2: Ob der Schiffer berechtigt und verpflichtet ist, den gewählten Weg (Weiterbeförderung, Auflagerung oder Verkauf) jetzt zu bewirken: ja, wenn er den Umständen entspricht und die Sache dringlich ist oder die Beteiligten vorher gefragt wurden. Sonst sagt der Satz nichts (`offen`).
    @key p632/abs1/satz2 -/
def wegGeboten632 (entsprichtDenUmstaenden dringlich vorherAngefragt : Wertung) : Wertung :=
  nurJa (Wertung.und entsprichtDenUmstaenden (Wertung.oder dringlich vorherAngefragt))

/-- § 632 Abs 2: Der Schiffer ist nicht verpflichtet, die Ladung auszuantworten oder zur Weiterbeförderung einem anderen Schiffer zu übergeben, bevor die Distanzfracht und die sonstigen Forderungen (§ 614) und die auf der Ladung haftenden Beiträge zur großen Haverei, Bergungs- und Hilfskosten und Bodmereigelder bezahlt oder sichergestellt sind: nicht verpflichtet (`ja`), wenn einer feststehend weder bezahlt noch sichergestellt ist; sonst `offen`. Die drei letzten Posten sind wie bei § 615 entschieden.
    @key p632/abs2 -/
def nichtZurAusantwortungVerpflichtet632 (distanzfrachtUndForderungen haverei bergungHilfe bodmerei : Wertung) : Wertung :=
  nurJa (Wertung.oder (Wertung.nicht distanzfrachtUndForderungen)
    (AustrianLawLean.UGB.BesichtigungAnzeigeFrachtzahlung.auslieferungNichtGeschuldetVorSicherung haverei bergungHilfe bodmerei))

/-- Womit der Reeder für die Pflichten des § 632 Abs 1 haftet. -/
inductive Haftungsobjekt632 where
  | fracht
  | schiff
  | sonstigesVermoegen
  deriving DecidableEq, Repr

/-- § 632 Abs 3: Der Reeder haftet mit der Fracht (`ja`) und mit dem Schiff, soweit etwas davon gerettet ist (`nein`, wenn nichts gerettet ist); zum sonstigen Vermögen sagt der Absatz nichts (`offen`).
    @key p632/abs3 -/
def reederHaftetMit632 (o : Haftungsobjekt632) (etwasVomSchiffGerettet : Wertung) : Wertung :=
  match o with
  | .fracht => .ja
  | .schiff => etwasVomSchiffGerettet
  | .sonstigesVermoegen => .offen

/-! ## § 640: Zureise und zusammengesetzte Reise -/

/-- Welche zusammengesetzte Reise vorliegt. -/
inductive Zusammensetzung where
  | zureiseInBallast
  | andere
  deriving DecidableEq, Repr

/-- § 640 Abs 1 Satz 1 und Abs 2: Ob die §§ 628 bis 639 gelten: bei Zureise in Ballast ja; in anderen Fällen einer zusammengesetzten Reise, soweit Natur und Inhalt des Vertrags nicht entgegenstehen.
    @key p640/abs1/satz1, p640/abs2 -/
def vorschriftenGelten640 (z : Zusammensetzung) (naturOderInhaltStehenEntgegen : Wertung) : Wertung :=
  match z with
  | .zureiseInBallast => .ja
  | .andere => Wertung.nicht naturOderInhaltStehenEntgegen

/-- § 640 Abs 1 Satz 2: Bei Zureise in Ballast ist die Reise erst angetreten, wenn sie aus dem Abladungshafen angetreten ist; sonst gilt der tatsächliche Antritt.
    @key p640/abs1/satz2 -/
def reiseAngetreten640 (z : Zusammensetzung) (tatsaechlichAngetreten ausAbladungshafenAngetreten : Wertung) : Wertung :=
  match z with
  | .zureiseInBallast => ausAbladungshafenAngetreten
  | .andere => tatsaechlichAngetreten

/-- § 640 Abs 1 Satz 3: Wird der Vertrag, nachdem das Schiff den Abladungshafen erreicht hat (auch vor dem Antritt der Reise aus ihm), aufgelöst, erhält der Verfrachter für die Zureise eine Entschädigung nach den Grundsätzen der Distanzfracht (§ 631): `ja`; sonst `offen`.
    @key p640/abs1/satz3 -/
def zureiseEntschaedigung640 (aufgeloest abladungshafenErreicht : Wertung) : Wertung :=
  nurJa (Wertung.und aufgeloest abladungshafenErreicht)

/-! ## Sätze -/

theorem distanzfracht_630_beispiele :
    distanzfrachtCent 1000 (some (1, 3)) .ohne = some (333, 334) ∧ distanzfrachtCent 1000 (some (1, 2)) .ohne = some (500, 500) ∧
    distanzfrachtCent 1000 (some (1, 3)) (.geretteterWert 300) = some (300, 300) ∧ distanzfrachtCent 1000 (some (1, 3)) (.geretteterWert 0) = some (0, 0) ∧
    distanzfrachtCent 1000 (some (3, 3)) (.geretteterWert 5000) = some (1000, 1000) ∧ distanzfrachtCent 1000 (some (4, 3)) .ohne = none ∧
    distanzfrachtCent 1000 (some (0, 0)) .ohne = none ∧ distanzfrachtCent 1000 none .ohne = none ∧
    distanzfrachtCent 1000 (some (1, 3)) .unbekannt = none := by decide

/-- **Befund (§ 630 Abs 2):** Die Distanzfracht übersteigt den geretteten Wert nie. -/
theorem distanzfracht_hoechstens (f w : Nat) (a : Option (Nat × Nat)) (r : Nat × Nat)
    (h : distanzfrachtCent f a (.geretteterWert w) = some r) : r.1 ≤ w ∧ r.2 ≤ w := by
  unfold distanzfrachtCent at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · simp only [Option.some.injEq] at h
      subst h
      exact ⟨Nat.min_le_right _ _, Nat.min_le_right _ _⟩

theorem entfernung_634_beispiele :
    zurueckgelegteEntfernung634 1000 [800, 300, 600] = some 700 ∧ zurueckgelegteEntfernung634 1000 [1000] = some 0 ∧
    zurueckgelegteEntfernung634 1000 [1001] = none ∧ zurueckgelegteEntfernung634 1000 [] = none := by decide

/-- **Befund (§ 632 Abs 1 Satz 2):** Geboten ist der Weg, der den Umständen entspricht, bei Dringlichkeit auch ohne Anfrage. -/
theorem weg_632_gdw (e d a : Wertung) :
    (wegGeboten632 e d a = .ja ↔ e = .ja ∧ (d = .ja ∨ a = .ja)) ∧ wegGeboten632 e d a ≠ .nein := by
  cases e <;> cases d <;> cases a <;> decide

/-- **Befund (§ 632):** Verbodmung nur bei Weiterbeförderung; das Zurückhalten besteht, wenn ein Posten weder bezahlt noch sichergestellt ist; die Haftung mit dem Schiff folgt dem Geretteten. -/
theorem sorge_632_gdw (a b c d g : Wertung) :
    mittelbeschaffung632 .weiterbefoerderung .verbodmung = .ja ∧ mittelbeschaffung632 .auflagerung .teilverkauf = .ja ∧
    mittelbeschaffung632 .auflagerung .verbodmung = .offen ∧ mittelbeschaffung632 .verkauf .teilverkauf = .offen ∧
    (nichtZurAusantwortungVerpflichtet632 a b c d = .ja ↔ a = .nein ∨ b = .nein ∨ c = .nein ∨ d = .nein) ∧
    nichtZurAusantwortungVerpflichtet632 a b c d ≠ .nein ∧
    reederHaftetMit632 .fracht g = .ja ∧ reederHaftetMit632 .schiff g = g ∧ reederHaftetMit632 .sonstigesVermoegen g = .offen := by
  refine ⟨rfl, rfl, rfl, rfl, ?_, ?_, rfl, rfl, rfl⟩ <;>
    cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- **Befund (§ 640):** Bei Zureise in Ballast ist vor dem Antritt aus dem Abladungshafen auch der Verlust des Schiffes ein Fall vor dem Antritt (außer Kraft); die Entschädigung für die Zureise bemisst sich nach den Grundsätzen der Distanzfracht. -/
theorem zureise_640_beispiele :
    vorschriftenGelten640 .zureiseInBallast .ja = .ja ∧ vorschriftenGelten640 .andere .ja = .nein ∧
    vorschriftenGelten640 .andere .nein = .ja ∧ vorschriftenGelten640 .andere .offen = .offen ∧
    reiseAngetreten640 .zureiseInBallast .ja .nein = .nein ∧ reiseAngetreten640 .andere .ja .nein = .ja ∧
    AustrianLawLean.UGB.FrachtvertragZufall.schicksal .schiffVerloren
      (decide (reiseAngetreten640 .zureiseInBallast .ja .nein = .ja)) false .schiffImGanzen .ja = .ausserKraft ∧
    zureiseEntschaedigung640 .ja .ja = .ja ∧ zureiseEntschaedigung640 .ja .nein = .offen ∧ zureiseEntschaedigung640 .nein .ja = .offen ∧
    distanzfrachtCent 2000 (some (1, 4)) .ohne = some (500, 500) := by decide

end AustrianLawLean.UGB.DistanzfrachtZusammengesetzteReise

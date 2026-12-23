import AustrianLawLean.StVG.PflichtenGefangener

/-!
# Seelsorge (§ 85 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 85 (`NOR12037115`).

Zitate:
* **§ 85 StVG:**
  * § 85 Abs 1 Satz 1: „Jeder Strafgefangene hat das Recht, in der Anstalt am gemeinschaftlichen Gottesdienst und an anderen gemeinsamen religiösen Veranstaltungen teilzunehmen und Heilsmittel sowie den Zuspruch eines an der Anstalt bestellten oder zugelassenen Seelsorgers zu empfangen.“
  * § 85 Abs 1 Satz 2: „Der Anstaltsleiter kann aus Gründen der Sicherheit und Ordnung nach Anhörung des Seelsorgers Strafgefangene von der Teilnahme am Gottesdienst und an anderen Veranstaltungen ausschließen.“
  * § 85 Abs 2 Satz 1: „Einem Strafgefangenen ist auf sein ernstliches Verlangen auch zu gestatten, in der Anstalt den Zuspruch eines nicht für die Anstalt bestellten oder zugelassenen Seelsorgers seines eigenen Bekenntnisses zu empfangen.“
  * § 85 Abs 2 Satz 2: „Die Entscheidung hierüber steht dem Anstaltsleiter zu.“
  * § 85 Abs 3 Satz 1: „Ist in der Anstalt für ein Bekenntnis ein Seelsorger weder bestellt noch zugelassen, so ist dem Strafgefangenen auf sein Verlangen nach Möglichkeit ein Seelsorger namhaft zu machen, an den er sich wenden kann.“
  * § 85 Abs 3 Satz 2: „Diesem ist der Besuch des Strafgefangenen zu dessen seelsorgerischer Betreuung zu gestatten.“
  * § 85 Abs 4 Satz 1: „Strafgefangenen ist zu gestatten, auch außerhalb der Besuchszeiten (§ 94 Abs. 1) während der Amtsstunden den Besuch eines Seelsorgers zu empfangen.“
  * § 85 Abs 4 Satz 2: „Der Inhalt der zwischen dem Strafgefangenen und dem Seelsorger geführten Gespräche ist nicht zu überwachen.“
  * § 85 Abs 4 Satz 3: „Im übrigen gelten für solche Besuche die §§ 94 und 95 dem Sinne nach.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, VwGH (nur Rechtssätze, 8 Treffer) und VfGH (2 Treffer). Justiz: keine Treffer.
* **§ 85 Abs 1, VwGH 97/20/0811 und 97/20/0600:** Das Recht nach Satz 1 ist ein subjektives Recht; der Ausschluss nach Satz 2 betrifft die Teilnahme am Gottesdienst und an anderen Veranstaltungen, nicht Heilsmittel und Zuspruch des Seelsorgers der Anstalt.
* **§ 85 Abs 1, VwGH 97/20/0809:** Der Ausschluss ist keine Ordnungsstrafe.
* **§ 85 Abs 1, VwGH 2005/06/0030:** kein Recht auf Teilnahme an Veranstaltungen einer anderen Anstalt.
* **§ 85 Abs 1, VfGH B1487/98:** die Bestimmung ist verfassungsrechtlich unbedenklich; ein Ausschluss von einem besonderen Weihnachtsgottesdienst war zulässig.
* **§ 85 Abs 2, VfGH B15/99:** Das eigene Bekenntnis setzt keine förmliche Mitgliedschaft voraus; glaubhafte Bindung und ernstliches Verlangen, von der Gemeinschaft allgemein anerkannt.
* **§ 85 Abs 2, VwGH 99/20/0182:** Die Bestellung eines Seelsorgers ist kein Recht des Gefangenen.

## Spannungen

**Wortlautfragen:**
* § 85 Abs 1 Satz 2: ‚von der Teilnahme am Gottesdienst und an anderen Veranstaltungen‘ nennt Heilsmittel und Zuspruch nicht; das Modell folgt VwGH 97/20/0811.

## Befunde

* **Ausschluss nur vom gemeinsamen Teil (`stvgSeelsorgeGrenzen`):** Heilsmittel und Zuspruch bleiben, auch wenn jemand vom Gottesdienst ausgeschlossen ist.

**Annahmen:** Ob Gründe der Sicherheit und Ordnung vorliegen und das Verlangen ernstlich ist, sind Wertungen; das eigene Bekenntnis ist nach VfGH B15/99 eine Tatsachenfrage.

## Nicht modelliert

* Die §§ 94 und 95 gelten dem Sinne nach für Seelsorgerbesuche; welche ihrer Regeln im Einzelnen passen, ist eine Auslegungsfrage.
* @nicht-modelliert p85/abs4/satz3: Verweis auf §§ 94 und 95 dem Sinne nach

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 85 StVG (Seelsorge, Ausschluss, fremdes Bekenntnis, Besuch), VfGH B15/99, VwGH 97/20/0811 | `stvgSeelsorgeGrenzen`

namespace AustrianLawLean.StVG.Seelsorge

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)

/-- Was § 85 Abs 1 Satz 1 gewährt. -/
inductive Leistung where
  /-- Gemeinschaftlicher Gottesdienst und andere gemeinsame religiöse Veranstaltungen. -/
  | gemeinsameVeranstaltung
  /-- Heilsmittel und Zuspruch eines an der Anstalt bestellten oder zugelassenen Seelsorgers. -/
  | heilsmittelOderZuspruch
  deriving DecidableEq, Repr

/-- § 85 Abs 1: Recht auf die Leistung; ausgeschlossen werden kann nur von der Veranstaltung, aus Gründen der Sicherheit und Ordnung, durch den Anstaltsleiter nach Anhörung des Seelsorgers. Ob er ausschließt, ist seine Entscheidung (Eingabe `ausgeschlossenDurchAnstaltsleiter`).
@key p85/abs1/satz1
@key p85/abs1/satz2 -/
def teilnahmeOderEmpfang (l : Leistung) (ausgeschlossenDurchAnstaltsleiter : Bool) (gruendeSicherheitUndOrdnung : Wertung) (seelsorgerAngehoert : Bool) : Folge :=
  match l with
  | .heilsmittelOderZuspruch => .besteht
  | .gemeinsameVeranstaltung =>
    if ausgeschlossenDurchAnstaltsleiter then Folge.wenn (Wertung.nicht (Wertung.und gruendeSicherheitUndOrdnung (Wertung.ofBool seelsorgerAngehoert)))
    else .besteht

/-- § 85 Abs 2 Satz 1: Auf ernstliches Verlangen ist auch ein nicht für die Anstalt bestellter Seelsorger des eigenen Bekenntnisses zu gestatten; die Entscheidung trifft der Anstaltsleiter (Satz 2).
@key p85/abs2/satz1
@key p85/abs2/satz2 -/
def fremderSeelsorgerZuGestatten (ernstlichesVerlangen eigenesBekenntnis : Wertung) : Folge :=
  Folge.wenn (Wertung.und ernstlichesVerlangen eigenesBekenntnis)

/-- § 85 Abs 3 Satz 1: Ist für das Bekenntnis keiner bestellt oder zugelassen, ist auf Verlangen nach Möglichkeit ein Seelsorger namhaft zu machen.
@key p85/abs3/satz1 -/
def namhaftmachung (seelsorgerBestelltOderZugelassen verlangt : Bool) (moeglich : Wertung) : Folge :=
  Folge.wenn (Wertung.und (Wertung.ofBool (!seelsorgerBestelltOderZugelassen && verlangt)) moeglich)

/-- § 85 Abs 3 Satz 2: Dem namhaft Gemachten ist der Besuch zur seelsorgerischen Betreuung zu gestatten.
@key p85/abs3/satz2 -/
def besuchDesNamhaftGemachten (namhaftGemacht zurSeelsorgerischenBetreuung : Bool) : Folge :=
  Folge.wenn (Wertung.ofBool (namhaftGemacht && zurSeelsorgerischenBetreuung))

/-- § 85 Abs 4 Satz 1: Der Seelsorgerbesuch ist auch außerhalb der Besuchszeiten während der Amtsstunden zu gestatten.
@key p85/abs4/satz1 -/
def besuchAusserhalbDerBesuchszeiten (waehrendDerAmtsstunden : Bool) : Folge := Folge.wenn (Wertung.ofBool waehrendDerAmtsstunden)

/-- § 85 Abs 4 Satz 2: Der Inhalt der Gespräche zwischen Gefangenem und Seelsorger ist nicht zu überwachen.
@key p85/abs4/satz2 -/
def gespraechUeberwachbar (gespraechMitSeelsorger : Bool) : Folge := if gespraechMitSeelsorger then .ausgeschlossen else .nichtGeregelt

/-- § 85 an den Grenzen: Ausschluss nur vom gemeinsamen Teil, nur mit Gründen und Anhörung. -/
theorem stvgSeelsorgeGrenzen :
    teilnahmeOderEmpfang .gemeinsameVeranstaltung false .ja true = .besteht
      ∧ teilnahmeOderEmpfang .gemeinsameVeranstaltung true .ja true = .ausgeschlossen
      ∧ teilnahmeOderEmpfang .gemeinsameVeranstaltung true .nein true = .besteht
      ∧ teilnahmeOderEmpfang .gemeinsameVeranstaltung true .ja false = .besteht
      ∧ teilnahmeOderEmpfang .heilsmittelOderZuspruch true .ja true = .besteht
      ∧ fremderSeelsorgerZuGestatten .ja .ja = .besteht ∧ fremderSeelsorgerZuGestatten .nein .ja = .ausgeschlossen
      ∧ fremderSeelsorgerZuGestatten .ja .nein = .ausgeschlossen
      ∧ namhaftmachung false true .ja = .besteht ∧ namhaftmachung true true .ja = .ausgeschlossen ∧ namhaftmachung false false .ja = .ausgeschlossen
      ∧ namhaftmachung false true .nein = .ausgeschlossen
      ∧ besuchDesNamhaftGemachten true true = .besteht ∧ besuchDesNamhaftGemachten false true = .ausgeschlossen
      ∧ besuchAusserhalbDerBesuchszeiten true = .besteht ∧ besuchAusserhalbDerBesuchszeiten false = .ausgeschlossen
      ∧ gespraechUeberwachbar true = .ausgeschlossen ∧ gespraechUeberwachbar false = .nichtGeregelt := by decide

end AustrianLawLean.StVG.Seelsorge

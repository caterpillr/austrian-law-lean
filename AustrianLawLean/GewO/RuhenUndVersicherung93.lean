import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Ruhen der Gewerbeausübung und vorgeschriebene Versicherung (§§ 92, 93 GewO 1994)

‚Ruhen‘ heißt: Die Berechtigung bleibt, aber das Gewerbe wird vorübergehend nicht ausgeübt. Vier Berufsgruppen (Versicherungsvermittler, Immobilientreuhänder, Baumeister samt Teilgewerben, Gewerbliche
Vermögensberater) müssen das im Vorhinein der Behörde anzeigen, alle anderen haben drei Wochen Zeit und melden es der Wirtschaftskammer. Wo eine Versicherung vorgeschrieben ist, darf ohne sie nicht gearbeitet
werden.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 92 (`NOR40150224`), § 93 (`NOR40224719`). § 92 seit 29. Mai 2013, § 93 seit 22. Juli 2020. Das Modul gibt vor dem
jeweiligen Beginn keine Antwort.

Zitate:
* **§ 92 GewO 1994:**
  * § 92 Abs 1: „Besteht eine nach diesem Bundesgesetz vorgeschriebene Versicherung nicht oder nicht ausreichend aufrecht, so darf während des Nichtbestehens oder des nicht ausreichenden Bestehens der Versicherung das betreffende Gewerbe nicht ausgeübt oder die betreffende gewerbliche Betriebsanlage nicht betrieben werden.“
  * § 92 Abs 2 Satz 1: „Das Versicherungsunternehmen hat der Behörde jeden Umstand, der das Nichtbestehen, das nicht ausreichende Bestehen oder die Beendigung einer nach diesem Bundesgesetz vorgeschriebenen Versicherung zur Folge hat, anzuzeigen.“
  * § 92 Abs 2 Satz 2: „Im Fall von gemäß diesem Bundesgesetz nach Umsatz abgestuft vorgeschriebenen Versicherungssummen hat das Versicherungsunternehmen der Behörde außerdem jeden Umstand, der das Erreichen der Stufengrenze zur Folge hat, anzuzeigen; diese Anzeige gilt als Nachweis für das Erfüllen der Voraussetzungen für die nach der jeweiligen Stufe vorgeschriebene Versicherungssumme.“
* **§ 93 GewO 1994:**
  * § 93 Abs 1: „Der Gewerbetreibende muß das Ruhen und die Wiederaufnahme der Gewerbeausübung binnen drei Wochen der Landeskammer der gewerblichen Wirtschaft anzeigen.“
  * § 93 Abs 2 Satz 1: „Bei Versicherungsvermittlern im Sinne des § 137 Abs. 2 – soweit sie nicht gemäß § 137 Abs. 6 oder § 137a von den Bestimmungen über Versicherungsvermittlung ausgenommen sind – sind das Ruhen und die Wiederaufnahme der Gewerbeausübung der Behörde im Vorhinein anzuzeigen; eine Anzeige im Nachhinein ist unzulässig und unwirksam.“
  * § 93 Abs 2 Satz 2: „Die Behörde hat ab Einlangen der Mitteilung das Ruhen im GISA (Versicherungs- und Kreditvermittlerregister) einzutragen; eine Gewerbeausübung während des im GISA (Versicherungs- und Kreditvermittlerregister) berücksichtigten Ruhens ist unzulässig.“
  * § 93 Abs 2 Satz 3: „Während der Zeit des im GISA (Versicherungs- und Kreditvermittlerregister) berücksichtigten Ruhens entfallen das Erfordernis einer Haftpflichtabsicherung nach § 137c sowie die Verpflichtung zur Erfüllung sonstiger mit der Ausübung des Gewerbes verbundener gewerberechtlicher Verpflichtungen.“
  * § 93 Abs 2 Satz 4: „Ab Einlangen der Meldung der Wiederaufnahme ist die Eintragung des Ruhens im GISA (Versicherungs- und Kreditvermittlerregister) durch die Behörde zu löschen, sofern der Gewerbetreibende gleichzeitig mit der Meldung der Wiederaufnahme den wirksamen Bestand einer Haftpflichtabsicherung im Sinne des § 137c sowie die Erfüllung aller übrigen Eintragungserfordernisse – mit Ausnahme eines neuerlichen Nachweises der notwendigen Befähigung des Gewerbetreibenden bzw. bereits vor dem Ruhen beschäftigter Mitarbeiter – mit Wirkung spätestens ab Ende des Ruhens nachweist.“
  * § 93 Abs 2 Satz 5: „Zuwiderhandlungen gegen die Bestimmung des zweiten Satzes, zweiter Halbsatz, sind gemäß § 366 Abs. 1 Z 1 zu bestrafen.“
  * § 93 Abs 3 Satz 1: „Bei Immobilientreuhändern im Sinne des § 117 sind das Ruhen und die Wiederaufnahme der Gewerbeausübung der Behörde im Vorhinein anzuzeigen; eine Anzeige im Nachhinein ist unzulässig und unwirksam.“
  * § 93 Abs 3 Satz 2: „Die Behörde hat ab Einlangen der Mitteilung das Ruhen im GISA einzutragen; eine Gewerbeausübung während des im GISA berücksichtigten Ruhens ist unzulässig.“
  * § 93 Abs 3 Satz 3: „Während der Zeit des im GISA berücksichtigten Ruhens entfallen das Erfordernis einer Vermögensschadenhaftpflichtversicherung nach § 117 Abs. 7 sowie die Verpflichtung zur Erfüllung sonstiger mit der Ausübung des Gewerbes verbundener gewerberechtlicher Verpflichtungen.“
  * § 93 Abs 3 Satz 4: „Ab Einlangen der Meldung der Wiederaufnahme ist die Eintragung des Ruhens im GISA durch die Behörde zu löschen, sofern der Gewerbetreibende gleichzeitig mit der Meldung der Wiederaufnahme den wirksamen Bestand einer Vermögensschadenhaftpflichtversicherung im Sinne des § 117 Abs. 7 sowie die Erfüllung aller übrigen Eintragungserfordernisse – mit Ausnahme eines neuerlichen Nachweises der notwendigen Befähigung des Gewerbetreibenden – mit Wirkung spätestens ab Ende des Ruhens nachweist.“
  * § 93 Abs 3 Satz 5: „Zuwiderhandlungen gegen die Bestimmung des zweiten Satzes, zweiter Halbsatz, sind gemäß § 366 Abs. 1 Z 1 zu bestrafen.“
  * § 93 Abs 4 Satz 1: „Bei Gewerbetreibenden, die das Baumeistergewerbe (§ 94 Z 5) oder ein dem Baumeistergewerbe entstammendes Teilgewerbe ausüben, sind das Ruhen und die Wiederaufnahme der Gewerbeausübung der Behörde im Vorhinein anzuzeigen; eine Anzeige im Nachhinein ist unzulässig und unwirksam.“
  * § 93 Abs 4 Satz 2: „Die Behörde hat ab Einlangen der Mitteilung das Ruhen im GISA einzutragen; eine Gewerbeausübung während des im GISA berücksichtigten Ruhens ist unzulässig.“
  * § 93 Abs 4 Satz 3: „Während der Zeit des im GISA berücksichtigten Ruhens entfallen das Erfordernis einer Haftpflichtversicherung nach § 99 Abs. 7 sowie die Verpflichtung zur Erfüllung sonstiger mit der Ausübung des Gewerbes verbundener gewerberechtlicher Verpflichtungen.“
  * § 93 Abs 4 Satz 4: „Ab Einlangen der Meldung der Wiederaufnahme ist die Eintragung des Ruhens im GISA durch die Behörde zu löschen, sofern der Gewerbetreibende gleichzeitig mit der Meldung der Wiederaufnahme den wirksamen Bestand einer Haftpflichtversicherung im Sinne des § 99 Abs. 7 sowie die Erfüllung aller übrigen Eintragungserfordernisse – mit Ausnahme eines neuerlichen Nachweises der notwendigen Befähigung des Gewerbetreibenden – mit Wirkung spätestens ab Ende des Ruhens nachweist.“
  * § 93 Abs 4 Satz 5: „Zuwiderhandlungen gegen die Bestimmung des zweiten Satzes, zweiter Halbsatz, sind gemäß § 366 Abs. 1 Z 1 zu bestrafen.“
  * § 93 Abs 5 Satz 1: „Bei Gewerblichen Vermögensberatern im Sinne des § 136a sind das Ruhen und die Wiederaufnahme der Gewerbeausübung der Behörde im Vorhinein anzuzeigen; eine Anzeige im Nachhinein ist unzulässig und unwirksam.“
  * § 93 Abs 5 Satz 2: „Die Behörde hat ab Einlangen der Mitteilung das Ruhen im GISA (Versicherungs- und Kreditvermittlerregister) einzutragen; eine Gewerbeausübung während des im GISA (Versicherungs- und Kreditvermittlerregister) berücksichtigten Ruhens ist unzulässig.“
  * § 93 Abs 5 Satz 3: „Während der Zeit des im GISA (Versicherungs- und Kreditvermittlerregister) berücksichtigten Ruhens entfallen das Erfordernis einer Vermögensschadenhaftpflichtversicherung nach § 136a Abs. 12 sowie die Verpflichtung zur Erfüllung sonstiger mit der Ausübung des Gewerbes verbundener gewerberechtlicher Verpflichtungen und ist das Ablaufen der Nachweise über die Teilnahme an Schulungen gemäß § 136a Abs. 6 gehemmt.“
  * § 93 Abs 5 Satz 4: „Ab Einlangen der Meldung der Wiederaufnahme ist die Eintragung des Ruhens im GISA (Versicherungs- und Kreditvermittlerregister) durch die Behörde zu löschen, sofern der Gewerbetreibende gleichzeitig mit der Meldung der Wiederaufnahme den wirksamen Bestand einer Vermögensschadenhaftpflichtversicherung im Sinne des § 136a Abs. 12, die Erfüllung aller übrigen Eintragungserfordernisse – mit Ausnahme eines neuerlichen Nachweises der notwendigen Befähigung des Gewerbetreibenden – mit Wirkung spätestens ab Ende des Ruhens nachweist.“
  * § 93 Abs 5 Satz 5: „Zuwiderhandlungen gegen die Bestimmung des zweiten Satzes zweiter Halbsatz sind gemäß § 366 Abs. 1 Z 1 zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **Wer im eingetragenen Ruhen arbeitet, ist zu bestrafen.** VwGH Ra 2017/04/0151 (ECLI:AT:VWGH:2018:RA2017040151.L01): § 93 Abs 3 mit § 366 Abs 1 Z 1.

## Befunde

* **Die vier Gruppen müssen im Vorhinein anzeigen, eine nachträgliche Anzeige ist unwirksam (`vier_gruppen_im_vorhinein`).**
* **Alle anderen haben drei Wochen (`sonstige_drei_wochen`) und melden der Landeskammer statt der Behörde (`stelle_je_gruppe`).**
* **Während des eingetragenen Ruhens darf in den vier Gruppen nicht gearbeitet werden, und die Versicherungspflicht fällt weg (`ruhen_wirkung`).**
* **Beim Vermögensberater läuft auch die Frist für die Schulungsnachweise nicht weiter (`vermoegensberater_schulung_gehemmt`).**
* **Die Behörde löscht das Ruhen nur, wenn Versicherung und übrige Erfordernisse spätestens ab Ende des Ruhens nachgewiesen sind (`loeschung_braucht_nachweise`).**
* **Ohne ausreichende Versicherung darf das Gewerbe nicht ausgeübt werden (`ohne_versicherung_keine_ausuebung`).**

## Annahmen

* Eine Anzeige am Tag des Beginns ist offen: Das Gesetz sagt ‚im Vorhinein‘, nennt aber keine Uhrzeit.
* Die Dreiwochenfrist ist eine materielle Frist; fällt ihr Ende auf einen freien Tag, ist zwischen dem rechnerischen Ende und dem nächsten Werktag das Ergebnis offen.

## Nicht modelliert

* @nicht-modelliert 10007517/p93/abs2/satz2: Pflicht der Behörde zur Eintragung; das Verbot der Ausübung steht in `ausuebungImRuhen`.

Die §§ 99 Abs 7, 117 Abs 7, 136a, 137, 137a, 137c und 366 sind hier Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 92, 93 GewO 1994 | `vier_gruppen_im_vorhinein`, `stelle_je_gruppe`, `sonstige_drei_wochen`, `ruhen_wirkung`, `vermoegensberater_schulung_gehemmt`, `loeschung_braucht_nachweise`, `ohne_versicherung_keine_ausuebung`

namespace AustrianLawLean.GewO.RuhenUndVersicherung93

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO (Aussage)

/-- Beginn der gelesenen Fassung des § 92. -/
def fassung92 : Datum := ⟨2013, 5, 29⟩
/-- Beginn der gelesenen Fassung des § 93. -/
def fassung93 : Datum := ⟨2020, 7, 22⟩

/-! ## § 92: vorgeschriebene Versicherung -/

/-- **§ 92 Abs 1:** Ohne die vorgeschriebene Versicherung in ausreichender Höhe darf nicht ausgeübt und die Anlage nicht betrieben werden. Besteht sie ausreichend, sagt der Absatz nichts.
    * @key 10007517/p92/abs1 -/
def ausuebungOhneVersicherung (tag : Datum) (bestehtAusreichend : Bool) : Option (Aussage Wertung) :=
  seit fassung92 tag (if bestehtAusreichend then .nichtGeregelt else .gilt .nein)

/-- Was das Versicherungsunternehmen erfährt. -/
inductive Umstand92 where
  | nichtbestehen
  | nichtAusreichend
  | beendigung
  /-- Erreichen der Stufengrenze bei nach Umsatz abgestuften Versicherungssummen. -/
  | stufengrenzeErreicht
  deriving DecidableEq, Repr

/-- Die Wirkung der Anzeige. -/
structure Anzeige92 where
  anzeigepflicht : Bool
  /-- Die Anzeige gilt als Nachweis für die Versicherungssumme der Stufe. -/
  giltAlsNachweis : Bool
  deriving DecidableEq, Repr

/-- **§ 92 Abs 2:** Der Versicherer hat alle genannten Umstände anzuzeigen; die Anzeige über das Erreichen der Stufengrenze gilt zugleich als Nachweis für die höhere Summe. Die Stufengrenze gibt es nur bei
    nach Umsatz abgestuften Summen.
    * @key 10007517/p92/abs2/satz1
    * @key 10007517/p92/abs2/satz2 -/
def anzeigeVersicherer (tag : Datum) (u : Umstand92) (nachUmsatzAbgestuft : Bool) : Option (Aussage Anzeige92) :=
  seit fassung92 tag (match u with
    | .stufengrenzeErreicht => if nachUmsatzAbgestuft then .gilt ⟨true, true⟩ else .nichtGeregelt
    | _ => .gilt ⟨true, false⟩)

/-! ## § 93: Ruhen und Wiederaufnahme -/

/-- Die Gruppen des § 93. Versicherungsvermittler sind die nach § 137 Abs 2, soweit sie nicht nach § 137 Abs 6 oder § 137a ausgenommen sind. -/
inductive Gruppe93 where
  | versicherungsvermittler
  | immobilientreuhaender
  | baumeisterOderTeilgewerbe
  | vermoegensberater
  | sonstige
  deriving DecidableEq, Repr

/-- Die Versicherung, die während des Ruhens entfällt. -/
inductive Pflichtversicherung where
  | paragraf137c
  | paragraf117Abs7
  | paragraf99Abs7
  | paragraf136aAbs12
  deriving DecidableEq, Repr

/-- Die Unterschiede der vier Gruppen; `sonstige` hat keine. -/
structure Ruhensdaten where
  versicherung : Pflichtversicherung
  /-- Eintragung im Versicherungs- und Kreditvermittlerregister des GISA statt allgemein im GISA. -/
  vermittlerregister : Bool
  /-- Ablauf der Schulungsnachweise (§ 136a Abs 6) gehemmt. -/
  schulungGehemmt : Bool
  /-- Auch bereits vor dem Ruhen beschäftigte Mitarbeiter müssen die Befähigung nicht erneut nachweisen. -/
  fruehereMitarbeiterBefreit : Bool
  deriving DecidableEq, Repr

/-- Die Tabelle der vier Absätze 2 bis 5 (`none`: Abs 1, die anderen Gewerbe). -/
private def ruhensdaten : Gruppe93 → Option Ruhensdaten
  | .versicherungsvermittler => some ⟨.paragraf137c, true, false, true⟩
  | .immobilientreuhaender => some ⟨.paragraf117Abs7, false, false, false⟩
  | .baumeisterOderTeilgewerbe => some ⟨.paragraf99Abs7, false, false, false⟩
  | .vermoegensberater => some ⟨.paragraf136aAbs12, true, true, false⟩
  | .sonstige => none

/-- Wo Ruhen und Wiederaufnahme anzuzeigen sind. -/
inductive Stelle93 where
  | behoerde
  | landeskammer
  deriving DecidableEq, Repr

/-- **§ 93 Abs 1 und jeweils Satz 1 der Abs 2 bis 5:** Die vier Gruppen zeigen der Behörde an, alle anderen der Landeskammer der gewerblichen Wirtschaft. Das gilt für das Ruhen und für die Wiederaufnahme.
    * @key 10007517/p93/abs1 -/
def zustaendigeStelle93 (tag : Datum) (g : Gruppe93) : Option Stelle93 :=
  seit fassung93 tag (if (ruhensdaten g).isSome then .behoerde else .landeskammer)

/-- **§ 93 Abs 1 und jeweils Satz 1 der Abs 2 bis 5:** Ob die Anzeige von Ruhen oder Wiederaufnahme ordnungsgemäß ist: in den vier Gruppen nur im Vorhinein (am Tag selbst offen), sonst binnen drei Wochen ab
    Beginn des Ruhens oder der Wiederaufnahme (`beginn`).
    * @key 10007517/p93/abs1
    * @key 10007517/p93/abs2/satz1
    * @key 10007517/p93/abs3/satz1
    * @key 10007517/p93/abs4/satz1
    * @key 10007517/p93/abs5/satz1 -/
def anzeigeOrdnungsgemaess (tag : Datum) (g : Gruppe93) (beginn anzeige : Datum) : Option Wertung :=
  seit fassung93 tag (match ruhensdaten g with
    | some _ => if Datum.lt anzeige beginn then .ja else if anzeige = beginn then .offen else .nein
    | none => rechtzeitigMitOderOhneVerschiebung (Datum.plusTage beginn 21) anzeige)

/-- Die Folgen einer Ausübung während des eingetragenen Ruhens. -/
inductive Ausuebung93 where
  | unzulaessigUndStrafbar
  deriving DecidableEq, Repr

/-- **§ 93 Abs 2 bis 5, Sätze 2 und 5:** In den vier Gruppen ist die Ausübung während des im GISA berücksichtigten Ruhens unzulässig und nach § 366 Abs 1 Z 1 zu bestrafen. Sonst folgt aus § 93 nichts.
    * @key 10007517/p93/abs2/satz5
    * @key 10007517/p93/abs3/satz2
    * @key 10007517/p93/abs3/satz5
    * @key 10007517/p93/abs4/satz2
    * @key 10007517/p93/abs4/satz5
    * @key 10007517/p93/abs5/satz2
    * @key 10007517/p93/abs5/satz5 -/
def ausuebungImRuhen (tag : Datum) (g : Gruppe93) (ruhenBeruecksichtigt : Bool) : Option (Aussage Ausuebung93) :=
  seit fassung93 tag (
    if ruhenBeruecksichtigt && (ruhensdaten g).isSome then .gilt .unzulaessigUndStrafbar else .nichtGeregelt)

/-- **§ 93 Abs 2 bis 5, jeweils Satz 3:** Während des berücksichtigten Ruhens entfallen die Versicherungspflicht der Gruppe und die sonstigen mit der Ausübung verbundenen gewerberechtlichen Pflichten
    (beim Vermögensberater ist außerdem der Ablauf der Schulungsnachweise gehemmt).
    * @key 10007517/p93/abs2/satz3
    * @key 10007517/p93/abs3/satz3
    * @key 10007517/p93/abs4/satz3
    * @key 10007517/p93/abs5/satz3 -/
def entfallendes (tag : Datum) (g : Gruppe93) (ruhenBeruecksichtigt : Bool) : Option (Aussage Ruhensdaten) :=
  seit fassung93 tag (match ruhenBeruecksichtigt, ruhensdaten g with
    | true, some d => .gilt d
    | _, _ => .nichtGeregelt)

/-- Wessen Befähigung. -/
inductive Person93 where
  | gewerbetreibender
  | frueherBeschaeftigterMitarbeiter
  deriving DecidableEq, Repr

/-- **§ 93 Abs 2 bis 5, jeweils Satz 4:** Ob die Befähigung bei der Wiederaufnahme erneut nachzuweisen ist; `nichtGeregelt`, wo das Gesetz keine Ausnahme nennt.
    * @key 10007517/p93/abs2/satz4
    * @key 10007517/p93/abs3/satz4
    * @key 10007517/p93/abs4/satz4
    * @key 10007517/p93/abs5/satz4 -/
def befaehigungErneut (tag : Datum) (g : Gruppe93) (p : Person93) : Option (Aussage Wertung) :=
  seit fassung93 tag (match ruhensdaten g, p with
    | some _, .gewerbetreibender => .gilt .nein
    | some d, .frueherBeschaeftigterMitarbeiter => if d.fruehereMitarbeiterBefreit then .gilt .nein else .nichtGeregelt
    | none, _ => .nichtGeregelt)

/-- **§ 93 Abs 2 bis 5, jeweils Satz 4:** Die Eintragung des Ruhens ist ab Einlangen der Meldung der Wiederaufnahme zu löschen, wenn gleichzeitig Versicherung und übrige Eintragungserfordernisse mit Wirkung
    spätestens ab Ende des Ruhens nachgewiesen werden.
    * @key 10007517/p93/abs2/satz4
    * @key 10007517/p93/abs3/satz4
    * @key 10007517/p93/abs4/satz4
    * @key 10007517/p93/abs5/satz4 -/
def ruhenZuLoeschen (tag : Datum) (g : Gruppe93) (versicherungNachgewiesen uebrigeNachgewiesen wirksamSpaetestensAbEnde : Bool) : Option (Aussage Bool) :=
  seit fassung93 tag (match ruhensdaten g with
    | some _ => .gilt (versicherungNachgewiesen && uebrigeNachgewiesen && wirksamSpaetestensAbEnde)
    | none => .nichtGeregelt)

/-! ## Sätze -/

theorem ohne_versicherung_keine_ausuebung :
    ausuebungOhneVersicherung ⟨2026, 1, 1⟩ false = some (.gilt .nein) ∧ ausuebungOhneVersicherung ⟨2026, 1, 1⟩ true = some .nichtGeregelt ∧
    anzeigeVersicherer ⟨2026, 1, 1⟩ .beendigung false = some (.gilt ⟨true, false⟩) ∧
    anzeigeVersicherer ⟨2026, 1, 1⟩ .stufengrenzeErreicht true = some (.gilt ⟨true, true⟩) ∧
    anzeigeVersicherer ⟨2026, 1, 1⟩ .stufengrenzeErreicht false = some .nichtGeregelt := by decide

theorem vier_gruppen_im_vorhinein :
    anzeigeOrdnungsgemaess ⟨2026, 1, 1⟩ .baumeisterOderTeilgewerbe ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = some .ja ∧
    anzeigeOrdnungsgemaess ⟨2026, 1, 1⟩ .immobilientreuhaender ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = some .offen ∧
    anzeigeOrdnungsgemaess ⟨2026, 1, 1⟩ .versicherungsvermittler ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = some .nein ∧
    anzeigeOrdnungsgemaess ⟨2026, 1, 1⟩ .vermoegensberater ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = some .nein := by decide

/-- § 93 Abs 1 bis 5: zuständig ist in den vier Gruppen die Behörde, sonst die Landeskammer; die Wiederaufnahme am 3. März 2026 ist binnen drei Wochen anzuzeigen oder, in den vier Gruppen, im Vorhinein. -/
theorem stelle_je_gruppe :
    zustaendigeStelle93 ⟨2026, 1, 1⟩ .sonstige = some .landeskammer ∧
    zustaendigeStelle93 ⟨2026, 1, 1⟩ .versicherungsvermittler = some .behoerde ∧
    zustaendigeStelle93 ⟨2026, 1, 1⟩ .immobilientreuhaender = some .behoerde ∧
    zustaendigeStelle93 ⟨2026, 1, 1⟩ .baumeisterOderTeilgewerbe = some .behoerde ∧
    zustaendigeStelle93 ⟨2026, 1, 1⟩ .vermoegensberater = some .behoerde ∧
    zustaendigeStelle93 ⟨2020, 7, 21⟩ .sonstige = none := by decide

/-- § 93 Abs 1: drei Wochen ab Dienstag, 3. März 2026, das ist Dienstag, 24. März 2026. -/
theorem sonstige_drei_wochen :
    anzeigeOrdnungsgemaess ⟨2026, 1, 1⟩ .sonstige ⟨2026, 3, 3⟩ ⟨2026, 3, 24⟩ = some .ja ∧
    anzeigeOrdnungsgemaess ⟨2026, 1, 1⟩ .sonstige ⟨2026, 3, 3⟩ ⟨2026, 3, 25⟩ = some .nein ∧
    anzeigeOrdnungsgemaess ⟨2026, 1, 1⟩ .sonstige ⟨2026, 3, 7⟩ ⟨2026, 3, 29⟩ = some .offen := by decide +kernel

theorem ruhen_wirkung :
    ausuebungImRuhen ⟨2026, 1, 1⟩ .immobilientreuhaender true = some (.gilt .unzulaessigUndStrafbar) ∧
    ausuebungImRuhen ⟨2026, 1, 1⟩ .immobilientreuhaender false = some .nichtGeregelt ∧ ausuebungImRuhen ⟨2026, 1, 1⟩ .sonstige true = some .nichtGeregelt ∧
    entfallendes ⟨2026, 1, 1⟩ .baumeisterOderTeilgewerbe true = some (.gilt ⟨.paragraf99Abs7, false, false, false⟩) ∧
    entfallendes ⟨2026, 1, 1⟩ .immobilientreuhaender true = some (.gilt ⟨.paragraf117Abs7, false, false, false⟩) ∧
    entfallendes ⟨2026, 1, 1⟩ .baumeisterOderTeilgewerbe false = some .nichtGeregelt ∧
    entfallendes ⟨2026, 1, 1⟩ .sonstige true = some .nichtGeregelt := by decide

theorem vermoegensberater_schulung_gehemmt :
    entfallendes ⟨2026, 1, 1⟩ .vermoegensberater true = some (.gilt ⟨.paragraf136aAbs12, true, true, false⟩) ∧
    entfallendes ⟨2026, 1, 1⟩ .versicherungsvermittler true = some (.gilt ⟨.paragraf137c, true, false, true⟩) ∧
    befaehigungErneut ⟨2026, 1, 1⟩ .versicherungsvermittler .frueherBeschaeftigterMitarbeiter = some (.gilt .nein) ∧
    befaehigungErneut ⟨2026, 1, 1⟩ .baumeisterOderTeilgewerbe .frueherBeschaeftigterMitarbeiter = some .nichtGeregelt ∧
    befaehigungErneut ⟨2026, 1, 1⟩ .baumeisterOderTeilgewerbe .gewerbetreibender = some (.gilt .nein) := by decide

theorem loeschung_braucht_nachweise :
    ruhenZuLoeschen ⟨2026, 1, 1⟩ .immobilientreuhaender true true true = some (.gilt true) ∧
    ruhenZuLoeschen ⟨2026, 1, 1⟩ .immobilientreuhaender false true true = some (.gilt false) ∧
    ruhenZuLoeschen ⟨2026, 1, 1⟩ .immobilientreuhaender true true false = some (.gilt false) ∧
    ruhenZuLoeschen ⟨2026, 1, 1⟩ .sonstige true true true = some .nichtGeregelt := by decide

theorem stichtage_ruhen :
    ausuebungOhneVersicherung ⟨2013, 5, 28⟩ false = none ∧ anzeigeOrdnungsgemaess ⟨2020, 7, 21⟩ .sonstige ⟨2020, 1, 1⟩ ⟨2020, 1, 1⟩ = none := by decide

/-- **§ 92 antwortet seit 29. Mai 2013, § 93 seit 22. Juli 2020; die Tabelle der vier Gruppen.** -/
theorem beginn_und_tabelle_93 :
    ((ausuebungOhneVersicherung ⟨2013, 5, 29⟩ false).isSome &&
    (anzeigeVersicherer ⟨2013, 5, 29⟩ .beendigung false).isSome &&
    (ausuebungImRuhen ⟨2020, 7, 22⟩ .vermoegensberater true).isSome &&
    (entfallendes ⟨2020, 7, 22⟩ .vermoegensberater true).isSome &&
    (befaehigungErneut ⟨2020, 7, 22⟩ .vermoegensberater .gewerbetreibender).isSome &&
    (ruhenZuLoeschen ⟨2020, 7, 22⟩ .vermoegensberater true true true).isSome &&
    (anzeigeOrdnungsgemaess ⟨2020, 7, 22⟩ .sonstige ⟨2020, 7, 1⟩ ⟨2020, 7, 2⟩).isSome &&
    (zustaendigeStelle93 ⟨2020, 7, 22⟩ .sonstige).isSome &&
    decide (ruhensdaten .versicherungsvermittler = some ⟨.paragraf137c, true, false, true⟩) &&
    decide (ruhensdaten .immobilientreuhaender = some ⟨.paragraf117Abs7, false, false, false⟩) &&
    decide (ruhensdaten .baumeisterOderTeilgewerbe = some ⟨.paragraf99Abs7, false, false, false⟩) &&
    decide (ruhensdaten .vermoegensberater = some ⟨.paragraf136aAbs12, true, true, false⟩)) = true := by decide +kernel

/-- **Am Tag vor der Fassung des § 93 gibt es keine Antwort.** -/
theorem vorher_keine_antwort_93 :
    ((ausuebungImRuhen ⟨2020, 7, 21⟩ .vermoegensberater true).isNone &&
    (entfallendes ⟨2020, 7, 21⟩ .vermoegensberater true).isNone &&
    (befaehigungErneut ⟨2020, 7, 21⟩ .vermoegensberater .gewerbetreibender).isNone &&
    (ruhenZuLoeschen ⟨2020, 7, 21⟩ .vermoegensberater true true true).isNone) = true := by decide +kernel

end AustrianLawLean.GewO.RuhenUndVersicherung93

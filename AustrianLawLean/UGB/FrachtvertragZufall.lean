import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz
import AustrianLawLean.UGB.GueterAngabenGefaehrlicheGueter
import AustrianLawLean.UGB.WartezeitRuecktrittFautfracht
import AustrianLawLean.UGB.AnnahmeZahlungsStattFrachtVerlust

/-!
# Seehandel: Ende und Rücktritt vom Frachtvertrag durch Zufall (§§ 628, 629, 630, 633, 634, 636, 641 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 628 (`NOR12022162`), § 629 (`NOR12022163`), § 630 (`NOR12022164`), § 633 (`NOR12022167`), § 634 (`NOR12022168`), § 636 (`NOR12022170`), § 641 (`NOR12022176`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘, im Anschluss an Fautfracht und Rücktritt vor der Reise (§§ 580 bis 589). Alle genannten Paragraphen stehen laut RIS seit 1. 3. 1939 in Kraft; eine frühere Fassung ist nicht gespeichert. **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung:** Es gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w. Daten vor dem 1. 1. 2000 werden nicht gerechnet. Wo der Text schweigt, ist das Ergebnis ‚nicht geregelt‘ oder `offen`.

Zitate:
* **§ 628 UGB:**
  * § 628 Abs 1 Satz 1: „Der Frachtvertrag tritt außer Kraft, ohne daß ein Teil zur Entschädigung des anderen verpflichtet ist, wenn vor dem Antritte der Reise durch einen Zufall:“
  * § 628 Abs 1 Z 1: „das Schiff verlorengeht, insbesondere wenn es verunglückt, wenn es als reparaturunfähig oder reparaturunwürdig kondemniert (§ 479) und in dem letzteren Falle unverzüglich öffentlich verkauft wird, wenn es geraubt wird, wenn es aufgebracht oder angehalten und für gute Prise erklärt wird, oder“
  * § 628 Abs 1 Z 2: „die im Frachtvertrage nicht bloß nach Art oder Gattung, sondern speziell bezeichneten Güter verlorengehen oder“
  * § 628 Abs 1 Z 3: „die nicht im Frachtvertrage speziell bezeichneten Güter verlorengehen, nachdem sie bereits an Bord gebracht oder behufs der Einladung in das Schiff an der Ladungsstelle vom Schiffer übernommen worden sind.“
  * § 628 Abs 2 Satz 1: „Gehen im Falle des Abs. 1, Nr. 3, die Güter noch innerhalb der Wartezeit (§ 579) verloren, so tritt der Vertrag nicht außer Kraft, sofern der Befrachter sich unverzüglich bereit erklärt, statt der verlorengegangenen andere Güter (§ 562) zu liefern, und mit der Lieferung noch innerhalb der Wartezeit beginnt.“
  * § 628 Abs 2 Satz 2: „Er hat die Abladung der anderen Güter binnen kürzester Frist zu vollenden, die Mehrkosten dieser Abladung zu tragen und, soweit durch sie die Wartezeit überschritten wird, den dem Verfrachter daraus entstehenden Schaden zu ersetzen.“
* **§ 629 UGB:**
  * § 629 Abs 1 Satz 1: „Jeder Teil ist befugt, von dem Vertrage zurückzutreten, ohne zur Entschädigung verpflichtet zu sein:“
  * § 629 Abs 1 Z 1 Satz 1: „wenn vor dem Antritt der Reise das Schiff mit Embargo belegt oder für den Dienst des Reichs oder einer fremden Macht in Beschlag genommen, der Handel mit dem Bestimmungsort untersagt, der Abladungs- oder Bestimmungshafen blockiert, die Ausfuhr der nach dem Frachtvertrage zu verschiffenden Güter aus dem Abladungshafen oder ihre Einfuhr in den Bestimmungshafen verboten, durch eine andere Verfügung von hoher Hand das Schiff am Auslaufen oder die Reise oder die Versendung der nach dem Frachtvertrage zu liefernden Güter verhindert wird.“
  * § 629 Abs 1 Z 1 Satz 2: „In allen diesen Fällen berechtigt jedoch die Verfügung von hoher Hand nur dann zum Rücktritte, wenn das eingetretene Hindernis nicht voraussichtlich von nur unerheblicher Dauer ist;“
  * § 629 Abs 1 Z 2: „wenn vor dem Antritte der Reise ein Krieg ausbricht, infolgedessen das Schiff oder die nach dem Frachtvertrage zu verschiffenden Güter oder beide nicht mehr als frei betrachtet werden können und der Gefahr der Aufbringung ausgesetzt würden.“
  * § 629 Abs 2: „Die Ausübung der im § 562 dem Befrachter erteilten Befugnis wird durch diese Vorschriften nicht ausgeschlossen.“
* **§ 630 UGB:**
  * § 630 Abs 1 Satz 1: „Geht das Schiff nach dem Antritte der Reise durch einen Zufall verloren (§ 628, Abs. 1, Nr. 1), so endet der Frachtvertrag.“
  * § 630 Abs 1 Satz 2: „Jedoch hat der Befrachter, soweit Güter geborgen oder gerettet werden, die Fracht im Verhältnisse der zurückgelegten zur ganzen Reise zu zahlen (Distanzfracht).“
  * § 630 Abs 2: „Die Distanzfracht ist nur soweit zu zahlen, als der gerettete Wert der Güter reicht.“
* **§ 633 UGB:**
  * § 633: „Gehen nach dem Antritte der Reise die Güter durch einen Zufall verloren, so endet der Frachtvertrag, ohne daß ein Teil zur Entschädigung des anderen verpflichtet ist; insbesondere ist die Fracht weder ganz noch teilweise zu zahlen, sofern nicht im § 618 das Gegenteil bestimmt ist.“
* **§ 634 UGB:**
  * § 634 Abs 1: „Ereignet sich nach dem Antritte der Reise einer der im § 629 erwähnten Zufälle, so ist jeder Teil befugt, von dem Vertrage zurückzutreten, ohne zur Entschädigung verpflichtet zu sein.“
  * § 634 Abs 2: „Tritt jedoch einer der im § 629, Abs. 1, Nr. 1, bezeichneten Zufälle ein, so muß, bevor der Rücktritt stattfindet, auf die Beseitigung des Hindernisses drei oder fünf Monate gewartet werden, je nachdem sich das Schiff in einem europäischen oder in einem außereuropäischen Hafen befindet.“
  * § 634 Abs 3: „Die Frist wird, wenn der Schiffer das Hindernis während des Aufenthalts in einem Hafen erfährt, von dem Tage der erhaltenen Kunde, andernfalls von dem Tage an berechnet, an welchem der Schiffer, nachdem er davon in Kenntnis gesetzt worden ist, mit dem Schiffe zuerst einen Hafen erreicht.“
  * § 634 Abs 4: „Die Ausladung des Schiffes erfolgt mangels einer anderweitigen Vereinbarung in dem Hafen, in welchem es sich zur Zeit der Erklärung des Rücktritts befindet.“
  * § 634 Abs 5: „Für den zurückgelegten Teil der Reise ist der Befrachter Distanzfracht (§§ 630, 631) zu zahlen verpflichtet.“
  * § 634 Abs 6: „Ist das Schiff infolge des Hindernisses in den Abgangshafen oder in einen anderen Hafen zurückgekehrt, so wird bei der Berechnung der Distanzfracht der dem Bestimmungshafen nächste Punkt, welchen das Schiff erreicht hat, behufs der Feststellung der zurückgelegten Entfernung zum Anhalte genommen.“
  * § 634 Abs 7: „Der Schiffer ist auch in den vorstehenden Fällen verpflichtet, vor und nach der Auflösung des Frachtvertrags für das Beste der Ladung nach Maßgabe der §§ 535 bis 537, 632 zu sorgen.“
* **§ 636 UGB:**
  * § 636 Abs 1 Satz 1: „Wird nur ein Teil der Ladung vor dem Antritte der Reise durch einen Zufall betroffen, der, wenn er die ganze Ladung betroffen hätte, nach den §§ 628, 629 den Vertrag aufgelöst oder die Parteien zum Rücktritte berechtigt haben würde, so ist der Befrachter nur befugt, entweder statt der vertragsmäßigen andere Güter abzuladen, sofern durch deren Beförderung die Lage des Verfrachters nicht erschwert wird (§ 562), oder von dem Vertrag unter der Verpflichtung zurückzutreten, die Hälfte der bedungenen Fracht und die sonstigen Forderungen des Verfrachters zu berichtigen (§§ 580, 581).“
  * § 636 Abs 1 Satz 2: „Bei der Ausübung dieser Rechte ist der Befrachter nicht an die sonst einzuhaltende Zeit gebunden; er hat sich aber ohne Verzug zu erklären, von welchem der beiden Rechte er Gebrauch machen wolle, und, wenn er die Abladung anderer Güter wählt, die Abladung binnen kürzester Frist zu bewirken, auch die Mehrkosten dieser Abladung zu tragen und, soweit durch sie die Wartezeit überschritten wird, den dem Verfrachter daraus entstehenden Schaden zu ersetzen.“
  * § 636 Abs 2 Satz 1: „Macht er von keinem der beiden Rechte Gebrauch, so hat er auch für den durch den Zufall betroffenen Teil der Ladung die volle Fracht zu entrichten.“
  * § 636 Abs 2 Satz 2: „Den durch Krieg, durch ein Einfuhr- oder Ausfuhrverbot oder durch eine andere Verfügung von hoher Hand unfrei gewordenen Teil der Ladung ist er jedenfalls aus dem Schiffe herauszunehmen verbunden.“
  * § 636 Abs 3: „Tritt der Zufall nach dem Antritte der Reise ein, so hat der Befrachter für den dadurch betroffenen Teil der Ladung die volle Fracht auch dann zu entrichten, wenn der Schiffer diesen Teil in einem anderen als dem Bestimmungshafen zu löschen sich genötigt gefunden und hierauf mit oder ohne Aufenthalt die Reise fortgesetzt hat.“
  * § 636 Abs 4: „Die Vorschriften der §§ 617, 618 bleiben unberührt.“
* **§ 641 UGB:**
  * § 641 Abs 1 Satz 1: „Bezieht sich der Vertrag nicht auf das Schiff im ganzen, sondern nur auf einen verhältnismäßigen Teil oder einen bestimmt bezeichneten Raum des Schiffes oder auf Stückgüter, so gelten die Vorschriften der §§ 628 bis 640 mit folgenden Abweichungen:“
  * § 641 Abs 1 Z 1: „in den Fällen der §§ 629, 634 ist jeder Teil sogleich nach dem Eintritte des Hindernisses und ohne Rücksicht auf dessen Dauer befugt, von dem Vertrage zurückzutreten;“
  * § 641 Abs 1 Z 2: „im Falle des § 636 kann von dem Befrachter das Recht, von dem Vertrage zurückzutreten, nicht ausgeübt werden;“
  * § 641 Abs 1 Z 3: „im Falle des § 637 steht dem Befrachter das Recht der einstweiligen Löschung nur zu, wenn die übrigen Befrachter ihre Genehmigung erteilen;“
  * § 641 Abs 1 Z 4: „im Falle des § 638 kann der Befrachter die Güter gegen Entrichtung der vollen Fracht und der übrigen Forderungen nur zurücknehmen, wenn während der Ausbesserung die Löschung dieser Güter ohnehin erfolgt ist.“
  * § 641 Abs 2: „Die Vorschriften der §§ 587, 589 bleiben unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, mit Text: ‚UGB §N‘ und ‚HGB §N‘ für N = 628, 629, 630, 633, 634, 636 und 641 (je 0 Treffer), außerdem die Suchworte ‚Konnossement‘, ‚Distanzfracht‘, ‚Verfrachter‘ und ‚Seefracht‘ in Rechtssätzen und Entscheidungstexten; die Treffer zu § 641 betreffen den § 641 des deutschen HGB (Gerichtsstandsklausel). VwGH und VfGH sind nur mit den Suchworten ‚Konnossement‘, ‚Verfrachter‘ und ‚Seefracht‘ abgefragt; nichts Einschlägiges. Zu diesen Paragraphen keine Rechtssätze gefunden.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 629 Abs 1 Z 1 Satz 2 knüpft den Rücktritt an ein nicht nur unerhebliches Hindernis. § 634 Abs 1 verweist auf ‚die im § 629 erwähnten Zufälle‘, ohne Satz 2 zu nennen; das Modell entscheidet deshalb nach dem Antritt nicht: Ist das Hindernis unerheblich oder die Erheblichkeit offen, lautet das Ergebnis `offenLesartErheblichkeit`, weil es davon abhängt, ob Satz 2 auch hier gilt.
* § 628 Abs 1 Z 3 verlangt, dass die nicht speziell bezeichneten Güter an Bord gebracht oder an der Ladungsstelle übernommen waren. Gehen sie vorher unter, sagt § 628 nichts (‚nicht geregelt‘).
* § 628 Abs 1 Z 1 führt ‚insbesondere‘ Beispiele des Schiffsverlustes an (Unglück, Kondemnierung mit unverzüglichem Verkauf, Raub, Aufbringung als gute Prise); die Aufzählung ist nicht abschließend, das Modell nimmt den Verlust als Eingabe.
* § 636 Abs 1 Satz 2 fordert die Erklärung ‚ohne Verzug‘; eine Frist nennt der Text nicht.

## Befunde

* **Schicksal des Vertrags (`schicksal_628_gdw`, `schicksal_beispiele`):** Vor dem Antritt tritt er bei Verlust des Schiffes oder der speziell bezeichneten Güter außer Kraft, bei anderen Gütern nur nach Einladung oder Übernahme und ohne Ersatzlieferung; nach dem Antritt endet er bei Schiffsverlust mit Distanzfracht, soweit Güter geborgen oder gerettet werden, bei Güterverlust ohne Fracht, sofern § 618 nichts anderes bestimmt.
* **Verfügung von hoher Hand und Krieg (`hoheHand_beispiele`):** Bei Vertrag über das ganze Schiff vor dem Antritt Rücktritt nur bei nicht nur unerheblichem Hindernis; nach dem Antritt erst nach der Wartefrist, und bei unerheblichem oder unsicherem Hindernis bleibt es offen; bei Vertrag über Teil, Raum oder Stückgüter sogleich ohne Rücksicht auf die Dauer. Bei Krieg (Güter oder Schiff nicht mehr frei) ohne Wartefrist.
* **Nur ein Teil der Ladung (`zufall_teilladung_beispiele`, `kein_ruecktritt_keine_halbe_fracht`):** Vor dem Antritt hat der Befrachter die Wahl zwischen Ersatzgütern und Rücktritt gegen halbe Fracht, beim Stückgut-, Raum- und Teilvertrag nur Ersatzgüter und auch keine halbe Fracht aus Rücktritt; nach dem Antritt volle Fracht (§§ 617, 618 bleiben unberührt).
* **Wartefrist (`wartefrist_634_beispiele`):** Drei Monate in europäischen, fünf in außereuropäischen Häfen; Rücktritt erst nach Ablauf und nur, solange das Hindernis noch besteht (ist es weg, bleibt es offen).

**Annahmen:**
* Tatsachen und unbestimmte Begriffe (Zufall, Dauer, Freiheit, Übernahme) sind Eingaben. Ob ein Ereignis eine Verfügung von hoher Hand oder ein Krieg ist, legt der Aufrufer mit der Wahl des Ereignisses fest.

## Nicht modelliert

* Die Aufzählung der Verfügungen von hoher Hand (Embargo, Beschlagnahme, Handelsverbot, Blockade, Aus- und Einfuhrverbot) im Einzelnen: Sie ist eine Eingabe.
* @nicht-modelliert p629/abs2: Die Befugnis des § 562 bleibt unberührt; die Vorschrift ändert keine Rechtsfolge dieses Moduls.
* @nicht-modelliert p641/abs2: Die §§ 587 und 589 bleiben unberührt; die Vorschrift ändert keine Rechtsfolge dieses Moduls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 628, 629, 630 Abs 1, 633, 634 Abs 1 bis 4, 636, 641 UGB (Seehandel: Frachtvertrag bei Verlust, hoheitlicher Verfügung und Krieg, vor und nach Antritt, ganz oder Teil der Ladung; Wartefrist, Ersatzgüter, halbe Fracht) | `schicksal_628_gdw`, `schicksal_beispiele`, `hoheHand_beispiele`, `zufall_teilladung_beispiele`, `wartefrist_634_beispiele`, `fracht_633_beispiele`

namespace AustrianLawLean.UGB.FrachtvertragZufall

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Schiffer (nurJa)
open AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz (Vertragsgegenstand)
open AustrianLawLean.UGB.GueterAngabenGefaehrlicheGueter (Bezeichnung)

/-! ## Das Ereignis und seine Folge -/

/-- Das Ereignis, das den Vertrag berührt. Bei nicht speziell bezeichneten Gütern: ob sie an Bord gebracht oder an der Ladungsstelle übernommen waren und ob der Befrachter Ersatzgüter nach § 628 Abs 2 liefert. -/
inductive Ereignis where
  /-- Das Schiff geht verloren (§ 628 Abs 1 Z 1). -/
  | schiffVerloren
  /-- Die speziell bezeichneten Güter gehen verloren (§ 628 Abs 1 Z 2). -/
  | gueterVerlorenSpeziell
  /-- Nicht speziell bezeichnete Güter gehen verloren (§ 628 Abs 1 Z 3 und Abs 2). -/
  | gueterVerlorenNichtSpeziell (anBordOderUebernommen ersatzlieferung : Wertung)
  /-- Eine Verfügung von hoher Hand (§ 629 Abs 1 Z 1): ob das Hindernis nicht voraussichtlich nur von unerheblicher Dauer ist. -/
  | verfuegungVonHoherHand (nichtNurUnerheblich : Wertung)
  /-- Ein Krieg (§ 629 Abs 1 Z 2): ob Schiff oder Güter nicht mehr als frei gelten und der Aufbringung ausgesetzt wären. -/
  | krieg (unfreiUndGefaehrdet : Wertung)
  deriving DecidableEq, Repr

/-- Was aus dem Frachtvertrag wird. -/
inductive Folge where
  | ausserKraft
  /-- Endet; Distanzfracht nur, soweit Güter geborgen oder gerettet werden (§ 630 Abs 1 Satz 2). -/
  | endetMitDistanzfracht
  /-- Endet ohne Fracht, sofern nicht § 618 das Gegenteil bestimmt (§ 633). -/
  | endetOhneFrachtSoweitNicht618
  | ruecktrittBeider
  | ruecktrittBeiderNachWartefrist
  | befrachterWahlErsatzOderHalbeFracht
  | befrachterNurErsatzgueter
  | volleFrachtFuerBetroffenenTeil
  /-- Die §§ 617 und 618 über den Verlust von Gütern (§ 636 Abs 4). -/
  | nach617
  | keinRuecktritt
  /-- Nach dem Antritt, unerhebliches oder unsicheres Hindernis: offen, ob die Schwelle des § 629 Abs 1 Z 1 Satz 2 auch hier gilt. -/
  | offenLesartErheblichkeit
  | unveraendert
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- Die Folge, wenn das ganze Schiff oder die ganze Ladung betroffen ist (§§ 628 bis 630, 633, 634, 641 Abs 1 Z 1). Verlustereignisse setzen einen Zufall voraus. -/
def schicksalGanz (e : Ereignis) (nachAntritt : Bool) (g : Vertragsgegenstand) (zufall : Wertung) : Folge :=
  let verlust (vor nach : Folge) : Folge :=
    match zufall with
    | .ja => if nachAntritt then nach else vor
    | .nein => .nichtGeregelt
    | .offen => .offen
  match e with
  | .schiffVerloren => verlust .ausserKraft .endetMitDistanzfracht
  | .gueterVerlorenSpeziell => verlust .ausserKraft .endetOhneFrachtSoweitNicht618
  | .gueterVerlorenNichtSpeziell anBord ersatz =>
    let vor : Folge :=
      match anBord, ersatz with
      | .ja, .ja => .unveraendert
      | .ja, .nein => .ausserKraft
      | .ja, .offen => .offen
      | .nein, _ => .nichtGeregelt
      | .offen, _ => .offen
    verlust vor .endetOhneFrachtSoweitNicht618
  | .verfuegungVonHoherHand dauer =>
    if g ≠ .schiffImGanzen then .ruecktrittBeider
    else
      match nachAntritt, dauer with
      | false, .ja => .ruecktrittBeider
      | false, .nein => .keinRuecktritt
      | false, .offen => .offen
      | true, .ja => .ruecktrittBeiderNachWartefrist
      | true, _ => .offenLesartErheblichkeit
  | .krieg unfrei =>
    match unfrei with
    | .ja => .ruecktrittBeider
    | .nein => .keinRuecktritt
    | .offen => .offen

/-- **§§ 628 bis 641: Was aus dem Frachtvertrag wird.** Ist nur ein Teil der Ladung betroffen (`nurEinTeil`), gilt vor dem Antritt § 636 Abs 1: Hätte das Ereignis bei Betroffenheit der ganzen Ladung den Vertrag aufgelöst oder zum Rücktritt berechtigt, hat beim Vertrag über das ganze Schiff der Befrachter die Wahl zwischen Ersatzgütern und Rücktritt gegen halbe Fracht, sonst nur Ersatzgüter (§ 641 Abs 1 Z 2). Nach dem Antritt gilt bei Güterverlust §§ 617, 618 (§ 636 Abs 4), bei hoheitlicher Verfügung oder Krieg die volle Fracht (§ 636 Abs 3). Der Verlust des Schiffes trifft nie nur einen Teil (‚nicht geregelt‘).
    @key p628/abs1/satz1, p628/abs1/z1, p628/abs1/z2, p628/abs1/z3, p629/abs1/satz1, p629/abs1/z1/satz1, p629/abs1/z1/satz2, p629/abs1/z2, p630/abs1/satz1, p633/t1, p634/abs1, p636/abs1/satz1, p636/abs3, p636/abs4, p641/abs1/satz1, p641/abs1/z1, p641/abs1/z2 -/
def schicksal (e : Ereignis) (nachAntritt nurEinTeil : Bool) (g : Vertragsgegenstand) (zufall : Wertung) : Folge :=
  if nurEinTeil = false then schicksalGanz e nachAntritt g zufall
  else
    match e with
    | .schiffVerloren => .nichtGeregelt
    | _ =>
      if nachAntritt then
        match e with
        | .verfuegungVonHoherHand _ | .krieg _ => .volleFrachtFuerBetroffenenTeil
        | _ =>
          match zufall with
          | .ja => .nach617
          | .nein => .nichtGeregelt
          | .offen => .offen
      else
        let ganz : Ereignis :=
          match e with
          | .gueterVerlorenNichtSpeziell a _ => .gueterVerlorenNichtSpeziell a .nein
          | x => x
        match schicksalGanz ganz false g zufall with
        | .ausserKraft | .ruecktrittBeider =>
          if g = .schiffImGanzen then .befrachterWahlErsatzOderHalbeFracht else .befrachterNurErsatzgueter
        | x => x

/-! ## § 628 Abs 2 und § 636: Ersatzgüter und Fracht -/

/-- § 628 Abs 2 Satz 1: Gehen nicht speziell bezeichnete Güter noch innerhalb der Wartezeit verloren, tritt der Vertrag nicht außer Kraft, sofern der Befrachter sich unverzüglich bereit erklärt, andere Güter zu liefern, und damit noch innerhalb der Wartezeit beginnt: `ja`, wenn alle drei feststehen, `nein`, wenn eines feststehend fehlt.
    @key p628/abs2/satz1 -/
def bleibtTrotzVerlust628 (verlustInDerWartezeit unverzueglichBereit beginnInDerWartezeit : Wertung) : Wertung :=
  Wertung.und verlustInDerWartezeit (Wertung.und unverzueglichBereit beginnInDerWartezeit)

/-- §§ 628 Abs 2 Satz 2, 636 Abs 1 Satz 2: Der Befrachter trägt die Mehrkosten der Abladung der anderen Güter und, soweit durch sie die Wartezeit überschritten wird, den dem Verfrachter daraus entstehenden Schaden. Ist offen, ob die Wartezeit überschritten wird und ein Schaden geltend gemacht ist, gibt es keinen Betrag.
    @key p628/abs2/satz2, p636/abs1/satz2 -/
def lastDerErsatzabladungCent (mehrkostenCent schadenCent : Nat) (wartezeitUeberschritten : Wertung) : Option Nat :=
  match wartezeitUeberschritten with
  | .ja => some (mehrkostenCent + schadenCent)
  | .nein => some mehrkostenCent
  | .offen => if schadenCent = 0 then some mehrkostenCent else none

/-- § 636 Abs 1 Satz 1 (mit § 562): Der Befrachter darf statt der vertragsmäßigen Güter andere abladen, sofern die Lage des Verfrachters dadurch nicht erschwert wird; bei speziell bezeichneten Gütern schließt § 562 die Ersatzgüter aus, und wie sich § 636 dazu verhält, sagt der Text nicht (`offen`).
    @key p636/abs1/satz1 -/
def ersatzgueterZulaessig636 (b : Bezeichnung) (lageErschwert : Wertung) : Wertung :=
  if b = .speziell then .offen else Wertung.nicht lageErschwert

/-- Welches Recht des § 636 Abs 1 der Befrachter ausübt. -/
inductive Wahl636 where
  | keines
  | ruecktritt
  | ersatzgueter
  deriving DecidableEq, Repr

/-- § 636 Abs 1 Satz 1 und Abs 2 Satz 1: Die zu zahlende Fracht (untere und obere Grenze bei ungerader Zahl, in Cent): bei Rücktritt die Hälfte der bedungenen Fracht (wie § 580 Abs 1), macht er von keinem Recht Gebrauch, die volle Fracht; bei Ersatzgütern sagt § 636 zur Höhe nichts (kein Wert). Beim Vertrag, der nicht das ganze Schiff betrifft, kann der Befrachter nicht zurücktreten (§ 641 Abs 1 Z 2), also gibt es für den Rücktritt keinen Betrag. Die sonstigen Forderungen (§§ 580, 581) kommen hinzu und sind nicht gerechnet.
    @key p636/abs1/satz1, p636/abs2/satz1, p641/abs1/z2 -/
def frachtNach636 (wahl : Wahl636) (g : Vertragsgegenstand) (bedungeneFrachtCent : Nat) : Option (Nat × Nat) :=
  match wahl with
  | .keines => some (bedungeneFrachtCent, bedungeneFrachtCent)
  | .ruecktritt =>
    if g = .schiffImGanzen then some (AustrianLawLean.UGB.WartezeitRuecktrittFautfracht.fautfrachtHaelfte bedungeneFrachtCent .einfach) else none
  | .ersatzgueter => none

/-- § 636 Abs 2 Satz 2: Den durch Krieg, Ein- oder Ausfuhrverbot oder eine andere Verfügung von hoher Hand unfrei gewordenen Teil der Ladung muss der Befrachter jedenfalls aus dem Schiff herausnehmen (`ja`); sonst sagt der Satz nichts (`offen`).
    @key p636/abs2/satz2 -/
def herausnahmeGeboten636 (unfreiDurchKriegOderHoheHand : Wertung) : Wertung := nurJa unfreiDurchKriegOderHoheHand

/-- § 633: Ob nach dem Antritt der Reise für durch Zufall verlorene Güter Fracht zu zahlen ist: nur, soweit § 618 das Gegenteil bestimmt (natürliche Beschaffenheit, unterwegs gestorbene Tiere), sonst weder ganz noch teilweise (`nein`).
    @key p633/t1 -/
def frachtBeiVerlustNachAntritt633 (u : AustrianLawLean.UGB.AnnahmeZahlungsStattFrachtVerlust.Verlustursache) : Wertung :=
  if AustrianLawLean.UGB.AnnahmeZahlungsStattFrachtVerlust.frachtZuZahlenTrotzVerlust u = .ja then .ja else .nein

/-! ## § 634 Abs 2 bis 4: Wartefrist und Ausladung -/

/-- § 634 Abs 2: Die Wartefrist in Monaten: drei in einem europäischen, fünf in einem außereuropäischen Hafen.
    @key p634/abs2 -/
def wartefristMonate (europaeischerHafen : Bool) : Nat := if europaeischerHafen then 3 else 5

/-- § 634 Abs 3: Der Tag, von dem die Frist läuft: erfährt der Schiffer das Hindernis im Hafen, der Tag der Kunde; sonst der Tag, an dem er nach der Kenntnis zuerst einen Hafen erreicht.
    @key p634/abs3 -/
def fristbeginn634 (kundeImHafen : Bool) (tagDerKunde : Datum) (ersterHafenDanach : Option Datum) : Option Datum :=
  if kundeImHafen then some tagDerKunde else ersterHafenDanach

/-- § 634 Abs 2 und 3: Ob am Tag `tag` nach der Wartefrist wegen des Hindernisses zurückgetreten werden kann. Die Frist läuft ab `fristbeginn` (bei Kunde auf See der erste Hafen danach, `fristbeginn634`); der letzte Tag der Frist gehört noch zum Warten (`nein`; ein bloßer Zeitablauf rückt an freien Tagen nicht). Danach ja, wenn das Hindernis am Tag des Rücktritts noch besteht; ist es beseitigt oder offen, `offen` (der Text sagt nichts Ausdrückliches). Ohne Fristbeginn oder vor 2000 `offen`.
    @key p634/abs2, p634/abs3 -/
def ruecktrittNachWartefrist (fristbeginn : Option Datum) (tag : Datum) (europaeischerHafen : Bool) (hindernisBestehtNoch : Wertung) : Wertung :=
  match fristbeginn with
  | none => .offen
  | some k =>
    if k.jahr < 2000 ∨ tag.jahr < 2000 then .offen
    else if Datum.lt (Datum.plusMonate k (wartefristMonate europaeischerHafen)) tag then nurJa hindernisBestehtNoch
    else .nein

/-- Wo das Schiff nach dem Rücktritt entladen wird (§ 634 Abs 4). -/
inductive Ausladehafen where
  | vereinbarter
  | hafenBeiErklaerungDesRuecktritts
  deriving DecidableEq, Repr

/-- § 634 Abs 4: Die Ausladung erfolgt mangels einer anderweitigen Vereinbarung in dem Hafen, in dem sich das Schiff zur Zeit der Rücktrittserklärung befindet.
    @key p634/abs4 -/
def ausladehafen634 (anderweitigVereinbart : Wertung) : Option Ausladehafen :=
  match anderweitigVereinbart with
  | .ja => some .vereinbarter
  | .nein => some .hafenBeiErklaerungDesRuecktritts
  | .offen => none

/-! ## Sätze -/

/-- **Befund (§§ 628, 630, 633):** Bei feststehendem Zufall tritt der Vertrag vor dem Antritt außer Kraft bei Schiffsverlust und Verlust der speziell bezeichneten Güter; nach dem Antritt endet er mit Distanzfracht (Schiff) oder ohne Fracht, sofern § 618 nichts anderes bestimmt (Güter), gleich welcher Vertragsgegenstand. -/
theorem schicksal_628_gdw (g : Vertragsgegenstand) :
    schicksal .schiffVerloren false false g .ja = .ausserKraft ∧ schicksal .schiffVerloren true false g .ja = .endetMitDistanzfracht ∧
    schicksal .gueterVerlorenSpeziell false false g .ja = .ausserKraft ∧ schicksal .gueterVerlorenSpeziell true false g .ja = .endetOhneFrachtSoweitNicht618 ∧
    schicksal .schiffVerloren false false g .nein = .nichtGeregelt ∧ schicksal .schiffVerloren true false g .offen = .offen := by
  cases g <;> decide

theorem schicksal_beispiele :
    schicksal (.gueterVerlorenNichtSpeziell .ja .nein) false false .schiffImGanzen .ja = .ausserKraft ∧
    schicksal (.gueterVerlorenNichtSpeziell .ja .ja) false false .schiffImGanzen .ja = .unveraendert ∧
    schicksal (.gueterVerlorenNichtSpeziell .ja .offen) false false .stueckgueter .ja = .offen ∧
    schicksal (.gueterVerlorenNichtSpeziell .nein .nein) false false .stueckgueter .ja = .nichtGeregelt ∧
    schicksal (.gueterVerlorenNichtSpeziell .offen .nein) false false .stueckgueter .ja = .offen ∧
    schicksal (.gueterVerlorenNichtSpeziell .nein .nein) true false .stueckgueter .ja = .endetOhneFrachtSoweitNicht618 ∧
    bleibtTrotzVerlust628 .ja .ja .ja = .ja ∧ bleibtTrotzVerlust628 .nein .ja .ja = .nein ∧ bleibtTrotzVerlust628 .ja .nein .ja = .nein ∧
    bleibtTrotzVerlust628 .ja .ja .nein = .nein ∧ bleibtTrotzVerlust628 .ja .offen .ja = .offen ∧
    lastDerErsatzabladungCent 100 40 .ja = some 140 ∧ lastDerErsatzabladungCent 100 40 .nein = some 100 ∧
    lastDerErsatzabladungCent 100 40 .offen = none ∧ lastDerErsatzabladungCent 100 0 .offen = some 100 := by decide

theorem hoheHand_beispiele :
    schicksal (.verfuegungVonHoherHand .ja) false false .schiffImGanzen .offen = .ruecktrittBeider ∧
    schicksal (.verfuegungVonHoherHand .ja) true false .schiffImGanzen .offen = .ruecktrittBeiderNachWartefrist ∧
    schicksal (.verfuegungVonHoherHand .nein) false false .schiffImGanzen .ja = .keinRuecktritt ∧
    schicksal (.verfuegungVonHoherHand .nein) true false .schiffImGanzen .ja = .offenLesartErheblichkeit ∧
    schicksal (.verfuegungVonHoherHand .offen) true false .schiffImGanzen .ja = .offenLesartErheblichkeit ∧
    schicksal (.verfuegungVonHoherHand .offen) false false .schiffImGanzen .ja = .offen ∧
    schicksal (.verfuegungVonHoherHand .nein) false false .stueckgueter .ja = .ruecktrittBeider ∧
    schicksal (.verfuegungVonHoherHand .nein) true false .verhaeltnismaessigerTeil .ja = .ruecktrittBeider ∧
    schicksal (.verfuegungVonHoherHand .offen) true false .bestimmtBezeichneterRaum .ja = .ruecktrittBeider ∧
    schicksal (.krieg .ja) false false .schiffImGanzen .offen = .ruecktrittBeider ∧ schicksal (.krieg .ja) true false .schiffImGanzen .offen = .ruecktrittBeider ∧
    schicksal (.krieg .nein) true false .stueckgueter .ja = .keinRuecktritt ∧ schicksal (.krieg .offen) false false .stueckgueter .ja = .offen := by decide

theorem zufall_teilladung_beispiele :
    schicksal .gueterVerlorenSpeziell false true .schiffImGanzen .ja = .befrachterWahlErsatzOderHalbeFracht ∧
    schicksal .gueterVerlorenSpeziell false true .stueckgueter .ja = .befrachterNurErsatzgueter ∧
    schicksal (.gueterVerlorenNichtSpeziell .ja .ja) false true .schiffImGanzen .ja = .befrachterWahlErsatzOderHalbeFracht ∧
    schicksal (.gueterVerlorenNichtSpeziell .nein .ja) false true .schiffImGanzen .ja = .nichtGeregelt ∧
    schicksal (.verfuegungVonHoherHand .ja) false true .schiffImGanzen .ja = .befrachterWahlErsatzOderHalbeFracht ∧
    schicksal (.verfuegungVonHoherHand .nein) false true .schiffImGanzen .ja = .keinRuecktritt ∧
    schicksal (.verfuegungVonHoherHand .nein) false true .bestimmtBezeichneterRaum .ja = .befrachterNurErsatzgueter ∧
    schicksal (.krieg .ja) false true .stueckgueter .offen = .befrachterNurErsatzgueter ∧
    schicksal (.verfuegungVonHoherHand .ja) true true .schiffImGanzen .offen = .volleFrachtFuerBetroffenenTeil ∧
    schicksal (.krieg .ja) true true .stueckgueter .ja = .volleFrachtFuerBetroffenenTeil ∧
    schicksal .gueterVerlorenSpeziell true true .schiffImGanzen .ja = .nach617 ∧
    schicksal .gueterVerlorenSpeziell true true .schiffImGanzen .nein = .nichtGeregelt ∧
    schicksal .gueterVerlorenSpeziell true true .schiffImGanzen .offen = .offen ∧
    schicksal .schiffVerloren false true .schiffImGanzen .ja = .nichtGeregelt ∧
    ersatzgueterZulaessig636 .nachArtOderGattung .nein = .ja ∧ ersatzgueterZulaessig636 .nachArtOderGattung .ja = .nein ∧
    ersatzgueterZulaessig636 .speziell .nein = .offen ∧
    frachtNach636 .ruecktritt .schiffImGanzen 1001 = some (500, 501) ∧ frachtNach636 .ruecktritt .stueckgueter 1001 = none ∧
    frachtNach636 .ruecktritt .verhaeltnismaessigerTeil 1001 = none ∧ frachtNach636 .ruecktritt .bestimmtBezeichneterRaum 1001 = none ∧
    frachtNach636 .keines .stueckgueter 1001 = some (1001, 1001) ∧ frachtNach636 .ersatzgueter .schiffImGanzen 1001 = none ∧
    herausnahmeGeboten636 .ja = .ja ∧ herausnahmeGeboten636 .nein = .offen := by decide

/-- **Befund (§§ 636, 641 Abs 1 Z 2):** Wo der Befrachter vor dem Antritt nur Ersatzgüter liefern darf, gibt es auch keine halbe Fracht aus Rücktritt. -/
theorem kein_ruecktritt_keine_halbe_fracht (e : Ereignis) (g : Vertragsgegenstand) (z : Wertung) (f : Nat)
    (h : schicksal e false true g z = .befrachterNurErsatzgueter) : frachtNach636 .ruecktritt g f = none := by
  have hs : ∀ (e : Ereignis) (z : Wertung), schicksal e false true .schiffImGanzen z ≠ .befrachterNurErsatzgueter := by
    intro e z
    rcases e with _ | _ | ⟨a, b⟩ | d | u
    · cases z <;> decide
    · cases z <;> decide
    · cases a <;> cases b <;> cases z <;> decide
    · cases d <;> cases z <;> decide
    · cases u <;> cases z <;> decide
  cases g
  · exact absurd h (hs e z)
  all_goals rfl

theorem fracht_633_beispiele :
    frachtBeiVerlustNachAntritt633 .natuerlicheBeschaffenheit = .ja ∧ frachtBeiVerlustNachAntritt633 .tierUnterwegsGestorben = .ja ∧
    frachtBeiVerlustNachAntritt633 .unfall = .nein ∧ frachtBeiVerlustNachAntritt633 .sonstige = .nein := by decide

theorem wartefrist_634_beispiele :
    wartefristMonate true = 3 ∧ wartefristMonate false = 5 ∧
    ruecktrittNachWartefrist (some ⟨2026, 1, 10⟩) ⟨2026, 4, 10⟩ true .ja = .nein ∧
    ruecktrittNachWartefrist (some ⟨2026, 1, 10⟩) ⟨2026, 4, 11⟩ true .ja = .ja ∧
    ruecktrittNachWartefrist (some ⟨2026, 1, 10⟩) ⟨2026, 4, 11⟩ true .nein = .offen ∧
    ruecktrittNachWartefrist (some ⟨2026, 1, 10⟩) ⟨2026, 4, 11⟩ true .offen = .offen ∧
    ruecktrittNachWartefrist (some ⟨2026, 1, 10⟩) ⟨2026, 4, 10⟩ true .nein = .nein ∧
    ruecktrittNachWartefrist (some ⟨2026, 1, 10⟩) ⟨2026, 4, 11⟩ false .ja = .nein ∧
    ruecktrittNachWartefrist (some ⟨2026, 1, 10⟩) ⟨2026, 6, 11⟩ false .ja = .ja ∧
    ruecktrittNachWartefrist (some ⟨2026, 11, 30⟩) ⟨2027, 2, 28⟩ true .ja = .nein ∧
    ruecktrittNachWartefrist (some ⟨2026, 11, 30⟩) ⟨2027, 3, 1⟩ true .ja = .ja ∧
    ruecktrittNachWartefrist none ⟨2026, 4, 11⟩ true .ja = .offen ∧ ruecktrittNachWartefrist (some ⟨1999, 1, 10⟩) ⟨2026, 4, 11⟩ true .ja = .offen ∧
    ruecktrittNachWartefrist (some ⟨2000, 1, 10⟩) ⟨2000, 6, 11⟩ true .ja = .ja ∧
    ruecktrittNachWartefrist (some ⟨2026, 1, 10⟩) ⟨1999, 6, 11⟩ true .ja = .offen ∧
    fristbeginn634 true ⟨2026, 1, 10⟩ (some ⟨2026, 2, 1⟩) = some ⟨2026, 1, 10⟩ ∧
    fristbeginn634 false ⟨2026, 1, 10⟩ (some ⟨2026, 2, 1⟩) = some ⟨2026, 2, 1⟩ ∧ fristbeginn634 false ⟨2026, 1, 10⟩ none = none ∧
    ausladehafen634 .ja = some .vereinbarter ∧ ausladehafen634 .nein = some .hafenBeiErklaerungDesRuecktritts ∧ ausladehafen634 .offen = none := by decide +kernel

end AustrianLawLean.UGB.FrachtvertragZufall

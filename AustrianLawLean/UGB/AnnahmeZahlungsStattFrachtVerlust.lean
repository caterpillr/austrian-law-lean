import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz

/-!
# Seehandel: Annahme an Zahlungs Statt, Fracht bei Verlust, übliche Fracht und maßgebende Menge (§§ 616 bis 620 UGB)

Fassung: RIS, geltende Fassung vom 18. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 616 (`NOR12022150`), § 617 (`NOR12022151`), § 618 (`NOR12022152`), § 619 (`NOR12022153`), § 620 (`NOR12022154`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘, im Anschluss an Besichtigung, Anzeige, Jahresfrist, Kosten und Frachtzahlung (§§ 610 bis 615, Modul zu Besichtigung, Anzeige und Frachtzahlung); Inkrafttreten laut RIS: 1. 3. 1939. **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung (RIS, 18. 12. 2026):** Der RIS-Text der §§ 616 bis 620 trägt keinen Aufhebungs- und keinen Derogationsvermerk. Zur Geltung des Fünften Buches insgesamt gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10, §§ 474 bis 480) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen), kein authentischer Text, Vermerke ‚aufgehoben‘ nur bei § 474 und ‚derogiert‘ bei § 521 und § 566 Abs 2. Das Modell rechnet nach dem RIS-Text. Modelliert ist: das Recht, ausgelaufene Behältnisse an Zahlungs Statt zu überlassen, und dessen Umfang (§ 616), die Fracht bei Verlust durch Unfall und der verhältnismäßige Abzug bei Bausch und Bogen (§ 617), die Fracht trotz fehlender Ablieferung bei natürlichem Verlust (§ 618 Abs 1), die übliche Fracht ohne Abrede und die Fracht für Mehrmengen (§ 619) und die im Zweifel maßgebende Menge (§ 620). Wo der Text schweigt, ist das Ergebnis `offen` oder `none`, nie ‚nein‘; ‚nein‘ steht nur, wo der Text es bestimmt oder eine notwendige Bedingung feststehend fehlt.

Zitate:
* **§ 616 UGB:**
  * § 616 Abs 1: „Der Verfrachter ist nicht verpflichtet, die Güter, mögen sie verdorben oder beschädigt sein oder nicht, für die Fracht an Zahlung Statt anzunehmen.“
  * § 616 Abs 2: „Sind jedoch Behältnisse, die mit flüssigen Waren angefüllt waren, während der Reise ganz oder zum größeren Teile ausgelaufen, so können sie dem Verfrachter für die Fracht und seine übrigen Forderungen (§ 614) an Zahlung Statt überlassen werden.“
  * § 616 Abs 3 Satz 1: „Durch die Vereinbarung, daß der Verfrachter nicht für Leckage haftet, oder durch die Klausel: „frei von Leckage“ wird dieses Recht nicht ausgeschlossen.“
  * § 616 Abs 3 Satz 2: „Das Recht erlischt, sobald die Behältnisse in den Gewahrsam des Abnehmers gelangt sind.“
  * § 616 Abs 4: „Ist die Fracht in Bausch und Bogen bedungen und sind nur einige Behältnisse ganz oder zum größeren Teile ausgelaufen, so können diese für einen verhältnismäßigen Teil der Fracht und der übrigen Forderungen des Verfrachters an Zahlung Statt überlassen werden.“
* **§ 617 UGB:**
  * § 617 Abs 1: „Für Güter, die durch irgendeinen Unfall verlorengegangen sind, ist keine Fracht zu bezahlen und die etwa vorausbezahlte zu erstatten, sofern nicht das Gegenteil bedungen ist.“
  * § 617 Abs 2 Satz 1: „Diese Vorschrift kommt auch zur Anwendung, wenn das Schiff im ganzen oder ein verhältnismäßiger oder ein bestimmt bezeichneter Raum des Schiffes verfrachtet ist.“
  * § 617 Abs 2 Satz 2: „Sofern in einem solchen Falle das Frachtgeld in Bausch und Bogen bedungen ist, berechtigt der Verlust eines Teiles der Güter zu einem verhältnismäßigen Abzuge von der Fracht.“
* **§ 618 UGB:**
  * § 618 Abs 1: „Ungeachtet der nicht erfolgten Ablieferung ist die Fracht zu zahlen für Güter, deren Verlust infolge ihrer natürlichen Beschaffenheit, namentlich durch inneren Verderb, Schwinden, gewöhnliche Leckage, eingetreten ist, sowie für Tiere, die unterwegs gestorben sind.“
  * § 618 Abs 2: „Inwieweit die Fracht für Güter zu ersetzen ist, die in Fällen der großen Haverei aufgeopfert worden sind, wird durch die Vorschriften über die große Haverei bestimmt.“
* **§ 619 UGB:**
  * § 619 Abs 1: „Für Güter, die ohne Abrede über die Höhe der Fracht zur Beförderung übernommen sind, ist die am Abladungsorte zur Abladungszeit übliche Fracht zu zahlen.“
  * § 619 Abs 2: „Für Güter, die über das mit dem Befrachter vereinbarte Maß hinaus zur Beförderung übernommen sind, ist die Fracht nach dem Verhältnisse der bedungenen Fracht zu zahlen.“
* **§ 620 UGB:**
  * § 620: „Ist die Fracht nach Maß, Gewicht oder Menge der Güter bedungen, so ist im Zweifel anzunehmen, daß Maß, Gewicht oder Menge der abgelieferten und nicht der eingelieferten Güter für die Höhe der Fracht entscheiden soll.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 616, § 617, § 618, § 619 und § 620 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §616“ bis „UGB §620“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 616 Abs 2 sagt, die Behältnisse ‚können … überlassen werden‘, aber nicht, wer sie überlassen kann (Befrachter oder Empfänger); das Modell gibt nur das Bestehen des Rechts. ‚Ganz oder zum größeren Teile‘ ausgelaufen ist eine Angabe der Eingabe (`Auslauf`); wo die Grenze des ‚größeren Teils‘ liegt, sagt der Text nicht. Abs 3 Satz 1 nennt zwei Arten von Abreden (Vereinbarung, dass der Verfrachter nicht für Leckage haftet, und die Klausel ‚frei von Leckage‘); das Modell nimmt beide als unerheblich für das Recht (`ueberlassung_616_gdw`). Der Maßstab des ‚verhältnismäßigen Teils‘ in Abs 4 (Zahl, Maß, Wert) wird nicht gesagt; das Modell gibt nur den Umfang der Überlassung (verhältnismäßiger Teil) und rechnet keinen Betrag.
* § 617 Abs 1 nennt ‚irgendeinen Unfall‘, ohne ihn zu bestimmen; das Modell nimmt ‚Verlust durch Unfall‘ als Wertung. Ist das Gegenteil bedungen, so entfällt die Fracht nach der Regel nicht (das Modell gibt `nein`, `unfall_617_gdw`); was dann gilt (Fracht wie vereinbart), sagt der Text nicht. Der ‚verhältnismäßige Abzug‘ in Abs 2 Satz 2 hat im Text keinen Maßstab (Menge, Gewicht, Raum oder Wert der verlorenen Güter); das Modell legt keinen fest: `abzugCent617` nimmt das Verhältnis vom Aufrufer, ein Beispiel zeigt, dass verschiedene Maßstäbe verschiedene Beträge ergeben, und es rundet auf ganze Cent ab (Annahme: der Text sagt zur Rundung nichts). Satz 2 knüpft mit ‚in einem solchen Falle‘ an Abs 1 und damit an den Verlust durch Unfall an; `abzugVerhaeltnismaessig` verlangt ihn als Bedingung. Die Anwendung auf Schiff im ganzen, Teil und Raum folgt aus Abs 2 Satz 1; der Wortlaut des Abs 1 nennt ‚Güter‘ ohne Einschränkung, so dass die Regel auch für Stückgüter gilt (`anwendbar_617_alle_gegenstaende`).
* § 618 Abs 1 nennt ‚namentlich‘ innerer Verderb, Schwinden und gewöhnliche Leckage; die Aufzählung ist nicht abschließend, das Modell nimmt jede ‚natürliche Beschaffenheit‘ als Ursache der Eingabe. Der Text schränkt die Fracht auch bei gestorbenen Tieren nicht nach Verschulden ein; das Modell gibt keine Einschränkung. **Verhältnis zu § 617:** Bei natürlicher Beschaffenheit ist ein Verlust durch Unfall im Sinne des § 617 nicht gegeben (Modell: `nein`). Ein Tier kann aber auch durch einen Unfall (etwa Schiffbruch) sterben; dann stünden § 617 Abs 1 und § 618 Abs 1 nebeneinander, und der Text sagt nicht, welche Vorschrift vorgeht; das Modell gibt dort `offen` (`abgrenzung_617_618`). § 618 Abs 2 verweist auf die Vorschriften über die große Haverei (nicht modelliert).
* § 619 Abs 1 lässt die ‚übliche Fracht‘ am Abladungsorte zur Abladungszeit gelten; deren Höhe ist eine Eingabe. Abs 2 sagt, die Fracht sei ‚nach dem Verhältnisse der bedungenen Fracht‘ zu zahlen; **Lesart des Modells:** Mehrfracht = bedungene Fracht mal Mehrmenge durch vereinbartes Maß (`mehrfracht`), und zwar in der Einheit des vereinbarten Maßes, die der Aufrufer für beide Mengen verwendet (Raum, Gewicht oder Menge; eine andere Einheit kann einen anderen Betrag geben, wie das Beispiel zeigt); abgerundet auf ganze Cent (Annahme: zur Rundung sagt der Text nichts); bei vereinbartem Maß null ist das Verhältnis nicht bestimmt (`none`).
* § 620 sagt ‚im Zweifel‘ und nicht, wann ein Zweifel besteht; das Modell gibt die abgelieferten Güter als maßgebend (`some`), wenn die Fracht nach Maß, Gewicht oder Menge bedungen ist und eine abweichende Vereinbarung feststehend fehlt, sonst nichts (`none`); die eingelieferten Güter nennt das Modell nie (eine abweichende Vereinbarung, die sie maßgebend macht, bleibt möglich, dann sagt § 620 nichts).

## Befunde

* **Annahme an Zahlungs Statt (`ueberlassung_616_gdw`, `umfang_616_gdw`):** Der Verfrachter ist nicht verpflichtet, Güter an Zahlungs Statt anzunehmen, gleichgültig ob verdorben oder nicht; ausgelaufene Behältnisse mit flüssigen Waren können (ganz oder größerenteils ausgelaufen, während der Reise) überlassen werden, unabhängig von einer Leckageklausel, bis sie in den Gewahrsam des Abnehmers gelangen; bei Fracht in Bausch und Bogen und nur einigen ausgelaufenen Behältnissen für einen verhältnismäßigen Teil.
* **Fracht bei Verlust (`unfall_617_gdw`, `abzug_617_gdw`, `abgrenzung_617_618`):** Für durch Unfall verlorene Güter entfällt die Fracht und die vorausbezahlte ist zu erstatten, sofern nicht das Gegenteil bedungen ist; bei Fracht in Bausch und Bogen berechtigt der Verlust eines Teils durch Unfall zum verhältnismäßigen Abzug (der Maßstab ist Eingabe, abgerundet auf ganze Cent); bei natürlichem Verlust ist dagegen die Fracht zu zahlen (§ 618), und bei natürlicher Beschaffenheit kommt nie ‚Fracht entfällt‘ heraus; bei gestorbenen Tieren bleibt das Verhältnis der beiden Vorschriften offen.
* **Fracht trotz fehlender Ablieferung (`natuerlich_618_gdw`):** Die Fracht ist zu zahlen für Güter, die durch natürliche Beschaffenheit verloren gingen, und für Tiere, die unterwegs gestorben sind.
* **Höhe der Fracht (`uebliche_619_gdw`, `mehrfracht_619_gdw`, `menge_620_gdw`):** Ohne Abrede gilt die übliche Fracht; die Mehrmenge wird im Verhältnis der bedungenen Fracht bezahlt; im Zweifel entscheidet die abgelieferte Menge.

**Annahmen:**
* Beträge in ganzen Cent; ein Betrag ist nur dann bekannt, wenn alle Eingaben dafür angegeben sind (`none` sonst, nie null). Tatsachen (Gutart, Vertragsgegenstand, Menge) sind Pflichteingaben ohne Voreinstellung; ungewisse Tatsachen und unbestimmte Rechtsbegriffe (Unfall, Reise, Gewahrsam, Vereinbarung) sind Wertungen, ebenfalls Pflichteingaben ohne Vorgabewert (der Aufrufer übergibt `.offen`, wo nichts feststeht).
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; zur Geltung des Fünften Buches siehe den Absatz ‚Geltung‘ im Kopf.

## Nicht modelliert

* @nicht-modelliert p618/abs2: reiner Verweis auf die Vorschriften über die große Haverei (keine eigene Rechenregel); diese Vorschriften sind nicht gelesen und nicht Gegenstand dieses Moduls, der Verweis wird nachgetragen, sobald sie erfasst sind.
* Die Höhe der Fracht im Einzelnen, die Höhe der übrigen Forderungen des Verfrachters (§ 614) und die Verwertung überlassener Behältnisse.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 616 bis 620 UGB (Seehandel, Frachtgeschäft: Annahme an Zahlungs Statt und Überlassung ausgelaufener Behältnisse, Fracht bei Verlust durch Unfall und bei natürlichem Verlust, übliche Fracht und Mehrfracht, maßgebende Menge) | `ueberlassung_616_gdw`, `umfang_616_gdw`, `unfall_617_gdw`, `abzug_617_gdw`, `natuerlich_618_gdw`, `uebliche_619_gdw`, `mehrfracht_619_gdw`, `menge_620_gdw`

namespace AustrianLawLean.UGB.AnnahmeZahlungsStattFrachtVerlust

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Schiffer (nurJa)
open AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz (Vertragsgegenstand)

/-! ## § 616: Annahme an Zahlungs Statt -/

/-- Die Art der Güter (§ 616 Abs 2: Behältnisse, die mit flüssigen Waren angefüllt waren; § 616 Abs 1: alle übrigen Güter). -/
inductive Gutart where
  | fluessigeWarenInBehaeltnissen
  | sonstigeGueter
  deriving DecidableEq, Repr

/-- Wie weit die Behältnisse ausgelaufen sind (§ 616 Abs 2: ganz oder zum größeren Teile). -/
inductive Auslauf where
  | ganz
  | groessererTeil
  | kleinererTeil
  | nichtAusgelaufen
  deriving DecidableEq, Repr

/-- § 616 Abs 2 (und Abs 4, soweit Behältnisse betroffen): Das Recht, Behältnisse, die mit flüssigen Waren angefüllt waren, dem Verfrachter für die Fracht und seine übrigen Forderungen (§ 614) an Zahlungs Statt zu überlassen, entsteht, wenn sie während der Reise ganz oder zum größeren Teile ausgelaufen sind: Es entsteht (`ja`), wenn Gutart, Auslauf und Reise feststehen; es entsteht nicht (`nein`), wenn eine dieser Bedingungen feststehend fehlt; sonst `offen`.
    @key p616/abs2 -/
def ueberlassungsrechtEntstanden (g : Gutart) (a : Auslauf) (waehrendDerReise : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (g = .fluessigeWarenInBehaeltnissen ∧ (a = .ganz ∨ a = .groessererTeil)))) waehrendDerReise

/-- § 616 Abs 3: Durch die Vereinbarung, dass der Verfrachter nicht für Leckage haftet, oder durch die Klausel ‚frei von Leckage‘ wird dieses Recht nicht ausgeschlossen (Satz 1: die Vereinbarung ist ohne Einfluss); das Recht erlischt, sobald die Behältnisse in den Gewahrsam des Abnehmers gelangt sind (Satz 2): Das Recht besteht (`ja`), wenn es entstanden ist und die Behältnisse nicht in den Gewahrsam des Abnehmers gelangt sind; es besteht nicht (`nein`), wenn es nicht entstanden ist oder sie in den Gewahrsam gelangt sind; sonst `offen`.
    @key p616/abs3/satz1, p616/abs3/satz2 -/
def ueberlassungsrechtBesteht (g : Gutart) (a : Auslauf) (waehrendDerReise : Wertung) (_leckageVereinbarungOderKlausel : Bool) (inGewahrsamDesAbnehmers : Wertung) : Wertung :=
  Wertung.und (ueberlassungsrechtEntstanden g a waehrendDerReise) (Wertung.nicht inGewahrsamDesAbnehmers)

/-- § 616 Abs 1: Der Verfrachter ist nicht verpflichtet, die Güter, mögen sie verdorben oder beschädigt sein oder nicht, für die Fracht an Zahlungs Statt anzunehmen: Er ist nicht verpflichtet (`ja`), wenn das Überlassungsrecht der Abs 2 bis 4 feststehend nicht besteht; er ist verpflichtet (`nein`), wenn es besteht; sonst `offen`. Der Zustand der Güter (verdorben oder nicht) ist ohne Einfluss.
    @key p616/abs1 -/
def verfrachterNichtZurAnnahmeVerpflichtet (g : Gutart) (a : Auslauf) (waehrendDerReise : Wertung) (leckageVereinbarungOderKlausel : Bool)
    (inGewahrsamDesAbnehmers : Wertung) (_verdorbenOderBeschaedigt : Wertung) : Wertung :=
  Wertung.nicht (ueberlassungsrechtBesteht g a waehrendDerReise leckageVereinbarungOderKlausel inGewahrsamDesAbnehmers)

/-- Der Umfang der Überlassung (§ 616 Abs 2 und 4): für die Fracht und die übrigen Forderungen, oder nur für einen verhältnismäßigen Teil davon. -/
inductive Umfang where
  | frachtUndForderungen
  | verhaeltnismaessigerTeil
  deriving DecidableEq, Repr

/-- § 616 Abs 4: Ist die Fracht in Bausch und Bogen bedungen und sind nur einige Behältnisse ganz oder zum größeren Teile ausgelaufen, so können diese für einen verhältnismäßigen Teil der Fracht und der übrigen Forderungen des Verfrachters an Zahlungs Statt überlassen werden; sonst gilt Abs 2 (für die Fracht und die übrigen Forderungen).
    @key p616/abs4 -/
def umfangDerUeberlassung (frachtInBauschUndBogen nurEinigeBehaeltnisseAusgelaufen : Bool) : Umfang :=
  if frachtInBauschUndBogen = true ∧ nurEinigeBehaeltnisseAusgelaufen = true then .verhaeltnismaessigerTeil else .frachtUndForderungen

/-- **Befund (§ 616 Abs 2 und 3):** Das Recht entsteht genau bei flüssigen Waren in Behältnissen, ganz oder zum größeren Teil ausgelaufen und während der Reise, und besteht genau bis zum Gewahrsam des Abnehmers; die Vereinbarung über die Haftung für Leckage ist ohne Einfluss (`rfl`); der Zustand der Güter ist für die Verpflichtung des Verfrachters ohne Einfluss; die Verpflichtung ist genau das Gegenteil des Rechts. -/
theorem ueberlassung_616_gdw (g : Gutart) (a : Auslauf) (r l gw v : Wertung) (b b' : Bool) :
    (ueberlassungsrechtEntstanden g a r = .ja ↔ g = .fluessigeWarenInBehaeltnissen ∧ (a = .ganz ∨ a = .groessererTeil) ∧ r = .ja) ∧
    (ueberlassungsrechtBesteht g a r b gw = .ja ↔ ueberlassungsrechtEntstanden g a r = .ja ∧ gw = .nein) ∧
    (gw = .ja → ueberlassungsrechtBesteht g a r b gw = .nein) ∧
    ueberlassungsrechtBesteht g a r b gw = ueberlassungsrechtBesteht g a r b' gw ∧
    verfrachterNichtZurAnnahmeVerpflichtet g a r b gw v = verfrachterNichtZurAnnahmeVerpflichtet g a r b gw l ∧
    verfrachterNichtZurAnnahmeVerpflichtet g a r b gw v = Wertung.nicht (ueberlassungsrechtBesteht g a r b gw) := by
  refine ⟨?_, ?_, fun h => ?_, rfl, rfl, rfl⟩
  · cases g <;> cases a <;> cases r <;> simp [ueberlassungsrechtEntstanden, Wertung.und, Wertung.ofBool]
  · cases g <;> cases a <;> cases r <;> cases gw <;> simp [ueberlassungsrechtBesteht, ueberlassungsrechtEntstanden, Wertung.und, Wertung.nicht, Wertung.ofBool]
  · subst h
    cases g <;> cases a <;> cases r <;> simp [ueberlassungsrechtBesteht, ueberlassungsrechtEntstanden, Wertung.und, Wertung.nicht, Wertung.ofBool]

/-- **Befund (§ 616 Abs 4):** Der Umfang ist genau dann der verhältnismäßige Teil, wenn die Fracht in Bausch und Bogen bedungen ist und nur einige Behältnisse ausgelaufen sind, sonst Fracht und Forderungen. -/
theorem umfang_616_gdw (b e : Bool) :
    umfangDerUeberlassung b e = .verhaeltnismaessigerTeil ↔ b = true ∧ e = true := by
  cases b <;> cases e <;> simp [umfangDerUeberlassung]

/-! ## § 617: Fracht bei Verlust -/

/-- § 617 Abs 1 und Abs 2 Satz 1: Für Güter, die durch irgendeinen Unfall verlorengegangen sind, ist keine Fracht zu bezahlen, sofern nicht das Gegenteil bedungen ist; die Vorschrift gilt auch, wenn das Schiff im ganzen oder ein verhältnismäßiger oder bestimmt bezeichneter Raum verfrachtet ist (der Vertragsgegenstand ist ohne Einfluss). Die Fracht entfällt (`ja`), wenn der Verlust durch Unfall feststeht und das Gegenteil nicht bedungen ist; sie entfällt nicht (`nein`), wenn kein Verlust durch Unfall vorliegt oder das Gegenteil bedungen ist; sonst `offen`.
    @key p617/abs1, p617/abs2/satz1 -/
def frachtEntfaelltBeiVerlust (_g : Vertragsgegenstand) (verlorenDurchUnfall gegenteilBedungen : Wertung) : Wertung :=
  Wertung.und verlorenDurchUnfall (Wertung.nicht gegenteilBedungen)

/-- § 617 Abs 1 (zweiter Teil): … und die etwa vorausbezahlte zu erstatten: Die Erstattung ist geboten (`ja`), wenn die Fracht entfällt und Fracht vorausbezahlt ist; sie ist nicht geboten (`nein`), wenn sie nicht entfällt oder nichts vorausbezahlt ist; sonst `offen`.
    @key p617/abs1 -/
def vorausbezahlteFrachtZuErstatten (g : Vertragsgegenstand) (verlorenDurchUnfall gegenteilBedungen vorausbezahlt : Wertung) : Wertung :=
  Wertung.und (frachtEntfaelltBeiVerlust g verlorenDurchUnfall gegenteilBedungen) vorausbezahlt

/-- § 617 Abs 2 Satz 2: Sofern in einem solchen Falle (Verlust durch Unfall nach Abs 1; Schiff im ganzen, Teil oder Raum verfrachtet) das Frachtgeld in Bausch und Bogen bedungen ist, berechtigt der Verlust eines Teiles der Güter zu einem verhältnismäßigen Abzuge von der Fracht: Der Abzug ist berechtigt (`ja`), wenn Schiff, Teil oder Raum verfrachtet ist, die Fracht in Bausch und Bogen bedungen ist, ein Teil der Güter verlorenging und der Verlust durch Unfall eintrat; bei Stückgütern, anderer Frachtvereinbarung oder einem Verlust, der nicht feststehend durch Unfall eintrat (etwa natürliche Beschaffenheit, dann gilt § 618 Abs 1), gibt Satz 2 nichts (`offen`, nie `nein`).
    @key p617/abs2/satz2 -/
def abzugVerhaeltnismaessig (g : Vertragsgegenstand) (frachtInBauschUndBogen : Bool) (verlustEinesTeilsDerGueter verlorenDurchUnfall : Wertung) : Wertung :=
  match g with
  | .stueckgueter => .offen
  | _ => if frachtInBauschUndBogen then nurJa (Wertung.und verlustEinesTeilsDerGueter verlorenDurchUnfall) else .offen

/-- § 617 Abs 2 Satz 2 (Betrag in Cent): Fracht in Bausch und Bogen mal das Verhältnis des verlorenen Teils (Zähler zu Nenner). Der Text nennt keinen Maßstab des ‚verhältnismäßigen‘ Abzugs; das Verhältnis (nach Menge, Gewicht, Raum oder Wert der verlorenen Güter) gibt der Aufrufer an, `none` heißt ‚Maßstab nicht angegeben‘ (kein Betrag). Ist der Nenner null, ist das Verhältnis nicht bestimmt (`none`). Rundung: auf ganze Cent abgerundet (Annahme des Modells; der Text sagt zur Rundung nichts).
    @key p617/abs2/satz2 -/
def abzugCent617 (frachtBauschCent : Nat) (verhaeltnis : Option (Nat × Nat)) : Option Nat :=
  match verhaeltnis with
  | none => none
  | some (zaehler, nenner) => if nenner = 0 then none else some (frachtBauschCent * zaehler / nenner)

/-- **Befund (§ 617 Abs 1):** Die Fracht entfällt genau, wenn der Verlust durch Unfall feststeht und das Gegenteil nicht bedungen ist; sie entfällt nicht genau, wenn kein Unfall feststeht (‚nein‘) oder das Gegenteil bedungen ist; die Erstattung ist genau dann geboten, wenn zudem Fracht vorausbezahlt ist, und nicht geboten, wenn nichts vorausbezahlt ist. -/
theorem unfall_617_gdw (g : Vertragsgegenstand) (u c v : Wertung) :
    (frachtEntfaelltBeiVerlust g u c = .ja ↔ u = .ja ∧ c = .nein) ∧
    (frachtEntfaelltBeiVerlust g u c = .nein ↔ u = .nein ∨ c = .ja) ∧
    (vorausbezahlteFrachtZuErstatten g u c v = .ja ↔ u = .ja ∧ c = .nein ∧ v = .ja) ∧
    (v = .nein → vorausbezahlteFrachtZuErstatten g u c v = .nein) := by
  refine ⟨?_, ?_, ?_, fun h => ?_⟩
  · cases u <;> cases c <;> simp [frachtEntfaelltBeiVerlust, Wertung.und, Wertung.nicht]
  · cases u <;> cases c <;> simp [frachtEntfaelltBeiVerlust, Wertung.und, Wertung.nicht]
  · cases u <;> cases c <;> cases v <;> simp [vorausbezahlteFrachtZuErstatten, frachtEntfaelltBeiVerlust, Wertung.und, Wertung.nicht]
  · subst h
    cases u <;> cases c <;> simp [vorausbezahlteFrachtZuErstatten, frachtEntfaelltBeiVerlust, Wertung.und, Wertung.nicht]

/-- Entfaltet die Definition (`rfl`): Der Vertragsgegenstand (Schiff im ganzen, Teil, Raum oder Stückgüter) geht nicht in `frachtEntfaelltBeiVerlust` ein (§ 617 Abs 2 Satz 1, vom Text verlangte Unerheblichkeit; für Stückgüter gilt Abs 1 unmittelbar). -/
theorem anwendbar_617_alle_gegenstaende (g g' : Vertragsgegenstand) (u c : Wertung) :
    frachtEntfaelltBeiVerlust g u c = frachtEntfaelltBeiVerlust g' u c := rfl

/-- **Befund (§ 617 Abs 2 Satz 2):** Der Abzug ist genau bei Schiff, Teil oder Raum mit Fracht in Bausch und Bogen, Verlust eines Teils und Verlust durch Unfall berechtigt, sonst `offen`, nie `nein`; ohne feststehenden Unfall (etwa bei natürlicher Beschaffenheit) kommt nie `ja` heraus. Der Betrag ist null bei Verhältnis null, die volle Fracht bei Verhältnis eins, nie mehr als die Fracht bei einem Verhältnis bis eins, nicht bestimmt bei fehlendem Maßstab oder Nenner null; ein anderer Maßstab (Wert statt Menge) kann einen anderen Betrag geben (`massstab_617_619_beispiele`). -/
theorem abzug_617_gdw (g : Vertragsgegenstand) (b : Bool) (v u : Wertung) :
    (abzugVerhaeltnismaessig g b v u = .ja ↔ g ≠ .stueckgueter ∧ b = true ∧ v = .ja ∧ u = .ja) ∧ abzugVerhaeltnismaessig g b v u ≠ .nein ∧
    (u ≠ .ja → abzugVerhaeltnismaessig g b v u ≠ .ja) ∧
    (∀ f n : Nat, 0 < n → abzugCent617 f (some (0, n)) = some 0) ∧ (∀ f n : Nat, 0 < n → abzugCent617 f (some (n, n)) = some f) ∧
    (∀ f n r : Nat, 0 < n → r ≤ n → ∃ x, abzugCent617 f (some (r, n)) = some x ∧ x ≤ f) ∧ (∀ f r : Nat, abzugCent617 f (some (r, 0)) = none) ∧
    (∀ f : Nat, abzugCent617 f none = none) := by
  refine ⟨?_, ?_, fun h => ?_, fun f n hn => ?_, fun f n hn => ?_, fun f n r hn hr => ?_, fun f r => ?_, fun f => ?_⟩
  · cases g <;> cases b <;> cases v <;> cases u <;> simp [abzugVerhaeltnismaessig, nurJa, Wertung.und]
  · cases g <;> cases b <;> cases v <;> cases u <;> simp [abzugVerhaeltnismaessig, nurJa, Wertung.und]
  · cases g <;> cases b <;> cases v <;> cases u <;> simp_all [abzugVerhaeltnismaessig, nurJa, Wertung.und]
  · have h : n ≠ 0 := by omega
    simp [abzugCent617, h]
  · have h : n ≠ 0 := by omega
    simp [abzugCent617, h, Nat.mul_div_cancel f hn]
  · have h : n ≠ 0 := by omega
    refine ⟨f * r / n, by simp [abzugCent617, h], ?_⟩
    exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm n f]; exact Nat.mul_le_mul_left f hr)
  · simp [abzugCent617]
  · simp [abzugCent617]

/-! ## § 618: Fracht trotz fehlender Ablieferung -/

/-- Woran der Verlust der Güter liegt (§ 617 und § 618 Abs 1): natürliche Beschaffenheit (innerer Verderb, Schwinden, gewöhnliche Leckage), unterwegs gestorbene Tiere, ein Unfall, oder eine sonstige Ursache. -/
inductive Verlustursache where
  | natuerlicheBeschaffenheit
  | tierUnterwegsGestorben
  | unfall
  | sonstige
  deriving DecidableEq, Repr

/-- § 618 Abs 1: Ungeachtet der nicht erfolgten Ablieferung ist die Fracht zu zahlen für Güter, deren Verlust infolge ihrer natürlichen Beschaffenheit, namentlich durch inneren Verderb, Schwinden, gewöhnliche Leckage, eingetreten ist, sowie für Tiere, die unterwegs gestorben sind: Die Fracht ist zu zahlen (`ja`) bei natürlicher Beschaffenheit und bei unterwegs gestorbenen Tieren; bei Unfall und sonstiger Ursache sagt § 618 nichts (`offen`, nie `nein`).
    @key p618/abs1 -/
def frachtZuZahlenTrotzVerlust (u : Verlustursache) : Wertung :=
  match u with
  | .natuerlicheBeschaffenheit | .tierUnterwegsGestorben => .ja
  | .unfall | .sonstige => .offen

/-- Ob der Verlust ein Unfall im Sinne des § 617 Abs 1 ist: bei Unfall ‚ja‘, bei natürlicher Beschaffenheit ‚nein‘ (§ 618 Abs 1 nennt sie gesondert, sie ist kein Unfall), bei unterwegs gestorbenen Tieren und sonstiger Ursache `offen`: Ein Tier kann auch durch einen Unfall (etwa Schiffbruch) sterben, und der Text sagt nicht, ob dann § 617 Abs 1 oder § 618 Abs 1 vorgeht (Vorrang offen). -/
def istUnfall (u : Verlustursache) : Wertung :=
  match u with
  | .unfall => .ja
  | .natuerlicheBeschaffenheit => .nein
  | .tierUnterwegsGestorben | .sonstige => .offen

/-- **Befund (§ 618 Abs 1):** Die Fracht ist zu zahlen genau bei natürlicher Beschaffenheit oder unterwegs gestorbenen Tieren, sonst `offen`, nie `nein`. -/
theorem natuerlich_618_gdw (u : Verlustursache) :
    (frachtZuZahlenTrotzVerlust u = .ja ↔ u = .natuerlicheBeschaffenheit ∨ u = .tierUnterwegsGestorben) ∧ frachtZuZahlenTrotzVerlust u ≠ .nein := by
  cases u <;> simp [frachtZuZahlenTrotzVerlust]

/-- **Befund (§§ 617 und 618, Abgrenzung nach der Kodierung der Verlustursache):** Wo § 618 Abs 1 die Fracht zu zahlen gibt, steht nach § 617 nie fest, dass sie entfällt (kein `ja`); bei natürlicher Beschaffenheit entfällt sie nach § 617 nicht (`nein`); bei einem unterwegs gestorbenen Tier ist das Verhältnis der beiden Vorschriften offen (`offen`, wenn nicht das Gegenteil bedungen ist), weil das Tier auch durch einen Unfall gestorben sein kann. Das ist eine Eigenschaft der Kodierung der Verlustursache (`istUnfall`), keine Aussage des Gesetzes über den Vorrang. -/
theorem abgrenzung_617_618 (u : Verlustursache) (g : Vertragsgegenstand) (c : Wertung) :
    (frachtZuZahlenTrotzVerlust u = .ja → frachtEntfaelltBeiVerlust g (istUnfall u) c ≠ .ja) ∧
    frachtEntfaelltBeiVerlust g (istUnfall .natuerlicheBeschaffenheit) c = .nein ∧
    (c ≠ .ja → frachtEntfaelltBeiVerlust g (istUnfall .tierUnterwegsGestorben) c = .offen) := by
  refine ⟨fun h => ?_, ?_, fun h => ?_⟩
  · cases u <;> cases c <;> simp_all [frachtZuZahlenTrotzVerlust, istUnfall, frachtEntfaelltBeiVerlust, Wertung.und, Wertung.nicht]
  · simp [istUnfall, frachtEntfaelltBeiVerlust, Wertung.und]
  · cases c <;> simp_all [istUnfall, frachtEntfaelltBeiVerlust, Wertung.und, Wertung.nicht]

/-! ## § 619: Höhe der Fracht -/

/-- § 619 Abs 1: Für Güter, die ohne Abrede über die Höhe der Fracht zur Beförderung übernommen sind, ist die am Abladungsorte zur Abladungszeit übliche Fracht zu zahlen: Ist keine Abrede getroffen, die übliche Fracht in Cent (der Aufrufer gibt die am Abladungsorte zur Abladungszeit übliche Fracht an); ist eine Abrede getroffen, sagt Abs 1 nichts (`none`).
    @key p619/abs1 -/
def frachtOhneAbrede (abredeUeberHoehe : Bool) (uebliche : Option Nat) : Option Nat :=
  if abredeUeberHoehe then none else uebliche

/-- § 619 Abs 2 (Betrag in Cent, Lesart des Modells: bedungene Fracht im Verhältnis der Mehrmenge zum vereinbarten Maß): Für Güter, die über das mit dem Befrachter vereinbarte Maß hinaus zur Beförderung übernommen sind, ist die Fracht nach dem Verhältnisse der bedungenen Fracht zu zahlen; ist das vereinbarte Maß null, ist das Verhältnis nicht bestimmt (`none`); wurde nicht mehr als das vereinbarte Maß übernommen, gibt es keine Mehrfracht (null).
    @key p619/abs2 -/
def mehrfracht (bedungeneFrachtCent vereinbartesMass uebernommenesMass : Nat) : Option Nat :=
  if vereinbartesMass = 0 then none else some (bedungeneFrachtCent * (uebernommenesMass - vereinbartesMass) / vereinbartesMass)

/-- **Befund (§ 619 Abs 1):** Ohne Abrede gilt die angegebene übliche Fracht, mit Abrede sagt Abs 1 nichts. -/
theorem uebliche_619_gdw (u : Option Nat) :
    frachtOhneAbrede false u = u ∧ frachtOhneAbrede true u = none := by
  exact ⟨rfl, rfl⟩

/-- **Befund (§ 619 Abs 2):** Bei vereinbartem Maß null ist die Mehrfracht nicht bestimmt; ohne Mehrmenge ist sie null; bei doppelter Menge ist sie die bedungene Fracht. -/
theorem mehrfracht_619_gdw (b v m : Nat) :
    mehrfracht b 0 m = none ∧ (0 < v → m ≤ v → mehrfracht b v m = some 0) ∧ (0 < v → mehrfracht b v (v + v) = some b) := by
  refine ⟨by simp [mehrfracht], fun hv hm => ?_, fun hv => ?_⟩
  · have h : v ≠ 0 := by omega
    have h2 : m - v = 0 := by omega
    simp [mehrfracht, h, h2]
  · have h : v ≠ 0 := by omega
    have h2 : v + v - v = v := by omega
    simp [mehrfracht, h, h2, Nat.mul_div_cancel b hv]

/-! ## § 620: Maßgebende Menge -/

/-- Welche Menge für die Höhe der Fracht entscheidet (§ 620): die der abgelieferten oder die der eingelieferten Güter. -/
inductive Bezugsmenge where
  | abgelieferte
  | eingelieferte
  deriving DecidableEq, Repr

/-- § 620: Ist die Fracht nach Maß, Gewicht oder Menge der Güter bedungen, so ist im Zweifel anzunehmen, dass Maß, Gewicht oder Menge der abgelieferten und nicht der eingelieferten Güter für die Höhe der Fracht entscheiden soll: Maßgebend sind die abgelieferten Güter (`some abgelieferte`), wenn die Fracht so bedungen ist und eine abweichende Vereinbarung feststehend fehlt; sonst sagt § 620 nichts (`none`).
    @key p620/t1 -/
def massgebendeMenge (nachMassGewichtMengeBedungen : Bool) (abweichendeVereinbarung : Wertung) : Option Bezugsmenge :=
  if nachMassGewichtMengeBedungen = true ∧ abweichendeVereinbarung = .nein then some .abgelieferte else none

/-- § 620 (Betrag in Cent): Satz mal die maßgebende Menge; ohne bestimmte Bezugsmenge nicht angegeben (`none`).
    @key p620/t1 -/
def frachtNachMenge (satzCent abgeliefert eingeliefert : Nat) (m : Option Bezugsmenge) : Option Nat :=
  match m with
  | none => none
  | some .abgelieferte => some (satzCent * abgeliefert)
  | some .eingelieferte => some (satzCent * eingeliefert)

/-- **Befund (§ 620):** Maßgebend sind die abgelieferten Güter genau, wenn die Fracht nach Maß, Gewicht oder Menge bedungen ist und keine abweichende Vereinbarung besteht; das Modell nennt die eingelieferten Güter nie als maßgebend; die Menge der eingelieferten Güter geht dann nicht in die Fracht ein (`rfl`). -/
theorem menge_620_gdw (b : Bool) (w : Wertung) (s a e e' : Nat) :
    (massgebendeMenge b w = some .abgelieferte ↔ b = true ∧ w = .nein) ∧ massgebendeMenge b w ≠ some .eingelieferte ∧
    frachtNachMenge s a e (some .abgelieferte) = some (s * a) ∧
    frachtNachMenge s a e (some .abgelieferte) = frachtNachMenge s a e' (some .abgelieferte) := by
  refine ⟨?_, ?_, rfl, rfl⟩
  · cases b <;> cases w <;> simp [massgebendeMenge]
  · cases b <;> cases w <;> simp [massgebendeMenge]

/-- **Beispiele (§§ 616 und 617):** Überlassung (flüssige Waren ganz oder größerenteils ausgelaufen, während der Reise: Recht; kleinerer Teil, nicht ausgelaufen oder sonstige Güter: kein Recht; Gewahrsam des Abnehmers beendet es; Leckageklausel ohne Einfluss), Umfang, Fracht bei Verlust (Unfall: Fracht entfällt; Gegenteil bedungen: nicht), Abzug (Fracht 100000 Cent, Verhältnis 3 zu 10: 30000 Cent; ohne Maßstab nichts; ohne Unfall nie `ja`; Rundung ab: 100 Cent mal 1 zu 3 ergibt 33). -/
theorem annahme_verlust_beispiele :
    ueberlassungsrechtEntstanden .fluessigeWarenInBehaeltnissen .ganz .ja = .ja ∧ ueberlassungsrechtEntstanden .fluessigeWarenInBehaeltnissen .groessererTeil .ja = .ja ∧
    ueberlassungsrechtEntstanden .fluessigeWarenInBehaeltnissen .kleinererTeil .ja = .nein ∧ ueberlassungsrechtEntstanden .fluessigeWarenInBehaeltnissen .nichtAusgelaufen .ja = .nein ∧
    ueberlassungsrechtEntstanden .sonstigeGueter .ganz .ja = .nein ∧ ueberlassungsrechtEntstanden .fluessigeWarenInBehaeltnissen .ganz .nein = .nein ∧
    ueberlassungsrechtEntstanden .fluessigeWarenInBehaeltnissen .ganz .offen = .offen ∧
    ueberlassungsrechtBesteht .fluessigeWarenInBehaeltnissen .ganz .ja true .nein = .ja ∧ ueberlassungsrechtBesteht .fluessigeWarenInBehaeltnissen .ganz .ja false .nein = .ja ∧
    ueberlassungsrechtBesteht .fluessigeWarenInBehaeltnissen .ganz .ja true .ja = .nein ∧ ueberlassungsrechtBesteht .fluessigeWarenInBehaeltnissen .ganz .ja true .offen = .offen ∧
    ueberlassungsrechtBesteht .sonstigeGueter .ganz .ja true .nein = .nein ∧
    verfrachterNichtZurAnnahmeVerpflichtet .sonstigeGueter .nichtAusgelaufen .nein false .nein .ja = .ja ∧
    verfrachterNichtZurAnnahmeVerpflichtet .sonstigeGueter .nichtAusgelaufen .nein false .nein .nein = .ja ∧
    verfrachterNichtZurAnnahmeVerpflichtet .fluessigeWarenInBehaeltnissen .ganz .ja true .nein .nein = .nein ∧
    verfrachterNichtZurAnnahmeVerpflichtet .fluessigeWarenInBehaeltnissen .ganz .ja true .ja .nein = .ja ∧
    verfrachterNichtZurAnnahmeVerpflichtet .fluessigeWarenInBehaeltnissen .ganz .offen true .nein .nein = .offen ∧
    umfangDerUeberlassung true true = .verhaeltnismaessigerTeil ∧ umfangDerUeberlassung true false = .frachtUndForderungen ∧
    umfangDerUeberlassung false true = .frachtUndForderungen ∧ umfangDerUeberlassung false false = .frachtUndForderungen ∧
    frachtEntfaelltBeiVerlust .schiffImGanzen .ja .nein = .ja ∧ frachtEntfaelltBeiVerlust .stueckgueter .ja .nein = .ja ∧
    frachtEntfaelltBeiVerlust .schiffImGanzen .ja .ja = .nein ∧ frachtEntfaelltBeiVerlust .schiffImGanzen .nein .nein = .nein ∧
    frachtEntfaelltBeiVerlust .schiffImGanzen .offen .nein = .offen ∧
    vorausbezahlteFrachtZuErstatten .schiffImGanzen .ja .nein .ja = .ja ∧ vorausbezahlteFrachtZuErstatten .schiffImGanzen .ja .nein .nein = .nein ∧
    vorausbezahlteFrachtZuErstatten .schiffImGanzen .ja .ja .ja = .nein ∧ vorausbezahlteFrachtZuErstatten .schiffImGanzen .offen .nein .ja = .offen ∧
    abzugVerhaeltnismaessig .schiffImGanzen true .ja .ja = .ja ∧ abzugVerhaeltnismaessig .verhaeltnismaessigerTeil true .ja .ja = .ja ∧
    abzugVerhaeltnismaessig .bestimmtBezeichneterRaum true .ja .ja = .ja ∧ abzugVerhaeltnismaessig .schiffImGanzen false .ja .ja = .offen ∧
    abzugVerhaeltnismaessig .stueckgueter true .ja .ja = .offen ∧ abzugVerhaeltnismaessig .schiffImGanzen true .offen .ja = .offen ∧
    abzugVerhaeltnismaessig .schiffImGanzen true .ja .offen = .offen ∧ abzugVerhaeltnismaessig .schiffImGanzen true .ja .nein = .offen ∧
    abzugVerhaeltnismaessig .schiffImGanzen true .ja (istUnfall .natuerlicheBeschaffenheit) = .offen ∧
    abzugCent617 100000 (some (3, 10)) = some 30000 ∧ abzugCent617 100000 (some (10, 10)) = some 100000 ∧ abzugCent617 100000 (some (0, 10)) = some 0 ∧
    abzugCent617 100000 (some (3, 0)) = none ∧ abzugCent617 100000 none = none ∧ abzugCent617 100 (some (1, 3)) = some 33 := by
  decide +kernel

/-- **Beispiel (§ 617 Abs 2 Satz 2 und § 619 Abs 2: der Maßstab ändert den Betrag):** Fracht in Bausch und Bogen 100000 Cent; gehen 3 von 10 Stück verloren (Verhältnis 3 zu 10), die verlorenen Stücke haben aber ein Viertel des Wertes (Verhältnis 1 zu 4): Der Abzug nach Menge ist 30000 Cent, der nach Wert 25000 Cent. Ebenso bei der Mehrfracht (§ 619 Abs 2): bedungen 100000 Cent für 100 Stück, übernommen 150 Stück (Mehrfracht 50000 Cent), aber nach Gewicht (vereinbart 1000, übernommen 1100) nur 10000 Cent. Das Modell entscheidet den Maßstab nicht. -/
theorem massstab_617_619_beispiele :
    abzugCent617 100000 (some (3, 10)) = some 30000 ∧ abzugCent617 100000 (some (1, 4)) = some 25000 ∧
    abzugCent617 100000 (some (3, 10)) ≠ abzugCent617 100000 (some (1, 4)) ∧
    mehrfracht 100000 100 150 = some 50000 ∧ mehrfracht 100000 1000 1100 = some 10000 ∧
    mehrfracht 100000 100 150 ≠ mehrfracht 100000 1000 1100 := by
  decide +kernel

/-- **Beispiele (§§ 618 bis 620):** Natürlicher Verlust und gestorbene Tiere (Fracht zu zahlen), Unfall und sonstige Ursache (`offen`), Abgrenzung zu § 617, übliche Fracht (5000 Cent), Mehrfracht (bedungen 100000 Cent für Maß 100, übernommen 150: 50000 Cent), maßgebende Menge (200 Cent je Einheit, abgeliefert 90, eingeliefert 100: 18000 Cent). -/
theorem fracht_menge_beispiele :
    frachtZuZahlenTrotzVerlust .natuerlicheBeschaffenheit = .ja ∧ frachtZuZahlenTrotzVerlust .tierUnterwegsGestorben = .ja ∧
    frachtZuZahlenTrotzVerlust .unfall = .offen ∧ frachtZuZahlenTrotzVerlust .sonstige = .offen ∧
    istUnfall .unfall = .ja ∧ istUnfall .natuerlicheBeschaffenheit = .nein ∧ istUnfall .sonstige = .offen ∧
    istUnfall .tierUnterwegsGestorben = .offen ∧
    frachtEntfaelltBeiVerlust .schiffImGanzen (istUnfall .natuerlicheBeschaffenheit) .nein = .nein ∧
    frachtEntfaelltBeiVerlust .schiffImGanzen (istUnfall .tierUnterwegsGestorben) .nein = .offen ∧
    frachtEntfaelltBeiVerlust .schiffImGanzen (istUnfall .unfall) .nein = .ja ∧
    frachtOhneAbrede false (some 5000) = some 5000 ∧ frachtOhneAbrede true (some 5000) = none ∧ frachtOhneAbrede false none = none ∧
    mehrfracht 100000 100 150 = some 50000 ∧ mehrfracht 100000 100 100 = some 0 ∧ mehrfracht 100000 100 80 = some 0 ∧
    mehrfracht 100000 0 10 = none ∧
    massgebendeMenge true .nein = some .abgelieferte ∧ massgebendeMenge true .ja = none ∧ massgebendeMenge true .offen = none ∧
    massgebendeMenge false .nein = none ∧
    frachtNachMenge 200 90 100 (massgebendeMenge true .nein) = some 18000 ∧ frachtNachMenge 200 90 100 (some .eingelieferte) = some 20000 ∧
    frachtNachMenge 200 90 100 none = none := by
  decide +kernel

end AustrianLawLean.UGB.AnnahmeZahlungsStattFrachtVerlust

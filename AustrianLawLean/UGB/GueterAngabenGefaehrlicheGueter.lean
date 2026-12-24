import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.SchifferPflichtenReeder
import AustrianLawLean.UGB.SchifferEntlassungHeuer

/-!
# Seehandel: andere Güter, Angaben des Befrachters und gefährliche Güter (§§ 562 bis 564c UGB)

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 562 (`NOR12022093`), § 563 (`NOR12022094`), § 564 (`NOR12022095`), § 564a (`NOR12022096`), § 564b (`NOR12022097`), § 564c (`NOR12022098`).

Fünftes Buch ‚Seehandel‘, Frachtgeschäft zur Beförderung von Gütern (Überschrift im RIS bei § 556). Inkrafttreten laut RIS: § 562 am 1. 3. 1939, §§ 563 bis 564c am 1. 1. 1940. **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung (RIS, 17. 12. 2026):** Der RIS-Text der §§ 562 bis 564c trägt keinen Aufhebungs- und keinen Derogationsvermerk; die Konsolidierung nennt als letzte Änderung bei den §§ 563 bis 564c dRGBl. I S 2501/1939 (Inkrafttreten 1. 1. 1940). Zur Geltung des Fünften Buches insgesamt gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10, §§ 474 bis 480) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen), kein authentischer Text, Vermerke ‚aufgehoben‘ nur bei § 474 und ‚derogiert‘ bei § 521 und § 566 Abs 2. Das Modell rechnet nach dem RIS-Text. Modelliert ist, wann der Verfrachter andere als die vertragsmäßigen Güter annehmen muss (§ 562), wofür Befrachter und Ablader wem haften (§ 563: Maß, Zahl, Gewicht, Merkzeichen; § 564: Art und Beschaffenheit, Kriegskonterbande, verbotene Güter, Übertretung von Abladungsvorschriften), die Beschlagnahme und die Befugnisse des Schiffers (§ 564 Abs 4 und 5), Güter ohne Kenntnis des Schiffers (§ 564a), gefährliche Güter (§ 564b) und die Gleichstellung der Kenntnis des Verfrachters und des Schiffsagenten (§ 564c). Wo der Text schweigt, ist das Ergebnis `offen` oder `none`, nie `nein`; ‚nein‘ steht nur, wo der Text es bestimmt oder eine notwendige Bedingung feststehend fehlt.

Zitate:
* **§ 562 UGB:**
  * § 562 Abs 1: „Der Verfrachter ist verpflichtet, statt der vertragsmäßigen Güter andere, von dem Befrachter zur Verschiffung nach demselben Bestimmungshafen ihm angebotene Güter anzunehmen, wenn dadurch seine Lage nicht erschwert wird.“
  * § 562 Abs 2: „Diese Vorschrift findet keine Anwendung, wenn die Güter im Vertrage nicht bloß nach Art oder Gattung, sondern speziell bezeichnet sind.“
* **§ 563 UGB:**
  * § 563 Abs 1 Satz 1: „Der Befrachter und der Ablader sind dem Verfrachter für die Richtigkeit ihrer Angaben über Maß, Zahl oder Gewicht sowie über Merkzeichen der Güter verantwortlich.“
  * § 563 Abs 1 Satz 2: „Jeder haftet dem Verfrachter für den Schaden, der aus der Unrichtigkeit seiner Angaben entsteht.“
  * § 563 Abs 1 Satz 3: „Den übrigen im § 512 Abs. 1 bezeichneten Personen haftet er nur, wenn ihm dabei ein Verschulden zur Last fällt.“
  * § 563 Abs 2: „Die Verpflichtungen, die dem Verfrachter auf Grund des Frachtvertrages gegenüber anderen Personen als dem Befrachter oder dem Ablader obliegen, werden durch Abs. 1 nicht berührt.“
* **§ 564 UGB:**
  * § 564 Abs 1: „Bei unrichtigen Angaben über die Art und die Beschaffenheit der Güter haftet der Befrachter oder der Ablader, wenn ihm dabei ein Verschulden zur Last fällt, dem Verfrachter und den übrigen im § 512 Abs. 1 bezeichneten Personen für den Schaden, der aus der Unrichtigkeit der Angaben entsteht.“
  * § 564 Abs 2: „Das gleiche gilt, wenn er Kriegskonterbande oder Güter schuldhaft verladet, deren Ausfuhr, Einfuhr oder Durchfuhr verboten ist, oder wenn er bei der Abladung die gesetzlichen Vorschriften, insbesondere die Polizei-, Steuer- und Zollgesetze schuldhaft übertritt.“
  * § 564 Abs 3: „Seine Verantwortlichkeit den übrigen Personen gegenüber wird nicht dadurch ausgeschlossen, daß er mit Zustimmung des Schiffers handelt.“
  * § 564 Abs 4: „Er kann aus der Beschlagnahme der Güter keinen Grund herleiten, die Bezahlung der Fracht zu verweigern.“
  * § 564 Abs 5: „Gefährden die Güter das Schiff oder die übrige Ladung, so ist der Schiffer befugt, die Güter ans Land zu setzen oder in dringenden Fällen über Bord zu werfen.“
* **§ 564a UGB:**
  * § 564a Satz 1: „Auch wer ohne Kenntnis des Schiffers Güter an Bord bringt, ist nach § 564 zum Ersatz des daraus entstehenden Schadens verpflichtet.“
  * § 564a Satz 2: „Der Schiffer ist befugt, solche Güter wieder ans Land zu setzen oder, wenn sie das Schiff oder die übrige Ladung gefährden, nötigenfalls über Bord zu werfen.“
  * § 564a Satz 3: „Hat der Schiffer die Güter an Bord behalten, so ist dafür die höchste, am Abladungsort zur Abladungszeit für solche Reisen und Güter bedungene Fracht zu bezahlen.“
* **§ 564b UGB:**
  * § 564b Abs 1 Satz 1: „Werden entzündliche, explosive oder sonst gefährliche Güter an Bord gebracht, ohne daß der Schiffer von ihnen oder ihrer gefährlichen Art oder Beschaffenheit Kenntnis erlangt hat, so haftet der Befrachter oder der Ablader nach § 564, auch ohne daß ihn ein Verschulden trifft.“
  * § 564b Abs 1 Satz 2: „Der Schiffer ist in diesem Fall befugt, die Güter jederzeit und an jedem beliebigen Ort auszuschiffen, zu vernichten oder sonst unschädlich zu machen.“
  * § 564b Abs 2 Satz 1: „Hat der Schiffer der Abladung in Kenntnis der gefährlichen Art oder Beschaffenheit der Güter zugestimmt, so ist er berechtigt, in gleicher Weise zu verfahren, wenn die Güter das Schiff oder die übrige Ladung gefährden.“
  * § 564b Abs 2 Satz 2: „Auch in diesem Fall ist der Verfrachter und der Schiffer zum Ersatz des Schadens nicht verpflichtet.“
  * § 564b Abs 2 Satz 3: „Die Vorschriften über die Verteilung des Schadens im Fall der großen Haverei bleiben unberührt.“
* **§ 564c UGB:**
  * § 564c: „In den Fällen der §§ 564 bis 564b steht der Kenntnis des Schiffers die Kenntnis des Verfrachters oder des Schiffsagenten gleich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 562, § 563, § 564, § 564a, § 564b und § 564c (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §562“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 562 Abs 1 verpflichtet den Verfrachter zur Annahme anderer Güter ‚wenn dadurch seine Lage nicht erschwert wird‘: Das ist eine hinreichende Bedingung; wird die Lage erschwert, sagt der Text nicht, dass die Pflicht entfällt (`offen`, nicht `nein`). Absatz 2 nimmt die speziell bezeichneten Güter aus: Dort besteht die Pflicht nach Absatz 1 nicht (`nein`). Ob die Güter nur ‚nach Art oder Gattung‘ oder ‚speziell‘ bezeichnet sind, ist eine Eingabe.
* § 563 Abs 1 Satz 3 und § 564 Abs 1 sprechen von ‚den übrigen im § 512 Abs. 1 bezeichneten Personen‘. § 512 Abs 1 nennt Befrachter, Ablader und Ladungsempfänger, den Reisenden, die Schiffsbesatzung und den Schiffsgläubiger aus einem Kreditgeschäft. Ob der Befrachter dem Ablader (und umgekehrt) zu den ‚übrigen Personen‘ zählt, sagt der Text nicht; das Modell fasst die Gruppe der ‚übrigen Personen‘ zusammen und unterscheidet nur den Verfrachter, diese Gruppe und alle anderen (`offen`).
* § 563 Abs 1 Satz 2 sagt ‚Jeder haftet dem Verfrachter für den Schaden, der aus der Unrichtigkeit seiner Angaben entsteht‘ und nennt kein Verschulden; Satz 3 verlangt es nur gegenüber den übrigen Personen. **Lesart des Modells:** ‚seiner Angaben‘ sind die Angaben des Satzes 1 (Maß, Zahl, Gewicht, Merkzeichen); Angaben über Art und Beschaffenheit regelt § 564 mit Verschulden. Das Modell lässt das Verschulden gegenüber dem Verfrachter unerheblich sein (`haftung_angaben_gdw`) und führt die Art der Angabe als Parameter von `haftungWegenAngaben`: Für Art und Beschaffenheit und für andere Angaben gibt die Funktion `offen` (dafür gilt § 564, `haftungNach564`), nicht `ja`.
* § 563 Abs 1 Satz 3 sagt ‚haftet er nur, wenn ihm dabei ein Verschulden zur Last fällt‘: notwendige Bedingung. Das Modell rechnet die Haftung gegenüber den übrigen Personen als Haftung nach Satz 2 mit der zusätzlichen Voraussetzung des Verschuldens; fehlt es feststehend, ist das Ergebnis `nein`. **Lesart des Modells (Umkehrschluss):** Stehen Unrichtigkeit, Schaden und Verschulden fest, gibt das Modell `ja`, obwohl Satz 3 nur die Bedingung nennt und keinen eigenen Haftungsgrund gegenüber den übrigen Personen; der Text setzt eine Haftung voraus, sagt sie aber nicht ausdrücklich. Das Beispiel `angaben_beispiele` zeigt den Unterschied (`ja` bei Verschulden, `nein` ohne, `offen` bei offenem Verschulden).
* § 564 Abs 2 sagt ‚schuldhaft‘ nach Kriegskonterbande, verbotenen Gütern und der Übertretung der gesetzlichen Vorschriften: Nach dem Satzbau gilt das Verschulden für alle drei Fälle; das Modell verlangt es in allen dreien.
* § 564 Abs 3 sagt, die Verantwortlichkeit ‚den übrigen Personen gegenüber‘ werde durch die Zustimmung des Schiffers nicht ausgeschlossen: Gegenüber dem Verfrachter sagt der Text nichts, ob die Zustimmung des Schiffers die Haftung ausschließt (`offen`, kein Umkehrschluss).
* § 564 Abs 4 sagt, der Befrachter könne ‚aus der Beschlagnahme der Güter keinen Grund herleiten‘, die Fracht zu verweigern: Aus diesem Grund ist die Verweigerung nicht berechtigt (`nein`); andere Gründe regelt der Absatz nicht.
* § 564 Abs 5 und § 564a Satz 2: Das Ans-Land-Setzen setzt die Gefährdung von Schiff oder Ladung voraus (`ja` nur bei feststehender Gefährdung); das Über-Bord-Werfen zusätzlich einen dringenden Fall (§ 564 Abs 5) bzw. die Notwendigkeit (‚nötigenfalls‘, § 564a Satz 2). Fehlt die Voraussetzung, sagt der Text nicht, dass die Maßnahme verboten ist (`offen`).
* § 564a Satz 1 sagt, wer ohne Kenntnis des Schiffers Güter an Bord bringt, sei ‚nach § 564 zum Ersatz … verpflichtet‘. Ob damit auch das Verschulden des § 564 gemeint ist, sagt der Text nicht ausdrücklich (zwei Lesarten). Das Modell führt die Lesart als Eingabe mit der Voreinstellung ‚offen‘: Bei ‚ja‘ wird Verschulden verlangt, bei ‚nein‘ nicht, bei ‚offen‘ ist die Haftung nur dann entschieden, wenn beide Lesarten dasselbe ergeben (`lesart_564a_beispiele`).
* § 564a Satz 3 sagt ‚die höchste … bedungene Fracht‘: Das Modell nimmt die größte der eingegebenen Frachten für solche Reisen und Güter am Abladungsort zur Abladungszeit; ohne eingegebene Fracht ist der Betrag nicht angegeben (`none`, nicht null).
* § 564b Abs 1 Satz 2 sagt, der Schiffer dürfe die Güter ‚jederzeit und an jedem beliebigen Ort‘ ausschiffen, vernichten oder unschädlich machen: Weder Zeit noch Ort schränken die Befugnis ein; das Modell hat dafür keine Eingabe. Absatz 2 Satz 2 beginnt mit ‚Auch in diesem Fall‘; ‚in diesem Fall‘ bezieht sich nach dem Satzbau auf den Fall des Satzes 1 von Absatz 2 (Zustimmung in Kenntnis, Gefährdung, Verfahren des Schiffers). Das ‚Auch‘ kann andeuten, dass der Ausschluss des Ersatzes wie im Fall des Absatzes 1 (Güter, die der Schiffer ausschiffen, vernichten oder unschädlich machen darf) gelten soll; ob der Text den Ausschluss des Ersatzes damit auch für den Fall des Absatzes 1 meint, sagt er nicht ausdrücklich. Das Modell gibt für den Fall des Absatzes 1 `offen` und rechnet den Ausschluss nur für den Fall des Absatzes 2 Satz 1.
* § 564c stellt die Kenntnis des Verfrachters oder des Schiffsagenten der Kenntnis des Schiffers gleich: Das Modell lässt jede der drei Kenntnisse genügen; wer ‚Schiffsagent‘ ist, sagt der Text nicht (Tatsache als Eingabe).

## Befunde

* **Andere Güter (`annahme_gdw`):** Die Pflicht zur Annahme anderer Güter besteht, wenn die Güter vom Befrachter für denselben Bestimmungshafen angeboten werden, die Lage des Verfrachters nicht erschwert wird und die Güter im Vertrag nicht speziell bezeichnet sind; bei speziell bezeichneten Gütern besteht sie feststehend nicht.
* **Angaben (`richtigkeit_gdw`, `haftung_angaben_gdw`, `haftung_564_gdw`):** Befrachter und Ablader sind für Maß, Zahl, Gewicht und Merkzeichen verantwortlich, haften dem Verfrachter ohne Verschulden und den übrigen Personen nur bei Verschulden; für Art und Beschaffenheit, Kriegskonterbande, verbotene Güter und die Übertretung der Abladungsvorschriften haften sie beiden nur bei Verschulden. Die Zustimmung des Schiffers ändert gegenüber den übrigen Personen nichts.
* **Beschlagnahme und Schiffer (`beschlagnahme_gdw`, `befugnis_gdw`):** Aus der Beschlagnahme folgt kein Recht, die Fracht zu verweigern; der Schiffer darf gefährdende Güter ans Land setzen und in dringenden Fällen über Bord werfen.
* **Güter ohne Kenntnis (`lesart_564a_beispiele`, `fracht_564a_beispiele`, `ohne_kenntnis_gdw`):** Ohne Kenntnis des Schiffers, des Verfrachters und des Schiffsagenten besteht die Haftung nach § 564 (Verschulden je nach Lesart), die Befugnis zum Ans-Land-Setzen und bei Gefährdung zum Über-Bord-Werfen; behält der Schiffer die Güter, ist die höchste bedungene Fracht zu bezahlen.
* **Gefährliche Güter (`gefaehrlich_gdw`, `ersatz_564b_gdw`):** Die Haftung für gefährliche Güter besteht ohne Verschulden (im Modell geht das Verschulden nicht in die Rechnung ein, durch einen als `rfl` gekennzeichneten Satz festgehalten); der Schiffer darf sie ausschiffen, vernichten oder unschädlich machen; hat er in Kenntnis zugestimmt, darf er bei Gefährdung ebenso verfahren, und Verfrachter und Schiffer sind dann zum Ersatz nicht verpflichtet.

**Annahmen:**
* Beträge in ganzen Cent. Tatsachen (Anlass, Kenntnis, Zustimmung, Beschlagnahme, wer haftet und wem) sind Pflichteingaben; unbestimmte Rechtsbegriffe und offene Tatsachen (Erschwerung der Lage, Unrichtigkeit der Angaben, Schaden, Verschulden, Gefährdung, dringender Fall, gefährliche Beschaffenheit) sind Wertungen; eine Voreinstellung (`.offen`) hat nur die Lesart zum Verschulden in `haftungOhneKenntnis`, alle übrigen Wertungen sind Pflichteingaben (der Aufrufer übergibt `.offen`, wo nichts feststeht). Der Schadensbetrag selbst wird nicht berechnet.
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; zur Geltung des Fünften Buches siehe den Absatz ‚Geltung‘ im Kopf.

## Nicht modelliert

* @nicht-modelliert p563/abs2: Vorbehalt ohne eigene Rechtsfolge: „Die Verpflichtungen, die dem Verfrachter auf Grund des Frachtvertrages gegenüber anderen Personen als dem Befrachter oder dem Ablader obliegen, werden durch Abs. 1 nicht berührt.“ lässt diese Verpflichtungen, wie sie sind; der Absatz enthält keine Zahl, Frist, Voraussetzung oder Ausnahme, und die Verpflichtungen selbst stehen in anderen Vorschriften (Modul zur Sorgfalt und Haftung des Schiffers, Paket 10; Modul zum Reeder und zur Reederei, Paket 10).
* @nicht-modelliert p564b/abs2/satz3: Vorbehalt ohne eigene Rechtsfolge: „Die Vorschriften über die Verteilung des Schadens im Fall der großen Haverei bleiben unberührt.“ verweist auf Vorschriften, die in diesem Paket weder gelesen noch modelliert sind (Verteilung des Schadens bei großer Haverei); der Satz enthält keine eigene Zahl, Frist, Voraussetzung oder Ausnahme.
* Die Höhe eines Schadens im Einzelnen, Beweislast und Beweiswürdigung, der Begriff der Kriegskonterbande und die Frage, welche Güter in welchem Land verboten sind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 562 bis 564c UGB (Seehandel: Annahme anderer Güter, Verantwortung und Haftung von Befrachter und Ablader für Angaben, verbotene und gefährliche Güter, Beschlagnahme, Befugnisse des Schiffers, Güter ohne Kenntnis, Gleichstellung der Kenntnis) | `annahme_gdw`, `richtigkeit_gdw`, `haftung_angaben_gdw`, `haftung_564_gdw`, `beschlagnahme_gdw`, `befugnis_gdw`, `ohne_kenntnis_gdw`, `gefaehrlich_gdw`, `ersatz_564b_gdw`

namespace AustrianLawLean.UGB.GueterAngabenGefaehrlicheGueter

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Schiffer (nurJa)
open AustrianLawLean.UGB.SchifferPflichtenReeder (hoechsteFracht)
open AustrianLawLean.UGB.SchifferEntlassungHeuer (lesartenGleich)

/-- Hilfssatz: Ein Kleene-`und` ist genau dann `ja`, wenn beide Seiten `ja` sind. -/
theorem und_ja_beide (a b : Wertung) : Wertung.und a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> simp [Wertung.und]

/-! ## § 562: Andere Güter -/

/-- Wie die Güter im Vertrag bezeichnet sind (§ 562 Abs 2). -/
inductive Bezeichnung where
  /-- Bloß nach Art oder Gattung. -/
  | nachArtOderGattung
  /-- Speziell bezeichnet. -/
  | speziell
  deriving DecidableEq, Repr

/-- § 562: Der Verfrachter ist verpflichtet, statt der vertragsmäßigen Güter andere, von dem Befrachter zur Verschiffung nach demselben Bestimmungshafen ihm angebotene Güter anzunehmen, wenn dadurch seine Lage nicht erschwert wird (Absatz 1); diese Vorschrift findet keine Anwendung, wenn die Güter im Vertrage nicht bloß nach Art oder Gattung, sondern speziell bezeichnet sind (Absatz 2): Bei speziell bezeichneten Gütern besteht die Pflicht nach Absatz 1 nicht (`nein`); sonst besteht sie (`ja`), wenn der Befrachter die Güter für denselben Bestimmungshafen angeboten hat und die Lage nicht erschwert wird; sonst `offen` (auch bei erschwerter Lage: die Bedingung ist hinreichend, nicht notwendig).
    @key p562/abs1, p562/abs2 -/
def annahmepflichtAndereGueter (b : Bezeichnung) (vomBefrachterAngeboten selberBestimmungshafen : Bool) (lageErschwert : Wertung) : Wertung :=
  if b = .speziell then .nein
  else if vomBefrachterAngeboten && selberBestimmungshafen && lageErschwert = .nein then .ja
  else .offen

/-- **Befund (§ 562):** Die Pflicht besteht feststehend genau bei Bezeichnung nach Art oder Gattung, angebotenen Gütern für denselben Hafen und nicht erschwerter Lage; bei speziell bezeichneten Gütern besteht sie nicht (`nein`); sonst offen. -/
theorem annahme_gdw (b : Bezeichnung) (a s : Bool) (l : Wertung) :
    (annahmepflichtAndereGueter b a s l = .ja ↔ b = .nachArtOderGattung ∧ a = true ∧ s = true ∧ l = .nein) ∧
    (annahmepflichtAndereGueter b a s l = .nein ↔ b = .speziell) := by
  cases b <;> cases a <;> cases s <;> cases l <;> simp [annahmepflichtAndereGueter]

/-! ## § 563 und § 564: Angaben des Befrachters oder Abladers -/

/-- Wer haftet: Befrachter oder Ablader (‚Jeder haftet‘). -/
inductive Haftender where
  | befrachter
  | ablader
  /-- Jede andere Person: § 563 und § 564 sagen nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- Wem gegenüber: dem Verfrachter, den übrigen im § 512 Abs 1 bezeichneten Personen oder allen anderen. -/
inductive Geschaedigter where
  | verfrachter
  /-- Die übrigen im § 512 Abs 1 bezeichneten Personen (Ladungsempfänger, Reisender, Schiffsbesatzung, Schiffsgläubiger aus einem Kreditgeschäft). -/
  | uebrigePersonenNach512
  /-- Jede andere Person: der Text sagt nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- Worüber die Angabe gemacht wurde. -/
inductive Angabe where
  /-- Maß, Zahl oder Gewicht der Güter. -/
  | massZahlGewicht
  /-- Merkzeichen der Güter. -/
  | merkzeichen
  /-- Art oder Beschaffenheit der Güter (§ 564 Abs 1). -/
  | artBeschaffenheit
  /-- Eine andere Angabe: § 563 und § 564 sagen nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- § 563 Abs 1 Satz 1: Der Befrachter und der Ablader sind dem Verfrachter für die Richtigkeit ihrer Angaben über Maß, Zahl oder Gewicht sowie über Merkzeichen der Güter verantwortlich: Für diese Angaben besteht die Verantwortlichkeit (`ja`); für andere Angaben und andere Personen sagt der Satz nichts (`offen`).
    @key p563/abs1/satz1 -/
def verantwortlichFuerRichtigkeit (h : Haftender) (a : Angabe) : Wertung :=
  match h, a with
  | .andere, _ => .offen
  | _, .massZahlGewicht => .ja
  | _, .merkzeichen => .ja
  | _, _ => .offen

/-- **Befund (§ 563 Abs 1 Satz 1):** Die Verantwortlichkeit besteht genau für Befrachter und Ablader und die Angaben über Maß, Zahl, Gewicht und Merkzeichen; sonst offen, nie `nein`. -/
theorem richtigkeit_gdw (h : Haftender) (a : Angabe) :
    (verantwortlichFuerRichtigkeit h a = .ja ↔ h ≠ .andere ∧ (a = .massZahlGewicht ∨ a = .merkzeichen)) ∧
    verantwortlichFuerRichtigkeit h a ≠ .nein := by
  cases h <;> cases a <;> simp [verantwortlichFuerRichtigkeit]

/-- § 563 Abs 1 Sätze 2 und 3: Jeder haftet dem Verfrachter für den Schaden, der aus der Unrichtigkeit seiner Angaben entsteht (Satz 2; ohne Verschulden); den übrigen im § 512 Abs 1 bezeichneten Personen haftet er nur, wenn ihm dabei ein Verschulden zur Last fällt (Satz 3). **Lesart des Modells:** ‚seiner Angaben‘ sind die Angaben des Satzes 1 (Maß, Zahl, Gewicht, Merkzeichen; Parameter `a`); für Angaben über Art und Beschaffenheit und für andere Angaben gibt die Funktion `offen` (dafür gilt § 564 mit Verschulden: `haftungNach564`), nie `ja`. Bei einer Angabe des Satzes 1: Dem Verfrachter `ja`, wenn die Angabe unrichtig ist und daraus Schaden entsteht; den übrigen Personen `ja`, wenn zusätzlich Verschulden vorliegt (Umkehrschluss aus Satz 3, siehe Spannungen), `nein`, wenn es feststehend fehlt; andere Personen und andere Haftende: `offen`.
    @key p563/abs1/satz2, p563/abs1/satz3 -/
def haftungWegenAngaben (h : Haftender) (g : Geschaedigter) (a : Angabe) (unrichtig schaden verschulden : Wertung) : Wertung :=
  match h, g, a with
  | .andere, _, _ => .offen
  | _, _, .artBeschaffenheit => .offen
  | _, _, .andere => .offen
  | _, .verfrachter, _ => Wertung.und unrichtig schaden
  | _, .uebrigePersonenNach512, _ => Wertung.und verschulden (Wertung.und unrichtig schaden)
  | _, .andere, _ => .offen

/-- **Befund (§ 563 Abs 1 Sätze 2 und 3):** Bei einer Angabe über Maß, Zahl, Gewicht oder Merkzeichen haftet der Befrachter oder Ablader dem Verfrachter bei Unrichtigkeit und Schaden, ohne dass das Verschulden etwas ändert; den übrigen Personen nur zusätzlich bei Verschulden (`nein` bei feststehend fehlendem Verschulden). Für Art und Beschaffenheit und für andere Angaben gibt die Funktion `offen`, gleichgültig, was sonst feststeht. -/
theorem haftung_angaben_gdw (h : Haftender) (hh : h ≠ .andere) (a : Angabe) (ha : a = .massZahlGewicht ∨ a = .merkzeichen)
    (u s v : Wertung) :
    (haftungWegenAngaben h .verfrachter a u s v = .ja ↔ u = .ja ∧ s = .ja) ∧
    haftungWegenAngaben h .verfrachter a u s v = haftungWegenAngaben h .verfrachter a u s .nein ∧
    (haftungWegenAngaben h .uebrigePersonenNach512 a u s v = .ja ↔ v = .ja ∧ u = .ja ∧ s = .ja) ∧
    (v = .nein → haftungWegenAngaben h .uebrigePersonenNach512 a u s v = .nein) ∧
    (∀ g, haftungWegenAngaben h g .artBeschaffenheit u s v = .offen ∧ haftungWegenAngaben h g .andere u s v = .offen) := by
  rcases ha with rfl | rfl <;>
  · cases h <;> simp_all [haftungWegenAngaben, und_ja_beide] <;> (try intro hv; simp [Wertung.und])
    all_goals intro g; cases g <;> simp [haftungWegenAngaben]

/-- Der Anlass der Haftung nach § 564 Abs 1 und 2. -/
inductive Anlass where
  /-- Unrichtige Angaben über die Art und die Beschaffenheit der Güter (Absatz 1). -/
  | unrichtigeAngabeArtBeschaffenheit
  /-- Verladen von Kriegskonterbande (Absatz 2). -/
  | kriegskonterbande
  /-- Verladen von Gütern, deren Ausfuhr, Einfuhr oder Durchfuhr verboten ist (Absatz 2). -/
  | verbotenesGut
  /-- Übertretung der gesetzlichen Vorschriften bei der Abladung, insbesondere der Polizei-, Steuer- und Zollgesetze (Absatz 2). -/
  | uebertretungDerVorschriften
  /-- Ein anderer Anlass: § 564 sagt nichts. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Haftung nach § 564 (ohne die Frage, wer haftet): Dem Verfrachter und den übrigen Personen haftet er für den Schaden, wenn der Anlass vorliegt und ihm Verschulden zur Last fällt; die Zustimmung des Schiffers schließt die Verantwortlichkeit den übrigen Personen gegenüber nicht aus (Absatz 3), gegenüber dem Verfrachter sagt der Text darüber nichts. -/
def haftungNach564Basis (g : Geschaedigter) (anlass : Anlass) (zustimmungDesSchiffers : Bool) (tatbestand schaden verschulden : Wertung) : Wertung :=
  match g, anlass with
  | .andere, _ => .offen
  | _, .sonstiger => .offen
  | .verfrachter, _ => if zustimmungDesSchiffers then .offen else Wertung.und tatbestand (Wertung.und schaden verschulden)
  | .uebrigePersonenNach512, _ => Wertung.und tatbestand (Wertung.und schaden verschulden)

/-- § 564 Abs 1 bis 3: Bei unrichtigen Angaben über Art und Beschaffenheit der Güter (Absatz 1), bei Kriegskonterbande, verbotenen Gütern und der Übertretung gesetzlicher Vorschriften bei der Abladung (Absatz 2) haftet der Befrachter oder der Ablader, wenn ihm ein Verschulden zur Last fällt, dem Verfrachter und den übrigen im § 512 Abs 1 bezeichneten Personen für den Schaden; die Verantwortlichkeit den übrigen Personen gegenüber wird nicht dadurch ausgeschlossen, dass er mit Zustimmung des Schiffers handelt (Absatz 3): `ja`, wenn der Anlass (Tatbestand), der Schaden und das Verschulden feststehen; `nein`, sobald eines feststehend fehlt; mit Zustimmung des Schiffers gegenüber dem Verfrachter, für andere Personen und für andere Anlässe `offen`.
    @key p564/abs1, p564/abs2, p564/abs3 -/
def haftungNach564 (h : Haftender) (g : Geschaedigter) (anlass : Anlass) (zustimmungDesSchiffers : Bool) (tatbestand schaden verschulden : Wertung) : Wertung :=
  if h = .andere then .offen else haftungNach564Basis g anlass zustimmungDesSchiffers tatbestand schaden verschulden

/-- **Befund (§ 564 Abs 1 bis 3):** Die Haftung ist feststehend, wenn Anlass, Schaden und Verschulden feststehen und die Zustimmung des Schiffers nicht gegenüber dem Verfrachter eingreift; die Zustimmung ändert gegenüber den übrigen Personen nichts. -/
theorem haftung_564_gdw (h : Haftender) (hh : h ≠ .andere) (a : Anlass) (ha : a ≠ .sonstiger) (t s v : Wertung) :
    (haftungNach564 h .uebrigePersonenNach512 a true t s v = haftungNach564 h .uebrigePersonenNach512 a false t s v) ∧
    (haftungNach564 h .uebrigePersonenNach512 a false t s v = .ja ↔ t = .ja ∧ s = .ja ∧ v = .ja) ∧
    (haftungNach564 h .verfrachter a false t s v = .ja ↔ t = .ja ∧ s = .ja ∧ v = .ja) ∧
    haftungNach564 h .verfrachter a true t s v = .offen := by
  cases h <;> cases a <;> simp_all [haftungNach564, haftungNach564Basis, und_ja_beide]

/-- § 564 Abs 4: Er kann aus der Beschlagnahme der Güter keinen Grund herleiten, die Bezahlung der Fracht zu verweigern: Wegen der Beschlagnahme ist die Verweigerung nicht berechtigt (`nein`); ohne Beschlagnahme stellt sich die Frage aus diesem Grund nicht (`offen`).
    @key p564/abs4 -/
def verweigerungWegenBeschlagnahmeBerechtigt (gueterBeschlagnahmt : Bool) : Wertung :=
  if gueterBeschlagnahmt then .nein else .offen

/-- **Befund (§ 564 Abs 4):** Aus der Beschlagnahme folgt kein Recht zur Verweigerung der Fracht (`nein`), sonst offen. -/
theorem beschlagnahme_gdw (b : Bool) :
    (verweigerungWegenBeschlagnahmeBerechtigt b = .nein ↔ b = true) ∧ verweigerungWegenBeschlagnahmeBerechtigt b ≠ .ja := by
  cases b <;> simp [verweigerungWegenBeschlagnahmeBerechtigt]

/-- § 564 Abs 5 (ans Land setzen): Gefährden die Güter das Schiff oder die übrige Ladung, so ist der Schiffer befugt, die Güter ans Land zu setzen: `ja` bei feststehender Gefährdung, sonst `offen`.
    @key p564/abs5 -/
def ansLandSetzenBefugt (gefaehrden : Wertung) : Wertung := nurJa gefaehrden

/-- § 564 Abs 5 (über Bord werfen): … oder in dringenden Fällen über Bord zu werfen: `ja` bei feststehender Gefährdung und feststehendem dringenden Fall, sonst `offen`.
    @key p564/abs5 -/
def ueberBordWerfenBefugt (gefaehrden dringenderFall : Wertung) : Wertung := nurJa (Wertung.und gefaehrden dringenderFall)

/-- **Befund (§ 564 Abs 5):** Ans Land setzen darf der Schiffer bei Gefährdung; über Bord werfen nur bei Gefährdung und in einem dringenden Fall; fehlt es, ist das Ergebnis offen, nie `nein`. -/
theorem befugnis_gdw (g d : Wertung) :
    (ansLandSetzenBefugt g = .ja ↔ g = .ja) ∧ (ueberBordWerfenBefugt g d = .ja ↔ g = .ja ∧ d = .ja) ∧
    ansLandSetzenBefugt g ≠ .nein ∧ ueberBordWerfenBefugt g d ≠ .nein := by
  cases g <;> cases d <;> simp [ansLandSetzenBefugt, ueberBordWerfenBefugt, nurJa, Wertung.und]

/-! ## § 564c: Gleichstellung der Kenntnis -/

/-- Wer von den Gütern oder ihrer gefährlichen Art Kenntnis hat (Tatsachen). -/
structure Kenntnis where
  /-- Der Schiffer hat Kenntnis. -/
  schiffer : Bool
  /-- Der Verfrachter hat Kenntnis. -/
  verfrachter : Bool
  /-- Der Schiffsagent hat Kenntnis. -/
  schiffsagent : Bool
  deriving DecidableEq, Repr

/-- § 564c: In den Fällen der §§ 564 bis 564b steht der Kenntnis des Schiffers die Kenntnis des Verfrachters oder des Schiffsagenten gleich: Kenntnis liegt vor, wenn eine der drei Personen sie hat.
    @key p564c/t1 -/
def Kenntnis.liegtVor (k : Kenntnis) : Bool := k.schiffer || k.verfrachter || k.schiffsagent

/-! ## § 564a: Güter ohne Kenntnis des Schiffers -/

/-- § 564a Satz 1: Auch wer ohne Kenntnis des Schiffers Güter an Bord bringt, ist nach § 564 zum Ersatz des daraus entstehenden Schadens verpflichtet: Ohne Kenntnis (§ 564c: weder Schiffer noch Verfrachter noch Schiffsagent) ist er es nach § 564 (Voraussetzung des Verschuldens nach der Lesart `verschuldenErforderlich`: `ja` verlangt es, `nein` nicht, `offen` entscheidet nur, wenn beide Lesarten übereinstimmen); mit Kenntnis sagt Satz 1 nichts (`offen`).
    @key p564a/t1/satz1 -/
def haftungOhneKenntnis (k : Kenntnis) (g : Geschaedigter) (schaden verschulden : Wertung) (verschuldenErforderlich : Wertung := .offen) : Wertung :=
  if k.liegtVor then .offen
  else
    match g with
    | .andere => .offen
    | _ =>
      let mitVerschulden := Wertung.und schaden verschulden
      match verschuldenErforderlich with
      | .ja => mitVerschulden
      | .nein => schaden
      | .offen => lesartenGleich mitVerschulden schaden

/-- **Befund (§ 564a Satz 1, Lesarten):** Ob das Verschulden zur Haftung gehört, ändert das Ergebnis: Bei Schaden ohne Verschulden haftet er nach der einen Lesart nicht (`nein`), nach der anderen ja; ohne Voreinstellung ist das Ergebnis `offen`. Mit Kenntnis eines der drei bleibt es offen. -/
theorem lesart_564a_beispiele :
    haftungOhneKenntnis ⟨false, false, false⟩ .verfrachter .ja .nein .ja = .nein ∧
    haftungOhneKenntnis ⟨false, false, false⟩ .verfrachter .ja .nein .nein = .ja ∧
    haftungOhneKenntnis ⟨false, false, false⟩ .verfrachter .ja .nein = .offen ∧
    haftungOhneKenntnis ⟨false, false, false⟩ .verfrachter .ja .ja = .ja ∧
    haftungOhneKenntnis ⟨false, false, false⟩ .uebrigePersonenNach512 .nein .ja = .nein ∧
    haftungOhneKenntnis ⟨true, false, false⟩ .verfrachter .ja .ja .ja = .offen ∧
    haftungOhneKenntnis ⟨false, true, false⟩ .verfrachter .ja .ja .ja = .offen ∧
    haftungOhneKenntnis ⟨false, false, true⟩ .verfrachter .ja .ja .ja = .offen ∧
    haftungOhneKenntnis ⟨false, false, false⟩ .andere .ja .ja .ja = .offen := by decide

/-- **Befund (§ 564c):** Die Kenntnis genügt bei jeder der drei Personen; der Verfrachter oder der Schiffsagent ersetzt die Kenntnis des Schiffers. -/
theorem ohne_kenntnis_gdw (k : Kenntnis) :
    (k.liegtVor = false ↔ k.schiffer = false ∧ k.verfrachter = false ∧ k.schiffsagent = false) ∧
    (k.verfrachter = true → k.liegtVor = true) ∧ (k.schiffsagent = true → k.liegtVor = true) := by
  obtain ⟨a, b, c⟩ := k
  cases a <;> cases b <;> cases c <;> simp [Kenntnis.liegtVor]

/-- § 564a Satz 2 (ans Land setzen): Der Schiffer ist befugt, solche Güter wieder ans Land zu setzen: Bei Gütern ohne Kenntnis `ja`, sonst `offen`.
    @key p564a/t1/satz2 -/
def ansLandSetzenOhneKenntnis (k : Kenntnis) : Wertung := if k.liegtVor then .offen else .ja

/-- § 564a Satz 2 (über Bord werfen): … oder, wenn sie das Schiff oder die übrige Ladung gefährden, nötigenfalls über Bord zu werfen: Bei Gütern ohne Kenntnis, feststehender Gefährdung und feststehender Notwendigkeit `ja`, sonst `offen`.
    @key p564a/t1/satz2 -/
def ueberBordWerfenOhneKenntnis (k : Kenntnis) (gefaehrden noetig : Wertung) : Wertung :=
  if k.liegtVor then .offen else nurJa (Wertung.und gefaehrden noetig)

/-- § 564a Satz 3: Hat der Schiffer die Güter an Bord behalten, so ist dafür die höchste, am Abladungsort zur Abladungszeit für solche Reisen und Güter bedungene Fracht zu bezahlen: Bei Gütern ohne Kenntnis, die der Schiffer behalten hat, ist es die größte der eingegebenen Frachten (in Cent); ohne eingegebene Fracht oder in den anderen Fällen ist kein Betrag bestimmt (`none`, nicht null).
    @key p564a/t1/satz3 -/
def frachtFuerBehalteneGueter (k : Kenntnis) (schifferHatBehalten : Bool) (frachtenCent : List Nat) : Option Nat :=
  if !k.liegtVor && schifferHatBehalten then hoechsteFracht frachtenCent else none

/-- **Beispiele (§ 564a Satz 2 und 3):** Die höchste Fracht aus 800, 1200 und 1000 Cent ist 1200 Cent; ohne eingegebene Fracht, ohne Behalten der Güter oder mit Kenntnis ist kein Betrag bestimmt (`none`); ans Land setzen und über Bord werfen nach den Voraussetzungen ohne Kenntnis, Gefährdung und Notwendigkeit. -/
theorem fracht_564a_beispiele :
    frachtFuerBehalteneGueter ⟨false, false, false⟩ true [800, 1200, 1000] = some 1200 ∧
    frachtFuerBehalteneGueter ⟨false, false, false⟩ true [] = none ∧
    frachtFuerBehalteneGueter ⟨false, false, false⟩ false [800] = none ∧
    frachtFuerBehalteneGueter ⟨false, true, false⟩ true [800] = none ∧
    ansLandSetzenOhneKenntnis ⟨false, false, false⟩ = .ja ∧ ansLandSetzenOhneKenntnis ⟨false, false, true⟩ = .offen ∧
    ueberBordWerfenOhneKenntnis ⟨false, false, false⟩ .ja .ja = .ja ∧ ueberBordWerfenOhneKenntnis ⟨false, false, false⟩ .ja .nein = .offen ∧
    ueberBordWerfenOhneKenntnis ⟨false, false, false⟩ .nein .ja = .offen ∧ ueberBordWerfenOhneKenntnis ⟨true, false, false⟩ .ja .ja = .offen := by decide

/-! ## § 564b: Gefährliche Güter -/

/-- Wie der Schiffer mit gefährlichen Gütern verfahren darf (§ 564b Abs 1 Satz 2). -/
inductive Massnahme where
  | ausschiffen
  | vernichten
  | unschaedlichMachen
  /-- Eine andere Maßnahme: § 564b sagt nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- § 564b Abs 1 Satz 1: Werden entzündliche, explosive oder sonst gefährliche Güter an Bord gebracht, ohne dass der Schiffer von ihnen oder ihrer gefährlichen Art oder Beschaffenheit Kenntnis erlangt hat, so haftet der Befrachter oder der Ablader nach § 564, auch ohne dass ihn ein Verschulden trifft: Ohne Kenntnis haftet er dem Verfrachter und den übrigen Personen, wenn die Güter gefährlich sind und Schaden entsteht, gleichgültig, ob ihn ein Verschulden trifft; mit Kenntnis, für andere Personen und andere Haftende sagt der Satz nichts (`offen`).
    @key p564b/abs1/satz1 -/
def haftungGefaehrlicheGueter (h : Haftender) (g : Geschaedigter) (k : Kenntnis) (gefaehrlich schaden : Wertung) (_verschulden : Wertung) : Wertung :=
  if h = .andere || k.liegtVor then .offen
  else
    match g with
    | .andere => .offen
    | _ => Wertung.und gefaehrlich schaden

/-- Entfaltet die Definition (`rfl`): Das Verschulden geht nicht in `haftungGefaehrlicheGueter` ein (§ 564b Abs 1 Satz 1, ‚auch ohne dass ihn ein Verschulden trifft‘: vom Text verlangte Unerheblichkeit). -/
theorem verschulden_unerheblich (h : Haftender) (g : Geschaedigter) (k : Kenntnis) (a s v v' : Wertung) :
    haftungGefaehrlicheGueter h g k a s v = haftungGefaehrlicheGueter h g k a s v' := rfl

/-- **Befund (§ 564b Abs 1 Satz 1):** Die Haftung ist feststehend genau, wenn niemand Kenntnis hat, die Güter gefährlich sind und Schaden entsteht. -/
theorem gefaehrlich_gdw (h : Haftender) (g : Geschaedigter) (k : Kenntnis) (a s v : Wertung)
    (hh : h ≠ .andere) (hg : g ≠ .andere) :
    haftungGefaehrlicheGueter h g k a s v = .ja ↔ k.liegtVor = false ∧ a = .ja ∧ s = .ja := by
  cases h <;> cases g <;> cases hk : k.liegtVor <;> simp_all [haftungGefaehrlicheGueter, und_ja_beide]

/-- § 564b Abs 1 Satz 2: Der Schiffer ist in diesem Fall befugt, die Güter jederzeit und an jedem beliebigen Ort auszuschiffen, zu vernichten oder sonst unschädlich zu machen: Bei gefährlichen Gütern ohne Kenntnis `ja` für die drei Maßnahmen, ohne Eingabe von Zeit und Ort; sonst `offen`.
    @key p564b/abs1/satz2 -/
def befugtBeiGefaehrlichenGuetern (k : Kenntnis) (gefaehrlich : Wertung) (m : Massnahme) : Wertung :=
  if k.liegtVor then .offen
  else
    match m with
    | .andere => .offen
    | _ => nurJa gefaehrlich

/-- § 564b Abs 2 Satz 1: Hat der Schiffer der Abladung in Kenntnis der gefährlichen Art oder Beschaffenheit der Güter zugestimmt, so ist er berechtigt, in gleicher Weise zu verfahren, wenn die Güter das Schiff oder die übrige Ladung gefährden: Bei Zustimmung in Kenntnis (§ 564c) und feststehender Gefährdung `ja` für die drei Maßnahmen; sonst `offen`.
    @key p564b/abs2/satz1 -/
def befugtNachZustimmung (k : Kenntnis) (schifferHatZugestimmt : Bool) (gefaehrden : Wertung) (m : Massnahme) : Wertung :=
  if !k.liegtVor || !schifferHatZugestimmt then .offen
  else
    match m with
    | .andere => .offen
    | _ => nurJa gefaehrden

/-- § 564b Abs 2 Satz 2: Auch in diesem Fall ist der Verfrachter und der Schiffer zum Ersatz des Schadens nicht verpflichtet: Hat der Schiffer in Kenntnis zugestimmt, die Güter gefährden das Schiff oder die Ladung feststehend und verfährt er in gleicher Weise (Eingabe), sind Verfrachter und Schiffer zum Ersatz nicht verpflichtet (`nein`); sonst sagt der Satz nichts (`offen`).
    @key p564b/abs2/satz2 -/
def ersatzpflichtVerfrachterUndSchiffer (k : Kenntnis) (schifferHatZugestimmt : Bool) (gefaehrden : Wertung) (verfaehrtInGleicherWeise : Bool) : Wertung :=
  if k.liegtVor && schifferHatZugestimmt && gefaehrden = .ja && verfaehrtInGleicherWeise then .nein else .offen

/-- **Befund (§ 564b Abs 1 Satz 2, Abs 2):** Ohne Kenntnis darf der Schiffer gefährliche Güter ausschiffen, vernichten oder unschädlich machen; nach Zustimmung in Kenntnis bei Gefährdung ebenso, und dann sind Verfrachter und Schiffer zum Ersatz nicht verpflichtet; im Fall des Absatzes 1 sagt der Text zum Ersatz nichts. -/
theorem ersatz_564b_gdw (k : Kenntnis) (z : Bool) (g : Wertung) (v : Bool) :
    (ersatzpflichtVerfrachterUndSchiffer k z g v = .nein ↔ k.liegtVor = true ∧ z = true ∧ g = .ja ∧ v = true) ∧
    ersatzpflichtVerfrachterUndSchiffer k z g v ≠ .ja ∧
    (k.liegtVor = false → ersatzpflichtVerfrachterUndSchiffer k z g v = .offen) := by
  cases hk : k.liegtVor <;> cases z <;> cases g <;> cases v <;> simp [ersatzpflichtVerfrachterUndSchiffer, hk]

/-- **Beispiele (§ 564b):** Die Haftung ohne Kenntnis bei gefährlichen Gütern mit Schaden (auch ohne Verschulden), Fälle mit Kenntnis, anderen Haftenden und anderen Personen (`offen`); die Befugnisse nach Absatz 1 Satz 2 und Absatz 2 Satz 1 für die drei Maßnahmen und die Ersatzfreiheit nach Absatz 2 Satz 2 mit Kenntnis, Zustimmung, Gefährdung und gleicher Verfahrensweise. -/
theorem gefaehrliche_gueter_beispiele :
    haftungGefaehrlicheGueter .befrachter .verfrachter ⟨false, false, false⟩ .ja .ja .nein = .ja ∧
    haftungGefaehrlicheGueter .ablader .uebrigePersonenNach512 ⟨false, false, false⟩ .ja .ja .ja = .ja ∧
    haftungGefaehrlicheGueter .befrachter .verfrachter ⟨false, false, false⟩ .nein .ja .nein = .nein ∧
    haftungGefaehrlicheGueter .befrachter .verfrachter ⟨false, false, false⟩ .ja .offen .nein = .offen ∧
    haftungGefaehrlicheGueter .befrachter .verfrachter ⟨true, false, false⟩ .ja .ja .nein = .offen ∧
    haftungGefaehrlicheGueter .befrachter .andere ⟨false, false, false⟩ .ja .ja .nein = .offen ∧
    haftungGefaehrlicheGueter .andere .verfrachter ⟨false, false, false⟩ .ja .ja .nein = .offen ∧
    befugtBeiGefaehrlichenGuetern ⟨false, false, false⟩ .ja .ausschiffen = .ja ∧
    befugtBeiGefaehrlichenGuetern ⟨false, false, false⟩ .ja .vernichten = .ja ∧
    befugtBeiGefaehrlichenGuetern ⟨false, false, false⟩ .ja .unschaedlichMachen = .ja ∧
    befugtBeiGefaehrlichenGuetern ⟨false, false, false⟩ .ja .andere = .offen ∧
    befugtBeiGefaehrlichenGuetern ⟨false, false, false⟩ .offen .ausschiffen = .offen ∧
    befugtBeiGefaehrlichenGuetern ⟨true, false, false⟩ .ja .ausschiffen = .offen ∧
    befugtNachZustimmung ⟨true, false, false⟩ true .ja .vernichten = .ja ∧ befugtNachZustimmung ⟨false, true, false⟩ true .ja .ausschiffen = .ja ∧
    befugtNachZustimmung ⟨true, false, false⟩ true .nein .vernichten = .offen ∧ befugtNachZustimmung ⟨true, false, false⟩ false .ja .vernichten = .offen ∧
    befugtNachZustimmung ⟨false, false, false⟩ true .ja .vernichten = .offen ∧ befugtNachZustimmung ⟨true, false, false⟩ true .ja .andere = .offen ∧
    ersatzpflichtVerfrachterUndSchiffer ⟨true, false, false⟩ true .ja true = .nein ∧ ersatzpflichtVerfrachterUndSchiffer ⟨true, false, false⟩ true .ja false = .offen ∧
    ersatzpflichtVerfrachterUndSchiffer ⟨false, false, false⟩ true .ja true = .offen ∧ ersatzpflichtVerfrachterUndSchiffer ⟨true, false, false⟩ true .offen true = .offen := by decide

/-- **Beispiele (§§ 562 bis 564):** Annahmepflicht bei Art oder Gattung, angebotenen Gütern, selbem Hafen und nicht erschwerter Lage (und die Fälle, in denen sie `offen` bleibt oder bei speziell bezeichneten Gütern `nein` ist); Verantwortlichkeit für Maß, Zahl, Gewicht und Merkzeichen; Haftung für Angaben (dem Verfrachter ohne, den übrigen Personen nur mit Verschulden, für Art und Beschaffenheit `offen`); Haftung nach § 564; Beschlagnahme und Befugnisse des Schiffers. -/
theorem angaben_beispiele :
    annahmepflichtAndereGueter .nachArtOderGattung true true .nein = .ja ∧ annahmepflichtAndereGueter .speziell true true .nein = .nein ∧
    annahmepflichtAndereGueter .nachArtOderGattung true true .ja = .offen ∧ annahmepflichtAndereGueter .nachArtOderGattung true false .nein = .offen ∧
    annahmepflichtAndereGueter .nachArtOderGattung false true .nein = .offen ∧ annahmepflichtAndereGueter .nachArtOderGattung true true .offen = .offen ∧
    verantwortlichFuerRichtigkeit .befrachter .massZahlGewicht = .ja ∧ verantwortlichFuerRichtigkeit .ablader .merkzeichen = .ja ∧
    verantwortlichFuerRichtigkeit .befrachter .artBeschaffenheit = .offen ∧ verantwortlichFuerRichtigkeit .andere .massZahlGewicht = .offen ∧
    haftungWegenAngaben .befrachter .verfrachter .massZahlGewicht .ja .ja .nein = .ja ∧
    haftungWegenAngaben .befrachter .uebrigePersonenNach512 .merkzeichen .ja .ja .nein = .nein ∧
    haftungWegenAngaben .ablader .uebrigePersonenNach512 .massZahlGewicht .ja .ja .ja = .ja ∧
    haftungWegenAngaben .ablader .uebrigePersonenNach512 .massZahlGewicht .ja .ja .offen = .offen ∧
    haftungWegenAngaben .befrachter .verfrachter .massZahlGewicht .nein .ja .ja = .nein ∧
    haftungWegenAngaben .befrachter .andere .massZahlGewicht .ja .ja .ja = .offen ∧
    haftungWegenAngaben .andere .verfrachter .massZahlGewicht .ja .ja .ja = .offen ∧
    haftungWegenAngaben .befrachter .verfrachter .artBeschaffenheit .ja .ja .ja = .offen ∧
    haftungWegenAngaben .ablader .uebrigePersonenNach512 .andere .ja .ja .ja = .offen ∧
    haftungNach564 .befrachter .verfrachter .unrichtigeAngabeArtBeschaffenheit false .ja .ja .ja = .ja ∧
    haftungNach564 .befrachter .verfrachter .kriegskonterbande false .ja .ja .nein = .nein ∧
    haftungNach564 .ablader .uebrigePersonenNach512 .verbotenesGut true .ja .ja .ja = .ja ∧
    haftungNach564 .ablader .verfrachter .uebertretungDerVorschriften true .ja .ja .ja = .offen ∧
    haftungNach564 .befrachter .verfrachter .sonstiger false .ja .ja .ja = .offen ∧ haftungNach564 .befrachter .andere .kriegskonterbande false .ja .ja .ja = .offen ∧
    haftungNach564 .andere .verfrachter .kriegskonterbande false .ja .ja .ja = .offen ∧
    haftungNach564 .befrachter .verfrachter .kriegskonterbande false .ja .ja .offen = .offen ∧
    verweigerungWegenBeschlagnahmeBerechtigt true = .nein ∧ verweigerungWegenBeschlagnahmeBerechtigt false = .offen ∧
    ansLandSetzenBefugt .ja = .ja ∧ ansLandSetzenBefugt .nein = .offen ∧ ansLandSetzenBefugt .offen = .offen ∧
    ueberBordWerfenBefugt .ja .ja = .ja ∧ ueberBordWerfenBefugt .ja .nein = .offen ∧ ueberBordWerfenBefugt .nein .ja = .offen := by decide

end AustrianLawLean.UGB.GueterAngabenGefaehrlicheGueter

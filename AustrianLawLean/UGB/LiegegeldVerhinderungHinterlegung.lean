import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz
import AustrianLawLean.UGB.UmladungVerdeckLadezeit
import AustrianLawLean.UGB.LiegegeldLadezeitBerechnung
import AustrianLawLean.UGB.LoeschplatzLoeschzeitUeberliegezeit

/-!
# Seehandel: Liegegeld bei Verhinderung, abweichendes Ortsrecht, Hinterlegung und Ausdehnung auf Teil und Raum (§§ 598 bis 603 UGB)

Fassung: RIS, geltende Fassung vom 18. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 598 (`NOR12022132`), § 599 (`NOR12022133`), § 600 (`NOR12022134`), § 601 (`NOR12022135`), § 602 (`NOR12022136`), § 603 (`NOR12022137`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘, im Anschluss an Löschplatz, Anzeige, Löschzeit und Überliegezeit (§§ 592 bis 597, Modul zu Löschplatz, Löschzeit und Überliegezeit); Inkrafttreten laut RIS: 1. 3. 1939. Die Vorschriften spiegeln § 574 bis § 576 (Modul zu Liegegeld und Berechnung der Ladezeit). **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung (RIS, 18. 12. 2026):** Der RIS-Text der §§ 598 bis 603 trägt keinen Aufhebungs- und keinen Derogationsvermerk; die Konsolidierung nennt keine spätere Änderung. Zur Geltung des Fünften Buches insgesamt gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10, §§ 474 bis 480) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen), kein authentischer Text, Vermerke ‚aufgehoben‘ nur bei § 474 und ‚derogiert‘ bei § 521 und § 566 Abs 2. Das Modell rechnet nach dem RIS-Text. Modelliert ist: wann bei Verhinderung Liegegeld gebührt (§ 598), der Vorrang abweichender Verordnungen und Ortsgebräuche (§ 599), der ausbedungene Endtag der Löschung (§ 600), die Befugnis und die Pflicht des Schiffers, Güter zu hinterlegen, und die Verständigung des Befrachters (§ 601), das Liegegeld und der höhere Schaden bei Überschreitung der Löschzeit durch Säumnis oder Hinterlegung (§ 602) und die Ausdehnung der §§ 594 bis 602 auf Teil und Raum (§ 603). Wo der Text schweigt, ist das Ergebnis `offen` oder `none`, nie ‚nein‘; ‚nein‘ steht nur, wo der Text es bestimmt oder eine notwendige Bedingung feststehend fehlt.

Zitate:
* **§ 598 UGB:**
  * § 598 Satz 1: „Für die Tage, die der Verfrachter wegen der Verhinderung der Beförderung jeder Art von Ladung von dem Schiffe an das Land länger warten muß, gebührt ihm Liegegeld, selbst wenn die Verhinderung während der Löschzeit eintritt.“
  * § 598 Satz 2: „Dagegen ist für die Tage, die er wegen Verhinderung der Ausladung aus dem Schiffe länger warten muß, Liegegeld nicht zu entrichten, selbst wenn die Verhinderung während der Überliegezeit eintritt.“
* **§ 599 UGB:**
  * § 599: „Sind für die Dauer der Löschzeit nach § 595 die örtlichen Verordnungen oder der Ortsgebrauch maßgebend, so kommen bei der Berechnung der Löschzeit die Vorschriften der §§ 597, 598 nur insoweit zur Anwendung, als die örtlichen Verordnungen oder der Ortsgebrauch nichts Abweichendes bestimmen.“
* **§ 600 UGB:**
  * § 600: „Hat sich der Verfrachter ausbedungen, daß die Löschung bis zu einem bestimmten Tage beendigt sein muß, so wird er durch die Verhinderung der Beförderung jeder Art von Ladung von dem Schiffe an das Land (§ 597, Abs. 2, Nr. 1) zum längeren Warten nicht verpflichtet.“
* **§ 601 UGB:**
  * § 601 Abs 1: „Wenn sich der Empfänger zur Abnahme der Güter bereit erklärt, die Abnahme aber über die von ihm einzuhaltenden Fristen verzögert, so ist der Schiffer befugt, die Güter unter Benachrichtigung des Empfängers in einem öffentlichen Lagerhaus oder sonst in sicherer Weise zu hinterlegen.“
  * § 601 Abs 2: „Der Schiffer ist verpflichtet, in dieser Weise zu verfahren und zugleich den Befrachter davon in Kenntnis zu setzen, wenn der Empfänger die Annahme der Güter verweigert oder sich über die Annahme auf die im § 594 vorgeschriebene Anzeige nicht erklärt oder wenn der Empfänger nicht zu ermitteln ist.“
* **§ 602 UGB:**
  * § 602: „Soweit durch die Säumnis des Empfängers oder durch das Hinterlegungsverfahren die Löschzeit ohne Verschulden des Schiffers überschritten wird, hat der Verfrachter Anspruch auf Liegegeld (§ 594), unbeschadet des Rechtes, für diese Zeit, soweit sie keine vertragsmäßige Überliegezeit ist, einen höheren Schaden geltend zu machen.“
* **§ 603 UGB:**
  * § 603: „Die Vorschriften der §§ 594 bis 602 kommen auch zur Anwendung, wenn ein verhältnismäßiger Teil oder ein bestimmt bezeichneter Raum des Schiffes verfrachtet ist.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 598, § 599, § 600, § 601, § 602 und § 603 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §598“ bis „UGB §603“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 598 sagt nichts für den Fall, dass an demselben Tag die Beförderung jeder Art von Ladung an das Land und die Ausladung verhindert sind: Satz 1 gibt dann Liegegeld, Satz 2 verneint es. Das Modell gibt dann `offen` (wie bei § 574; Satz `liegegeld_598_beide_offen`). Ob die Verhinderung in die Löschzeit oder die Überliegezeit fällt, ändert nichts (‚selbst wenn‘).
* § 599 sagt, die §§ 597 und 598 kämen ‚nur insoweit‘ zur Anwendung, als die Verordnungen oder der Ortsgebrauch nichts Abweichendes bestimmen: Wie weit eine abweichende Bestimmung reicht, bestimmt der Text nicht; das Modell nimmt die Wertung ‚weicht ab‘ als Eingabe für die Frage selbst und rechnet keine Teilanwendung. Bei Vertrag oder angemessener Frist als Quelle sagt § 599 nichts (`offen`).
* § 600 betrifft den Fall, dass der Verfrachter ausbedungen hat, die Löschung müsse bis zu einem bestimmten Tag beendet sein. Was ohne einen solchen Endtag gilt, sagt der Paragraph nicht; das Modell gibt dann `offen`.
* § 601 Abs 1 spricht von Fristen, ‚die von ihm einzuhaltenden‘, ohne sie zu nennen (Löschzeit, Überliegezeit oder eine vereinbarte Frist); das Modell nimmt die Verzögerung als Wertung. ‚Unter Benachrichtigung des Empfängers‘ und ‚in sicherer Weise‘ sind Art und Weise der Hinterlegung: Das Modell verlangt beides als Voraussetzung der Befugnis (je eine Wertung). Wann der Empfänger ‚nicht zu ermitteln‘ ist, sagt der Text nicht; Wertung der Eingabe.
* § 601 Abs 2 nennt drei Gründe (Weigerung, keine Erklärung auf die Anzeige nach § 594, Empfänger nicht zu ermitteln), die ‚oder‘ verbunden sind; jeder allein löst die Pflicht aus. Ob der Schiffer in den Fällen des Abs 1 auch verpflichtet sein kann, regelt der Text nicht; das Modell gibt für Abs 1 nur die Befugnis, für Abs 2 nur die Pflicht. Die Benachrichtigung des Befrachters gehört zu den Pflichten des Abs 2 (‚zugleich‘).
* § 602 sagt, der Verfrachter habe ‚unbeschadet des Rechtes, für diese Zeit, soweit sie keine vertragsmäßige Überliegezeit ist, einen höheren Schaden geltend zu machen‘ Anspruch auf Liegegeld. **Lesart des Modells:** Für die Zeit innerhalb einer vertragsmäßigen Überliegezeit gebührt Liegegeld, für die übrige Zeit gibt es Liegegeld und, ‚unbeschadet‘, einen höheren Schaden (Satz `anspruch_602_gdw`). Ob der höhere Schaden das Liegegeld ersetzt (der größere der beiden Beträge) oder ergänzt (Liegegeld und Schaden nebeneinander), sagt der Text nicht (anders § 581 Abs 2 Satz 2 mit ‚soweit der letztere den Betrag dieses Liegegeldes übersteigt‘); das Modell entscheidet es nicht: Die Lesart (`Schadenslesart`) ist ein Pflichtparameter ohne Voreinstellung, und `lesarten_602_verschieden` zeigt, dass sie das Ergebnis ändert. Die §§ 598 bis 602 gelten nach ihrem Wortlaut nicht für Stückgüter, für die §§ 604 und 605 die Löschung gesondert regeln; die Funktionen dieses Moduls prüfen den Gegenstand nicht (anders `anzeigepflicht603`), der Aufrufer wendet sie nur auf das Schiff im ganzen, einen Teil oder einen Raum an.
* § 603 sagt, die §§ 594 bis 602 kämen ‚auch‘ bei Verfrachtung eines Teils oder bestimmt bezeichneten Raumes zur Anwendung; für das Schiff im ganzen gelten sie nach ihrem Wortlaut unmittelbar (§ 594 Abs 1), für Stückgüter regeln die §§ 604 und 605 die Löschung gesondert (Modul zur Abnahme von Stückgütern). Das Modell führt die Ausdehnung an der Anzeigepflicht nach § 594 Abs 1 vor (`anzeigepflicht_603_gdw`).

## Befunde

* **Verhinderung und Ortsrecht (`liegegeld_598_gdw`, `anwendung_599_gdw`, `warten_600_gdw`):** Bei Verhinderung der Beförderung jeder Art von Ladung an das Land gebührt Liegegeld, bei Verhinderung der Ausladung nicht, gleichgültig, ob die Verhinderung in die Löschzeit oder die Überliegezeit fällt; die §§ 597 und 598 weichen vor abweichenden Verordnungen und Ortsgebräuchen; bei ausbedungenem Endtag verpflichtet die Verhinderung der Beförderung nicht zum längeren Warten.
* **Hinterlegung (`hinterlegung_601_gdw`, `befugnis_601_gdw`):** Der Schiffer darf bei Bereiterklärung und verzögerter Abnahme unter Benachrichtigung in sicherer Weise hinterlegen; er muss es bei Weigerung, fehlender Erklärung auf die Anzeige oder nicht zu ermittelndem Empfänger und zugleich den Befrachter verständigen.
* **Überschreitung der Löschzeit (`liegegeld_602_gdw`, `anspruch_602_gdw`, `lesarten_602_verschieden`):** Bei Säumnis des Empfängers oder Hinterlegungsverfahren ohne Verschulden des Schiffers besteht Anspruch auf Liegegeld; außerhalb einer vertragsmäßigen Überliegezeit kommt ein höherer Schaden hinzu, ersetzend (der größere Betrag) oder ergänzend (Liegegeld und Schaden), je nach der vom Aufrufer gewählten Lesart.
* **Teil und Raum (`anwendbar_603_gdw`, `anzeigepflicht_603_gdw`):** Die §§ 594 bis 602 gelten auch bei Verfrachtung eines Teils oder Raumes; die Anzeigepflicht besteht dann wie beim Schiff im ganzen.

**Annahmen:**
* Beträge in ganzen Cent; das Liegegeld in Cent ist nur dann bekannt, wenn der Tagessatz angegeben ist (`none` sonst, nie null). Tatsachen (Vertragsgegenstand, Quelle der Löschzeit, Ausbedingung eines Endtags, Löschbereitschaft) sind Pflichteingaben ohne Voreinstellung; ungewisse Tatsachen und unbestimmte Rechtsbegriffe (Verhinderungen, Bereiterklärung, Verzögerung, Benachrichtigung, sichere Weise, Verschulden) sind Wertungen, ebenfalls Pflichteingaben ohne Vorgabewert (der Aufrufer übergibt `.offen`, wo nichts feststeht).
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; zur Geltung des Fünften Buches siehe den Absatz ‚Geltung‘ im Kopf.

## Nicht modelliert

* Die Höhe des Liegegeldes (Tagessatz nach § 572, Modul zu Liegegeld und Berechnung der Ladezeit), das Hinterlegungsverfahren im Einzelnen (öffentliches Lagerhaus, Kosten, Verwertung; die §§ 604 und 605 und das Gesetz über das Verfahren sind nicht Gegenstand), die Höhe eines Schadens, Inhalt und Reichweite örtlicher Verordnungen und die Pflichten des Schiffers über die der Hinterlegung hinaus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 598 bis 603 UGB (Seehandel, Frachtgeschäft: Liegegeld bei Verhinderung, Vorrang von Verordnung und Ortsgebrauch, ausbedungener Endtag, Hinterlegung, Liegegeld und Schaden bei Säumnis, Ausdehnung auf Teil und Raum) | `liegegeld_598_gdw`, `anwendung_599_gdw`, `warten_600_gdw`, `hinterlegung_601_gdw`, `anspruch_602_gdw`, `anzeigepflicht_603_gdw`

namespace AustrianLawLean.UGB.LiegegeldVerhinderungHinterlegung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Schiffer (nurJa)
open AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz (Vertragsgegenstand)
open AustrianLawLean.UGB.UmladungVerdeckLadezeit (Ladezeitquelle)
open AustrianLawLean.UGB.LoeschplatzLoeschzeitUeberliegezeit (anzeigepflichtLoeschbereit)

/-! ## § 598: Liegegeld bei Verhinderung -/

/-- In welchem Abschnitt die Verhinderung eintritt (§ 598: ‚selbst wenn‘). -/
inductive Zeitabschnitt where
  | loeschzeit
  | ueberliegezeit
  deriving DecidableEq, Repr

/-- § 598: Für die Tage, die der Verfrachter wegen Verhinderung der Beförderung jeder Art von Ladung von dem Schiffe an das Land länger warten muss, gebührt ihm Liegegeld, selbst wenn die Verhinderung während der Löschzeit eintritt (Satz 1: `ja`); für die Tage wegen Verhinderung der Ausladung aus dem Schiffe ist Liegegeld nicht zu entrichten, selbst wenn sie während der Überliegezeit eintritt (Satz 2: `nein`). Sind beide Verhinderungen oder keine feststehend, sagt der Text nichts (`offen`). Der Abschnitt (Löschzeit oder Überliegezeit) ist ohne Einfluss. Für Stückgüter gilt nach dem Wortlaut nicht § 598, sondern § 604; der Gegenstand wird hier nicht geprüft.
    @key p598/t1/satz1, p598/t1/satz2 -/
def liegegeldBeiVerhinderungLoeschen (befoerderungJederArt ausladung : Wertung) (_abschnitt : Zeitabschnitt) : Wertung :=
  match befoerderungJederArt, ausladung with
  | .ja, .nein => .ja
  | .nein, .ja => .nein
  | _, _ => .offen

/-- **Befund (§ 598):** Liegegeld gebührt genau, wenn nur die Beförderung jeder Art von Ladung verhindert ist, und gebührt nicht genau, wenn nur die Ausladung verhindert ist. -/
theorem liegegeld_598_gdw (b a : Wertung) (z : Zeitabschnitt) :
    (liegegeldBeiVerhinderungLoeschen b a z = .ja ↔ b = .ja ∧ a = .nein) ∧
    (liegegeldBeiVerhinderungLoeschen b a z = .nein ↔ b = .nein ∧ a = .ja) := by
  cases b <;> cases a <;> simp [liegegeldBeiVerhinderungLoeschen]

/-- Entfaltet die Definition (`rfl`): Ob die Verhinderung in die Löschzeit oder die Überliegezeit fällt, geht nicht in `liegegeldBeiVerhinderungLoeschen` ein (§ 598 ‚selbst wenn‘, vom Text verlangte Unerheblichkeit). -/
theorem liegegeld_598_abschnitt (b a : Wertung) :
    liegegeldBeiVerhinderungLoeschen b a .loeschzeit = liegegeldBeiVerhinderungLoeschen b a .ueberliegezeit := rfl

/-- **Befund (§ 598):** Sind an demselben Tag die Beförderung jeder Art von Ladung und die Ausladung verhindert, sagt der Text nichts: `offen`. -/
theorem liegegeld_598_beide_offen (z : Zeitabschnitt) : liegegeldBeiVerhinderungLoeschen .ja .ja z = .offen := by
  cases z <;> rfl

/-! ## § 599: Verordnung und Ortsgebrauch -/

/-- § 599: Sind für die Dauer der Löschzeit nach § 595 die örtlichen Verordnungen oder der Ortsgebrauch maßgebend, so kommen bei der Berechnung der Löschzeit die §§ 597, 598 nur insoweit zur Anwendung, als die Verordnungen oder der Ortsgebrauch nichts Abweichendes bestimmen. Die §§ 597, 598 gelten bei Verordnung oder Ortsgebrauch (`ja`), wenn die Bestimmungen feststehend nicht abweichen, und gelten nicht (`nein`), soweit eine abweichende Bestimmung feststeht; bei anderer Quelle sagt § 599 nichts (`offen`).
    @key p599/t1 -/
def anwendungDer597Und598 (quelle : Ladezeitquelle) (weichtAb : Wertung) : Wertung :=
  match quelle with
  | .verordnung => Wertung.nicht weichtAb
  | .ortsgebrauch => Wertung.nicht weichtAb
  | _ => .offen

/-- **Befund (§ 599):** Bei Verordnung oder Ortsgebrauch gelten die §§ 597, 598 genau, wenn keine abweichende Bestimmung besteht, und gelten nicht genau, wenn eine besteht; bei Vertrag oder angemessener Frist sagt § 599 nichts. -/
theorem anwendung_599_gdw (q : Ladezeitquelle) (w : Wertung) :
    (anwendungDer597Und598 q w = .ja ↔ (q = .verordnung ∨ q = .ortsgebrauch) ∧ w = .nein) ∧
    (anwendungDer597Und598 q w = .nein ↔ (q = .verordnung ∨ q = .ortsgebrauch) ∧ w = .ja) ∧
    ((q = .vertrag ∨ q = .angemesseneFrist) → anwendungDer597Und598 q w = .offen) := by
  cases q <;> cases w <;> simp [anwendungDer597Und598, Wertung.nicht]

/-! ## § 600: Ausbedungener Endtag -/

/-- § 600: Hat sich der Verfrachter ausbedungen, dass die Löschung bis zu einem bestimmten Tage beendigt sein muss, so wird er durch die Verhinderung der Beförderung jeder Art von Ladung von dem Schiffe an das Land (§ 597 Abs 2 Z 1) zum längeren Warten nicht verpflichtet (`nein`); ohne ausbedungenen Endtag oder ohne feststehende Verhinderung sagt der Text nichts (`offen`).
    @key p600/t1 -/
def laengeresWartenDurchVerhinderungLoeschen (endtagAusbedungen : Bool) (befoerderungJederArtVerhindert : Wertung) : Wertung :=
  if endtagAusbedungen ∧ befoerderungJederArtVerhindert = .ja then .nein else .offen

/-- **Befund (§ 600):** Zum längeren Warten verpflichtet die Verhinderung nicht genau, wenn der Endtag ausbedungen und die Beförderung jeder Art von Ladung feststehend verhindert ist; sonst `offen`, nie `ja`. -/
theorem warten_600_gdw (b : Bool) (w : Wertung) :
    (laengeresWartenDurchVerhinderungLoeschen b w = .nein ↔ b = true ∧ w = .ja) ∧ laengeresWartenDurchVerhinderungLoeschen b w ≠ .ja := by
  cases b <;> cases w <;> simp [laengeresWartenDurchVerhinderungLoeschen]

/-! ## § 601: Hinterlegung -/

/-- § 601 Abs 1: Wenn sich der Empfänger zur Abnahme der Güter bereit erklärt, die Abnahme aber über die von ihm einzuhaltenden Fristen verzögert, so ist der Schiffer befugt, die Güter unter Benachrichtigung des Empfängers in einem öffentlichen Lagerhaus oder sonst in sicherer Weise zu hinterlegen: Die Befugnis besteht (`ja`), wenn Bereiterklärung, Verzögerung, Benachrichtigung und sichere Weise feststehen; sonst `offen`, nie `nein` (Abs 2 und das Gesetz sagen anderswo mehr). Für Stückgüter gilt § 604 Abs 2; der Gegenstand wird hier nicht geprüft.
    @key p601/abs1 -/
def hinterlegungBefugt (empfaengerBereit abnahmeVerzoegert benachrichtigtEmpfaenger sichereWeise : Wertung) : Wertung :=
  nurJa (Wertung.und empfaengerBereit (Wertung.und abnahmeVerzoegert (Wertung.und benachrichtigtEmpfaenger sichereWeise)))

/-- § 601 Abs 2 (erster Teil): Der Schiffer ist verpflichtet, in dieser Weise zu verfahren (also zu hinterlegen), wenn der Empfänger die Annahme der Güter verweigert oder sich über die Annahme auf die im § 594 vorgeschriebene Anzeige nicht erklärt oder wenn der Empfänger nicht zu ermitteln ist: Jeder der drei Gründe allein genügt; die Pflicht besteht (`ja`), sobald einer feststeht; sonst `offen`, nie `nein`.
    @key p601/abs2 -/
def hinterlegungspflicht (annahmeVerweigert keineErklaerungAufAnzeige empfaengerNichtZuErmitteln : Wertung) : Wertung :=
  nurJa (Wertung.oder annahmeVerweigert (Wertung.oder keineErklaerungAufAnzeige empfaengerNichtZuErmitteln))

/-- § 601 Abs 2 (zweiter Teil): Der Schiffer hat ‚zugleich‘ den Befrachter davon in Kenntnis zu setzen: Die Pflicht besteht unter denselben Voraussetzungen wie die Hinterlegungspflicht (`ja`, sobald einer der drei Gründe feststeht); sonst `offen`.
    @key p601/abs2 -/
def befrachterVerstaendigungspflicht (annahmeVerweigert keineErklaerungAufAnzeige empfaengerNichtZuErmitteln : Wertung) : Wertung :=
  nurJa (Wertung.oder annahmeVerweigert (Wertung.oder keineErklaerungAufAnzeige empfaengerNichtZuErmitteln))

/-- **Befund (§ 601):** Die Befugnis besteht genau, wenn alle vier Voraussetzungen feststehen; die Pflicht zur Hinterlegung besteht genau, wenn einer der drei Gründe feststeht; die Pflicht zur Verständigung des Befrachters besteht zugleich mit ihr; beide sind nie `nein`. -/
theorem hinterlegung_601_gdw (a b c d : Wertung) :
    (hinterlegungBefugt a b c d = .ja ↔ a = .ja ∧ b = .ja ∧ c = .ja ∧ d = .ja) ∧ hinterlegungBefugt a b c d ≠ .nein ∧
    (hinterlegungspflicht a b c = .ja ↔ a = .ja ∨ b = .ja ∨ c = .ja) ∧ hinterlegungspflicht a b c ≠ .nein ∧
    befrachterVerstaendigungspflicht a b c = hinterlegungspflicht a b c := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · cases a <;> cases b <;> cases c <;> cases d <;> simp [hinterlegungBefugt, nurJa, Wertung.und]
  · cases a <;> cases b <;> cases c <;> cases d <;> simp [hinterlegungBefugt, nurJa, Wertung.und]
  · cases a <;> cases b <;> cases c <;> simp [hinterlegungspflicht, nurJa, Wertung.oder]
  · cases a <;> cases b <;> cases c <;> simp [hinterlegungspflicht, nurJa, Wertung.oder]
  · rfl

/-- **Befund (§ 601 Abs 1 und 2):** Keine einzelne Voraussetzung der Befugnis genügt allein: Fehlt eine feststehend, ist die Befugnis nie `ja`; die Pflicht aus Abs 2 besteht auch ohne Bereiterklärung des Empfängers (Weigerung allein genügt). -/
theorem befugnis_601_gdw (a b c d : Wertung) :
    (a ≠ .ja → hinterlegungBefugt a b c d ≠ .ja) ∧ (b ≠ .ja → hinterlegungBefugt a b c d ≠ .ja) ∧
    (c ≠ .ja → hinterlegungBefugt a b c d ≠ .ja) ∧ (d ≠ .ja → hinterlegungBefugt a b c d ≠ .ja) ∧
    (∀ x y, hinterlegungspflicht .ja x y = .ja) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_, fun x y => ?_⟩
  · cases a <;> cases b <;> cases c <;> cases d <;> simp_all [hinterlegungBefugt, nurJa, Wertung.und]
  · cases a <;> cases b <;> cases c <;> cases d <;> simp_all [hinterlegungBefugt, nurJa, Wertung.und]
  · cases a <;> cases b <;> cases c <;> cases d <;> simp_all [hinterlegungBefugt, nurJa, Wertung.und]
  · cases a <;> cases b <;> cases c <;> cases d <;> simp_all [hinterlegungBefugt, nurJa, Wertung.und]
  · cases x <;> cases y <;> simp [hinterlegungspflicht, nurJa, Wertung.oder]

/-! ## § 602: Überschreitung der Löschzeit -/

/-- § 602 (erster Teil): Soweit durch die Säumnis des Empfängers oder durch das Hinterlegungsverfahren die Löschzeit ohne Verschulden des Schiffers überschritten wird, hat der Verfrachter Anspruch auf Liegegeld (§ 594): Der Anspruch besteht (`ja`), wenn die Löschzeit überschritten ist, Säumnis oder Hinterlegungsverfahren die Ursache ist und ein Verschulden des Schiffers feststehend fehlt; sonst `offen`, nie `nein`. Für Stückgüter gilt § 604 Abs 3; der Gegenstand wird hier nicht geprüft.
    @key p602/t1 -/
def liegegeldAnspruchUeberschreitung (loeschzeitUeberschritten saeumnisEmpfaenger hinterlegungsverfahren verschuldenSchiffer : Wertung) : Wertung :=
  nurJa (Wertung.und loeschzeitUeberschritten
    (Wertung.und (Wertung.oder saeumnisEmpfaenger hinterlegungsverfahren) (Wertung.nicht verschuldenSchiffer)))

/-- Wie ein höherer Schaden zum Liegegeld steht (§ 602 und § 604 Abs 3: ‚unbeschadet des Rechtes, einen höheren Schaden geltend zu machen‘): Der Text sagt nicht, ob der höhere Schaden das Liegegeld ersetzt (es gebührt der größere der beiden Beträge) oder ergänzt (Liegegeld und Schaden nebeneinander). Der Aufrufer wählt die Lesart; das Modell entscheidet sie nicht. -/
inductive Schadenslesart where
  /-- Der höhere Schaden ersetzt das Liegegeld: der größere der beiden Beträge. -/
  | ersetzt
  /-- Der Schaden ergänzt das Liegegeld: beide Beträge zusammen. -/
  | ergaenzt
  deriving DecidableEq, Repr

/-- Der Betrag aus Liegegeld und Schaden nach der gewählten Lesart (Cent): ersetzend der größere, ergänzend die Summe. -/
def liegegeldUndSchaden (l : Schadenslesart) (liegegeldCent schadenCent : Nat) : Nat :=
  match l with
  | .ersetzt => max liegegeldCent schadenCent
  | .ergaenzt => liegegeldCent + schadenCent

/-- § 602 (zweiter Teil): Der Verfrachter kann unbeschadet des Anspruchs auf Liegegeld für diese Zeit, soweit sie keine vertragsmäßige Überliegezeit ist, einen höheren Schaden geltend machen. Der Betrag in Cent: Für die Tage innerhalb einer vertragsmäßigen Überliegezeit das Liegegeld (Tage mal Tagessatz), für die übrigen Tage Liegegeld (Tage mal Tagessatz) und nachgewiesener Schaden nach der gewählten Lesart (`Schadenslesart`: ersetzt oder ergänzt, siehe Wortlautfragen); ohne angegebenen Tagessatz nicht angegeben (`none`).
    @key p602/t1 -/
def anspruchUeberschreitung (l : Schadenslesart) (tageVertraglicheUeberliegezeit tageAusserhalb : Nat) (tagessatzCent : Option Nat) (schadenAusserhalbCent : Nat) : Option Nat :=
  tagessatzCent.map fun s => tageVertraglicheUeberliegezeit * s + liegegeldUndSchaden l (tageAusserhalb * s) schadenAusserhalbCent

/-- **Befund (§ 602):** Der Anspruch auf Liegegeld besteht genau, wenn die Löschzeit überschritten ist, die Ursache feststeht (Säumnis oder Hinterlegungsverfahren) und kein Verschulden des Schiffers vorliegt; er ist nie `nein`. -/
theorem liegegeld_602_gdw (u s h v : Wertung) :
    (liegegeldAnspruchUeberschreitung u s h v = .ja ↔ u = .ja ∧ (s = .ja ∨ h = .ja) ∧ v = .nein) ∧
    liegegeldAnspruchUeberschreitung u s h v ≠ .nein := by
  refine ⟨?_, ?_⟩
  · cases u <;> cases s <;> cases h <;> cases v <;> simp [liegegeldAnspruchUeberschreitung, nurJa, Wertung.und, Wertung.oder, Wertung.nicht]
  · cases u <;> cases s <;> cases h <;> cases v <;> simp [liegegeldAnspruchUeberschreitung, nurJa, Wertung.und, Wertung.oder, Wertung.nicht]

/-- **Befund (§ 602):** Nach beiden Lesarten ist der Anspruch mindestens das Liegegeld für alle Tage; ersetzend bleibt es beim Liegegeld, wenn der Schaden außerhalb der vertragsmäßigen Überliegezeit nicht höher ist, und ein höherer Schaden gibt genau diesen Betrag für die Tage außerhalb; ergänzend kommt der Schaden zum Liegegeld hinzu; ohne Tagessatz ist der Betrag nicht angegeben. -/
theorem anspruch_602_gdw (l : Schadenslesart) (tv ta s x : Nat) :
    (∀ r, anspruchUeberschreitung l tv ta (some s) x = some r → (tv + ta) * s ≤ r) ∧
    (x ≤ ta * s → anspruchUeberschreitung .ersetzt tv ta (some s) x = some ((tv + ta) * s)) ∧
    (ta * s ≤ x → anspruchUeberschreitung .ersetzt tv ta (some s) x = some (tv * s + x)) ∧
    anspruchUeberschreitung .ergaenzt tv ta (some s) x = some ((tv + ta) * s + x) ∧
    anspruchUeberschreitung l tv ta none x = none := by
  refine ⟨fun r hr => ?_, fun h => ?_, fun h => ?_, ?_, rfl⟩
  · cases l <;> simp only [anspruchUeberschreitung, liegegeldUndSchaden, Option.map_some, Option.some.injEq] at hr <;> rw [Nat.add_mul] <;> omega
  · simp only [anspruchUeberschreitung, liegegeldUndSchaden, Option.map_some, Option.some.injEq]
    rw [Nat.add_mul]
    congr 1
    omega
  · simp only [anspruchUeberschreitung, liegegeldUndSchaden, Option.map_some, Option.some.injEq]
    congr 1
    omega
  · simp only [anspruchUeberschreitung, liegegeldUndSchaden, Option.map_some, Option.some.injEq]
    rw [Nat.add_mul]
    omega

/-- **Befund (§ 602 und § 604 Abs 3, Lesarten):** Ersetzend und ergänzend ergeben denselben Betrag genau, wenn Liegegeld oder Schaden null ist; sind beide größer als null, ist die ergänzende Lesart strikt höher. Der Text entscheidet nicht; das Modell lässt die Lesart als Pflichtparameter. -/
theorem lesarten_602_verschieden (g x : Nat) :
    (liegegeldUndSchaden .ersetzt g x = liegegeldUndSchaden .ergaenzt g x ↔ g = 0 ∨ x = 0) ∧
    (0 < g → 0 < x → liegegeldUndSchaden .ersetzt g x < liegegeldUndSchaden .ergaenzt g x) := by
  refine ⟨?_, fun hg hx => ?_⟩
  · simp only [liegegeldUndSchaden]
    omega
  · simp only [liegegeldUndSchaden]
    omega

/-! ## § 603: Ausdehnung auf Teil und Raum -/

/-- § 603: Die Vorschriften der §§ 594 bis 602 kommen auch zur Anwendung, wenn ein verhältnismäßiger Teil oder ein bestimmt bezeichneter Raum des Schiffes verfrachtet ist: Sie gelten bei Teil oder Raum (`ja`); für das Schiff im ganzen und für Stückgüter sagt § 603 nichts (`offen`, nie `nein`).
    @key p603/t1 -/
def anwendbar603 (g : Vertragsgegenstand) : Wertung :=
  match g with
  | .verhaeltnismaessigerTeil => .ja
  | .bestimmtBezeichneterRaum => .ja
  | _ => .offen

/-- § 603 mit § 594 Abs 1: Die Pflicht, die Löschbereitschaft anzuzeigen, besteht beim Schiff im ganzen (§ 594 Abs 1) und, kraft § 603, bei Verfrachtung eines Teils oder bestimmt bezeichneten Raumes, jeweils wenn der Schiffer zum Löschen fertig und bereit ist (`ja`); sonst sagt der Text nichts (`offen`).
    @key p603/t1 -/
def anzeigepflicht603 (g : Vertragsgegenstand) (fertigUndBereit : Bool) : Wertung :=
  if (anzeigepflichtLoeschbereit g true = .ja ∨ anwendbar603 g = .ja) ∧ fertigUndBereit then .ja else .offen

/-- **Befund (§ 603):** Die Vorschriften gelten genau bei Teil oder Raum (sonst `offen`, nie `nein`); die Anzeigepflicht besteht dann wie beim Schiff im ganzen, bei Stückgütern bleibt sie offen; beim Schiff im ganzen stimmt sie mit der des § 594 Abs 1 überein. -/
theorem anwendbar_603_gdw (g : Vertragsgegenstand) (b : Bool) :
    (anwendbar603 g = .ja ↔ g = .verhaeltnismaessigerTeil ∨ g = .bestimmtBezeichneterRaum) ∧ anwendbar603 g ≠ .nein ∧
    (anzeigepflicht603 g b = .ja ↔ (g = .schiffImGanzen ∨ g = .verhaeltnismaessigerTeil ∨ g = .bestimmtBezeichneterRaum) ∧ b = true) ∧
    anzeigepflicht603 g b ≠ .nein ∧ (g = .schiffImGanzen → anzeigepflicht603 g b = anzeigepflichtLoeschbereit g b) := by
  refine ⟨?_, ?_, ?_, ?_, fun h => ?_⟩
  · cases g <;> simp [anwendbar603]
  · cases g <;> simp [anwendbar603]
  · cases g <;> cases b <;> simp [anzeigepflicht603, anwendbar603, anzeigepflichtLoeschbereit]
  · cases g <;> cases b <;> simp [anzeigepflicht603, anwendbar603, anzeigepflichtLoeschbereit]
  · subst h
    cases b <;> simp [anzeigepflicht603, anwendbar603, anzeigepflichtLoeschbereit]

/-- **Befund (§ 603):** Bei Teil oder Raum war die Anzeigepflicht nach dem Wortlaut des § 594 Abs 1 allein offen; mit § 603 besteht sie. -/
theorem anzeigepflicht_603_gdw :
    anzeigepflichtLoeschbereit .verhaeltnismaessigerTeil true = .offen ∧ anzeigepflicht603 .verhaeltnismaessigerTeil true = .ja ∧
    anzeigepflichtLoeschbereit .bestimmtBezeichneterRaum true = .offen ∧ anzeigepflicht603 .bestimmtBezeichneterRaum true = .ja ∧
    anzeigepflicht603 .stueckgueter true = .offen := by
  decide

/-- **Beispiele (§§ 598 bis 603):** Liegegeld bei Verhinderung; Verordnung und Ortsgebrauch; ausbedungener Endtag; Hinterlegung mit und ohne Voraussetzungen, Pflicht bei Weigerung; Anspruch bei Überschreitung (5 Tage, davon 2 in vertragsmäßiger Überliegezeit, Tagessatz 1000 Cent: ohne höheren Schaden 5000 Cent; bei 4000 Cent Schaden außerhalb ersetzend 6000 Cent, ergänzend 9000 Cent; bei 2500 Cent Schaden ersetzend 5000 Cent, ergänzend 7500 Cent); Teil und Raum. -/
theorem liegegeld_hinterlegung_beispiele :
    liegegeldBeiVerhinderungLoeschen .ja .nein .loeschzeit = .ja ∧ liegegeldBeiVerhinderungLoeschen .nein .ja .ueberliegezeit = .nein ∧
    liegegeldBeiVerhinderungLoeschen .offen .nein .loeschzeit = .offen ∧ liegegeldBeiVerhinderungLoeschen .nein .nein .loeschzeit = .offen ∧
    anwendungDer597Und598 .ortsgebrauch .nein = .ja ∧ anwendungDer597Und598 .verordnung .ja = .nein ∧
    anwendungDer597Und598 .verordnung .offen = .offen ∧ anwendungDer597Und598 .vertrag .nein = .offen ∧
    laengeresWartenDurchVerhinderungLoeschen true .ja = .nein ∧ laengeresWartenDurchVerhinderungLoeschen false .ja = .offen ∧
    laengeresWartenDurchVerhinderungLoeschen true .nein = .offen ∧
    hinterlegungBefugt .ja .ja .ja .ja = .ja ∧ hinterlegungBefugt .ja .ja .ja .offen = .offen ∧
    hinterlegungBefugt .ja .nein .ja .ja = .offen ∧ hinterlegungBefugt .nein .ja .ja .ja = .offen ∧
    hinterlegungspflicht .ja .nein .nein = .ja ∧ hinterlegungspflicht .nein .ja .nein = .ja ∧
    hinterlegungspflicht .nein .nein .ja = .ja ∧ hinterlegungspflicht .nein .nein .nein = .offen ∧
    hinterlegungspflicht .offen .nein .nein = .offen ∧ befrachterVerstaendigungspflicht .nein .ja .nein = .ja ∧
    befrachterVerstaendigungspflicht .nein .nein .nein = .offen ∧
    liegegeldAnspruchUeberschreitung .ja .ja .nein .nein = .ja ∧ liegegeldAnspruchUeberschreitung .ja .nein .ja .nein = .ja ∧
    liegegeldAnspruchUeberschreitung .ja .ja .nein .ja = .offen ∧ liegegeldAnspruchUeberschreitung .nein .ja .nein .nein = .offen ∧
    liegegeldAnspruchUeberschreitung .ja .nein .nein .nein = .offen ∧
    anspruchUeberschreitung .ersetzt 2 3 (some 1000) 0 = some 5000 ∧ anspruchUeberschreitung .ergaenzt 2 3 (some 1000) 0 = some 5000 ∧
    anspruchUeberschreitung .ersetzt 2 3 (some 1000) 4000 = some 6000 ∧ anspruchUeberschreitung .ergaenzt 2 3 (some 1000) 4000 = some 9000 ∧
    anspruchUeberschreitung .ersetzt 2 3 (some 1000) 2500 = some 5000 ∧ anspruchUeberschreitung .ergaenzt 2 3 (some 1000) 2500 = some 7500 ∧
    anspruchUeberschreitung .ersetzt 2 3 none 4000 = none ∧ anspruchUeberschreitung .ergaenzt 2 3 none 4000 = none ∧
    anwendbar603 .verhaeltnismaessigerTeil = .ja ∧ anwendbar603 .bestimmtBezeichneterRaum = .ja ∧
    anwendbar603 .schiffImGanzen = .offen ∧ anwendbar603 .stueckgueter = .offen ∧
    anzeigepflicht603 .schiffImGanzen true = .ja ∧ anzeigepflicht603 .schiffImGanzen false = .offen ∧
    anzeigepflicht603 .bestimmtBezeichneterRaum false = .offen := by
  decide +kernel

end AustrianLawLean.UGB.LiegegeldVerhinderungHinterlegung

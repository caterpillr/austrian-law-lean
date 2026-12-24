import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz
import AustrianLawLean.UGB.LiegegeldVerhinderungHinterlegung

/-!
# Seehandel: Abnahme von Stückgütern, Unterfrachtverträge und Haftung des Verfrachters (§§ 604 bis 609 UGB)

Fassung: RIS, geltende Fassung vom 18. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 604 (`NOR12022138`), § 605 (`NOR12022139`), § 606 (`NOR12022140`), § 607 (`NOR12022141`), § 608 (`NOR12022142`), § 609 (`NOR12022143`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘, im Anschluss an Liegegeld bei Verhinderung, Hinterlegung und die Ausdehnung auf Teil und Raum (§§ 598 bis 603, Modul zu Liegegeld bei Verhinderung und Hinterlegung); Inkrafttreten laut RIS: §§ 604 und 605 am 1. 3. 1939, §§ 606 bis 609 am 1. 1. 1940 (zuletzt geändert durch dRGBl. I S 2501/1939). **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung (RIS, 18. 12. 2026):** Der RIS-Text der §§ 604 bis 609 trägt keinen Aufhebungs- und keinen Derogationsvermerk. Zur Geltung des Fünften Buches insgesamt gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10, §§ 474 bis 480) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen), kein authentischer Text, Vermerke ‚aufgehoben‘ nur bei § 474 und ‚derogiert‘ bei § 521 und § 566 Abs 2. Das Modell rechnet nach dem RIS-Text. Modelliert ist: die Abnahmepflicht des Empfängers von Stückgütern und die Art der Aufforderung (§ 604 Abs 1), die Hinterlegung und die Benachrichtigung des Befrachters (§ 604 Abs 2), das Liegegeld bei Überschreitung der Löschfrist (§ 604 Abs 3), die Maßgeblichkeit der §§ 594 bis 602 bei Unterfrachtverträgen (§ 605), Sorgfaltspflicht und Haftung des Verfrachters (§ 606), die Zurechnung fremden Verschuldens (§ 607), die Haftungsbefreiungen samt Vermutung und Gegenbeweis (§ 608) und die Haftungsfreiheit bei wissentlich falscher Angabe im Konnossement (§ 609). Wo der Text schweigt, ist das Ergebnis `offen`, nie ‚nein‘; ‚nein‘ steht nur, wo der Text es bestimmt oder eine notwendige Bedingung feststehend fehlt.

Zitate:
* **§ 604 UGB:**
  * § 604 Abs 1 Satz 1: „Stückgüter hat der Empfänger auf die Aufforderung des Schiffers ohne Verzug abzunehmen.“
  * § 604 Abs 1 Satz 2: „Ist der Empfänger dem Schiffer unbekannt, so ist die Aufforderung durch öffentliche Bekanntmachung in ortsüblicher Weise zu bewirken.“
  * § 604 Abs 2 Satz 1: „In Ansehung des Rechtes und der Verpflichtung des Schiffers, die Güter zu hinterlegen, gelten die Vorschriften des § 601.“
  * § 604 Abs 2 Satz 2: „Die im § 601 vorgeschriebene Benachrichtigung des Befrachters kann durch öffentliche, in ortsüblicher Weise zu bewirkende Bekanntmachung erfolgen.“
  * § 604 Abs 3: „Für die Tage, um welche durch die Säumnis des Empfängers oder durch das Hinterlegungsverfahren die Frist, binnen welcher das Schiff würde entlöscht worden sein, überschritten ist, hat der Verfrachter Anspruch auf Liegegeld (§ 594), unbeschadet des Rechtes, einen höheren Schaden geltend zu machen.“
* **§ 605 UGB:**
  * § 605: „Hat bei der Verfrachtung des Schiffes im ganzen oder eines verhältnismäßigen Teiles oder eines bestimmt bezeichneten Raumes des Schiffes der Befrachter Unterfrachtverträge über Stückgüter geschlossen, so bleiben für die Rechte und Pflichten des ursprünglichen Verfrachters die Vorschriften der §§ 594 bis 602 maßgebend.“
* **§ 606 UGB:**
  * § 606 Satz 1: „Der Verfrachter ist verpflichtet, beim Einladen, Stauen, Befördern, Behandeln und Ausladen der Güter mit der Sorgfalt eines ordentlichen Verfrachters zu verfahren.“
  * § 606 Satz 2: „Er haftet für den Schaden, der durch Verlust oder Beschädigung der Güter in der Zeit von der Annahme bis zur Ablieferung entsteht, es sei denn, daß der Verlust oder die Beschädigung auf Umständen beruht, die durch die Sorgfalt eines ordentlichen Verfrachters nicht abgewendet werden konnten.“
* **§ 607 UGB:**
  * § 607 Abs 1: „Der Verfrachter hat ein Verschulden seiner Leute und der Schiffsbesatzung in gleichem Umfang zu vertreten wie eigenes Verschulden.“
  * § 607 Abs 2 Satz 1: „Ist der Schaden durch ein Verhalten bei der Führung oder der sonstigen Bedienung des Schiffes oder durch Feuer entstanden, so hat der Verfrachter nur sein eigenes Verschulden zu vertreten.“
  * § 607 Abs 2 Satz 2: „Zur Bedienung des Schiffes gehören nicht solche Maßnahmen, die überwiegend im Interesse der Ladung getroffen werden.“
* **§ 608 UGB:**
  * § 608 Abs 1 Satz 1: „Der Verfrachter haftet nicht für Schäden, die entstehen:“
  * § 608 Abs 1 Z 1: „aus Gefahren oder Unfällen der See oder anderer schiffbarer Gewässer;“
  * § 608 Abs 1 Z 2: „aus kriegerischen Ereignissen, Unruhen, Handlungen öffentlicher Feinde oder Verfügungen von hoher Hand sowie aus Quarantänebeschränkungen;“
  * § 608 Abs 1 Z 3: „aus gerichtlicher Beschlagnahme;“
  * § 608 Abs 1 Z 4: „aus Streik, Aussperrung oder einer sonstigen Arbeitsbehinderung;“
  * § 608 Abs 1 Z 5: „aus Handlungen oder Unterlassungen des Abladers oder Eigentümers des Gutes, seiner Agenten oder Vertreter;“
  * § 608 Abs 1 Z 6: „aus der Rettung oder dem Versuch der Rettung von Leben oder Eigentum zur See;“
  * § 608 Abs 1 Z 7: „aus Schwund an Raumgehalt oder Gewicht oder aus verborgenen Mängeln oder der eigentümlichen natürlichen Art oder Beschaffenheit des Gutes.“
  * § 608 Abs 2: „Ist ein Schaden eingetreten, der nach den Umständen des Falles aus einer der im Abs. 1 bezeichneten Gefahren entstehen konnte, so wird vermutet, daß der Schaden aus dieser Gefahr entstanden ist.“
  * § 608 Abs 3: „Die Haftungsbefreiung tritt nicht ein, wenn nachgewiesen wird, daß der Eintritt der Gefahr auf einem Umstand beruht, den der Verfrachter zu vertreten hat.“
* **§ 609 UGB:**
  * § 609: „Der Verfrachter ist von jeder Haftung frei, wenn der Befrachter oder der Ablader wissentlich bewirkt hat, daß die Art oder der Wert des Gutes im Konnossement falsch angegeben ist.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 604, § 605, § 606, § 607, § 608 und § 609 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §604“ bis „UGB §609“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 604 Abs 1 verlangt Abnahme ‚ohne Verzug‘ und nennt keine Frist; das Modell rechnet keine Frist, sondern gibt nur an, ob die Pflicht nach Aufforderung besteht. Der Wortlaut des § 604 Abs 3 verlangt für den Anspruch auf Liegegeld **kein** Fehlen eines Verschuldens des Schiffers (anders § 602: ‚ohne Verschulden des Schiffers‘); das Modell folgt dem Text und fordert es nicht (Satz `liegegeld_604_ohne_verschulden`). Ob § 604 Abs 3 in diesem Punkt wie § 602 auszulegen ist, sagt der Text nicht. § 604 Abs 3 unterscheidet auch nicht zwischen vertragsmäßiger Überliegezeit und übriger Zeit (anders § 602).
* § 604 Abs 3 sagt, der Verfrachter habe Anspruch auf Liegegeld ‚unbeschadet des Rechtes, einen höheren Schaden geltend zu machen‘: Ob der höhere Schaden das Liegegeld ersetzt oder ergänzt, sagt der Text nicht; das Modell entscheidet es nicht (wie bei § 602): Die Lesart (`Schadenslesart`) ist ein Pflichtparameter ohne Voreinstellung.
* § 605 nennt als Rechtsfolge, für die Rechte und Pflichten des ursprünglichen Verfrachters blieben die §§ 594 bis 602 ‚maßgebend‘; das Modell gibt ‚ja‘ für Verfrachtung des Schiffes im ganzen, eines Teils oder eines Raumes mit Unterfrachtverträgen über Stückgüter und sonst `offen`. Ob § 604 daneben im Verhältnis zu den Unterfrachtführern gilt, regelt der Text nicht.
* § 606 Satz 2 sagt nicht, wer die Unabwendbarkeit beweisen muss (‚es sei denn‘); das Modell gibt die Haftung (`ja`) erst, wenn feststeht, dass die Umstände durch Sorgfalt abwendbar waren (Unabwendbarkeit feststehend ‚nein‘), und verneint sie (`nein`), wenn die Unabwendbarkeit feststeht. Das Modell gibt die Haftungsbefreiungen der §§ 608 und 609 als Ausnahmen zur Haftung des § 606 Satz 2 weiter (Funktion `haftungNachBefreiungen`); der Text sagt nicht ausdrücklich, dass sie dem § 606 vorgehen, nennt sie aber ‚Haftungsbefreiung‘ (§ 608 Abs 3) und ‚von jeder Haftung frei‘ (§ 609).
* § 607 Abs 1 nennt ‚seine Leute und die Schiffsbesatzung‘ ohne Begriffsbestimmung; das Modell unterscheidet beide nicht in der Rechtsfolge. § 607 Abs 2 Satz 1 sagt, bei Schaden durch Führung oder sonstige Bedienung des Schiffes oder durch Feuer habe der Verfrachter ‚nur sein eigenes Verschulden zu vertreten‘; wie sich das zur Haftung ohne Verschulden nach § 606 Satz 2 verhält, sagt der Text nicht; das Modell rechnet die Zurechnung getrennt.
* § 608 Abs 2 sagt nur ‚wird vermutet‘ und nicht, ob die Vermutung widerlegbar ist; das Modell lässt den Gegenbeweis zu (Feststellung ‚nein‘ bricht die Vermutung). Die Z 1 bis 7 sind im Modell gleich behandelt (Gefahr, Umstand oder Eigenschaft des Gutes als Ursache). § 608 Abs 3 sagt ‚wenn nachgewiesen wird‘; das Modell nimmt den Nachweis als Wertung (‚ja‘ erbracht, ‚nein‘ nicht erbracht, `offen` ungewiss).
* § 609 nennt ‚Befrachter oder Ablader‘; ob auch deren Gehilfen gemeint sind, sagt der Text nicht (`offen`). ‚Wissentlich‘ und ‚falsch‘ sind Wertungen der Eingabe.

## Befunde

* **Abnahme und Hinterlegung (`abnahme_604_gdw`, `hinterlegung_604_gdw`):** Der Empfänger muss Stückgüter auf Aufforderung abnehmen; ist er unbekannt, ist die Aufforderung öffentlich bekanntzumachen; für Hinterlegung und Benachrichtigung des Befrachters gelten die Regeln des § 601 (mit Bekanntmachung als zulässigem Weg).
* **Liegegeld (`liegegeld_604_gdw`, `anspruch_604_gdw`):** Bei Überschreitung der Löschfrist durch Säumnis oder Hinterlegungsverfahren besteht Anspruch auf Liegegeld, ohne Verschuldensmerkmal; ein höherer Schaden ersetzt das Liegegeld (der größere Betrag) oder ergänzt es (beide Beträge), je nach der vom Aufrufer gewählten Lesart; das Modell entscheidet nicht.
* **Unterfrachtverträge (`unterfracht_605_gdw`):** Bei Verfrachtung des Schiffes im ganzen, eines Teils oder eines Raumes mit Unterfrachtverträgen über Stückgüter bleiben die §§ 594 bis 602 maßgebend.
* **Haftung (`sorgfalt_606_gdw`, `haftung_606_gdw`, `zurechnung_607_gdw`):** Die Haftung für Verlust oder Beschädigung in der Zeit von Annahme bis Ablieferung besteht genau, wenn die Umstände durch Sorgfalt abwendbar waren; fremdes Verschulden wird bei Führung, Bedienung oder Feuer nicht zugerechnet, sonst wie eigenes.
* **Befreiung (`vermutung_608_gdw`, `befreiung_608_gdw`, `haftungsfrei_609_gdw`, `befreiungen_606_bis_609`):** Die Haftung entfällt bei den sieben Gründen des § 608 Abs 1, wenn die Gefahr Ursache war (auch vermutet) und kein vom Verfrachter zu vertretender Umstand nachgewiesen ist; bei wissentlich falscher Angabe im Konnossement durch Befrachter oder Ablader entfällt sie ganz.

**Annahmen:**
* Tatsachen (Vertragsgegenstand, Bekanntheit des Empfängers, Urheber, Schadensursache) sind Pflichteingaben ohne Voreinstellung; ungewisse Tatsachen und unbestimmte Rechtsbegriffe (Aufforderung, Verlust oder Beschädigung, Unabwendbarkeit, Verschulden, Gefahr als Ursache, Nachweis, Wissentlichkeit) sind Wertungen, ebenfalls Pflichteingaben ohne Vorgabewert (der Aufrufer übergibt `.offen`, wo nichts feststeht).
* Beträge in ganzen Cent; das Liegegeld in Cent ist nur dann bekannt, wenn der Tagessatz angegeben ist (`none` sonst, nie null).
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; zur Geltung des Fünften Buches siehe den Absatz ‚Geltung‘ im Kopf.

## Nicht modelliert

* Die Länge der Frist ‚ohne Verzug‘, die Höhe des Liegegeldes (Tagessatz nach § 572, Modul zu Liegegeld und Berechnung der Ladezeit) und eines höheren Schadens, die Beweislastverteilung im Verfahren, Haftungsbeschränkungen der Höhe nach und die Haftung für Gehilfen über § 607 hinaus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 604 bis 609 UGB (Seehandel, Frachtgeschäft: Abnahme von Stückgütern, Hinterlegung, Liegegeld, Unterfrachtverträge, Sorgfalt und Haftung des Verfrachters, Zurechnung, Haftungsbefreiungen, falsche Angabe im Konnossement) | `abnahme_604_gdw`, `liegegeld_604_gdw`, `unterfracht_605_gdw`, `haftung_606_gdw`, `zurechnung_607_gdw`, `befreiung_608_gdw`, `haftungsfrei_609_gdw`

namespace AustrianLawLean.UGB.AbnahmeStueckgueterHaftungVerfrachter

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Schiffer (nurJa)
open AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz (Vertragsgegenstand)
open AustrianLawLean.UGB.LiegegeldVerhinderungHinterlegung (hinterlegungBefugt hinterlegungspflicht befrachterVerstaendigungspflicht liegegeldAnspruchUeberschreitung Schadenslesart liegegeldUndSchaden)

/-! ## § 604: Abnahme von Stückgütern -/

/-- § 604 Abs 1 Satz 1: Stückgüter hat der Empfänger auf die Aufforderung des Schiffers ohne Verzug abzunehmen: Die Pflicht besteht (`ja`), wenn es um Stückgüter geht und die Aufforderung durch den Schiffer feststeht; sonst sagt der Text nichts (`offen`). Die Frist ‚ohne Verzug‘ ist nicht gerechnet.
    @key p604/abs1/satz1 -/
def abnahmepflichtStueckgueter (g : Vertragsgegenstand) (aufforderungDurchSchiffer : Wertung) : Wertung :=
  match g with
  | .stueckgueter => nurJa aufforderungDurchSchiffer
  | _ => .offen

/-- § 604 Abs 1 Satz 2: Ist der Empfänger dem Schiffer unbekannt, so ist die Aufforderung durch öffentliche Bekanntmachung in ortsüblicher Weise zu bewirken: Die Bekanntmachung ist geboten (`ja`), wenn es um Stückgüter geht und die Unbekanntheit des Empfängers feststeht; sonst `offen`, nie `nein`.
    @key p604/abs1/satz2 -/
def bekanntmachungGeboten (g : Vertragsgegenstand) (empfaengerUnbekannt : Wertung) : Wertung :=
  match g with
  | .stueckgueter => nurJa empfaengerUnbekannt
  | _ => .offen

/-- § 604 Abs 2 Satz 1: Für das Recht des Schiffers, die Güter zu hinterlegen, gelten die Vorschriften des § 601: Bei Stückgütern besteht die Befugnis wie nach § 601 Abs 1 (`ja`, wenn Bereiterklärung des Empfängers, Verzögerung der Abnahme, Benachrichtigung und sichere Weise feststehen), sonst `offen`.
    @key p604/abs2/satz1 -/
def hinterlegungBefugt604 (g : Vertragsgegenstand) (empfaengerBereit abnahmeVerzoegert benachrichtigtEmpfaenger sichereWeise : Wertung) : Wertung :=
  match g with
  | .stueckgueter => hinterlegungBefugt empfaengerBereit abnahmeVerzoegert benachrichtigtEmpfaenger sichereWeise
  | _ => .offen

/-- § 604 Abs 2 Satz 1: Für die Verpflichtung des Schiffers, die Güter zu hinterlegen, gelten die Vorschriften des § 601: Bei Stückgütern besteht die Pflicht wie nach § 601 Abs 2 (`ja`, sobald Weigerung, fehlende Erklärung auf die Anzeige oder nicht zu ermittelnder Empfänger feststeht), sonst `offen`.
    @key p604/abs2/satz1 -/
def hinterlegungspflicht604 (g : Vertragsgegenstand) (annahmeVerweigert keineErklaerungAufAnzeige empfaengerNichtZuErmitteln : Wertung) : Wertung :=
  match g with
  | .stueckgueter => hinterlegungspflicht annahmeVerweigert keineErklaerungAufAnzeige empfaengerNichtZuErmitteln
  | _ => .offen

/-- § 604 Abs 2 Satz 2: Die im § 601 vorgeschriebene Benachrichtigung des Befrachters kann durch öffentliche, in ortsüblicher Weise zu bewirkende Bekanntmachung erfolgen: Die Bekanntmachung ist als Weg zulässig (`ja`), wenn es um Stückgüter geht und die Benachrichtigung nach § 601 Abs 2 vorgeschrieben ist; sonst `offen`.
    @key p604/abs2/satz2 -/
def benachrichtigungDurchBekanntmachung (g : Vertragsgegenstand) (annahmeVerweigert keineErklaerungAufAnzeige empfaengerNichtZuErmitteln : Wertung) : Wertung :=
  match g with
  | .stueckgueter => befrachterVerstaendigungspflicht annahmeVerweigert keineErklaerungAufAnzeige empfaengerNichtZuErmitteln
  | _ => .offen

/-- § 604 Abs 3: Für die Tage, um welche durch die Säumnis des Empfängers oder durch das Hinterlegungsverfahren die Frist, binnen welcher das Schiff entlöscht worden sein würde, überschritten ist, hat der Verfrachter Anspruch auf Liegegeld (§ 594): Der Anspruch besteht (`ja`), wenn es um Stückgüter geht, die Frist überschritten ist und Säumnis oder Hinterlegungsverfahren die Ursache ist; ein Verschulden des Schiffers ist **nicht** Voraussetzung (anders § 602); sonst `offen`, nie `nein`.
    @key p604/abs3 -/
def liegegeldAnspruch604 (g : Vertragsgegenstand) (fristUeberschritten saeumnisEmpfaenger hinterlegungsverfahren : Wertung) : Wertung :=
  match g with
  | .stueckgueter => nurJa (Wertung.und fristUeberschritten (Wertung.oder saeumnisEmpfaenger hinterlegungsverfahren))
  | _ => .offen

/-- § 604 Abs 3 (zweiter Teil): ‚unbeschadet des Rechtes, einen höheren Schaden geltend zu machen‘. Der Betrag in Cent: Liegegeld (Tage mal Tagessatz) und nachgewiesener Schaden nach der gewählten Lesart (`Schadenslesart`: ersetzt oder ergänzt, siehe Wortlautfragen); ohne angegebenen Tagessatz nicht angegeben (`none`).
    @key p604/abs3 -/
def anspruch604Cent (l : Schadenslesart) (tage : Nat) (tagessatzCent : Option Nat) (schadenCent : Nat) : Option Nat :=
  tagessatzCent.map fun s => liegegeldUndSchaden l (tage * s) schadenCent

/-- **Befund (§ 604 Abs 1 und 2):** Die Abnahmepflicht und die Gebote bestehen genau bei Stückgütern und feststehender Voraussetzung, sonst sagt der Text nichts (`offen`, nie `nein`); Hinterlegung und Benachrichtigung folgen bei Stückgütern genau § 601. -/
theorem abnahme_604_gdw (g : Vertragsgegenstand) (a : Wertung) :
    (abnahmepflichtStueckgueter g a = .ja ↔ g = .stueckgueter ∧ a = .ja) ∧ abnahmepflichtStueckgueter g a ≠ .nein ∧
    (bekanntmachungGeboten g a = .ja ↔ g = .stueckgueter ∧ a = .ja) ∧ bekanntmachungGeboten g a ≠ .nein := by
  cases g <;> cases a <;> simp [abnahmepflichtStueckgueter, bekanntmachungGeboten, nurJa]

/-- **Befund (§ 604 Abs 2):** Bei Stückgütern entsprechen Befugnis, Pflicht und Zulässigkeit der Bekanntmachung genau denen des § 601; bei anderen Gegenständen sagt § 604 Abs 2 nichts. -/
theorem hinterlegung_604_gdw (a b c d : Wertung) :
    hinterlegungBefugt604 .stueckgueter a b c d = hinterlegungBefugt a b c d ∧
    hinterlegungspflicht604 .stueckgueter a b c = hinterlegungspflicht a b c ∧
    benachrichtigungDurchBekanntmachung .stueckgueter a b c = befrachterVerstaendigungspflicht a b c ∧
    (∀ g : Vertragsgegenstand, g ≠ .stueckgueter →
      hinterlegungBefugt604 g a b c d = .offen ∧ hinterlegungspflicht604 g a b c = .offen ∧
      benachrichtigungDurchBekanntmachung g a b c = .offen) := by
  refine ⟨rfl, rfl, rfl, fun g hg => ?_⟩
  cases g <;> simp_all [hinterlegungBefugt604, hinterlegungspflicht604, benachrichtigungDurchBekanntmachung]

/-- **Befund (§ 604 Abs 3):** Der Anspruch besteht genau bei Stückgütern, überschrittener Frist und Säumnis oder Hinterlegungsverfahren; er ist nie `nein`. -/
theorem liegegeld_604_gdw (g : Vertragsgegenstand) (u s h : Wertung) :
    (liegegeldAnspruch604 g u s h = .ja ↔ g = .stueckgueter ∧ u = .ja ∧ (s = .ja ∨ h = .ja)) ∧ liegegeldAnspruch604 g u s h ≠ .nein := by
  cases g <;> cases u <;> cases s <;> cases h <;> simp [liegegeldAnspruch604, nurJa, Wertung.und, Wertung.oder]

/-- **Befund (§ 604 Abs 3 gegenüber § 602):** Das Verschulden des Schiffers ist für § 604 Abs 3 ohne Einfluss (der Anspruch besteht auch, wenn ein Verschulden des Schiffers feststeht), und wo § 602 den Anspruch bei fehlendem Verschulden gibt, gibt ihn § 604 Abs 3 bei Stückgütern ebenfalls. -/
theorem liegegeld_604_ohne_verschulden (u s h : Wertung) :
    (liegegeldAnspruchUeberschreitung u s h .nein = .ja → liegegeldAnspruch604 .stueckgueter u s h = .ja) ∧
    liegegeldAnspruch604 .stueckgueter .ja .ja .nein = .ja := by
  refine ⟨fun hx => ?_, rfl⟩
  cases u <;> cases s <;> cases h <;> simp_all [liegegeldAnspruch604, liegegeldAnspruchUeberschreitung, nurJa, Wertung.und, Wertung.oder, Wertung.nicht]

/-- **Befund (§ 604 Abs 3):** Nach beiden Lesarten ist der Anspruch mindestens das Liegegeld und mindestens der Schaden; ersetzend bleibt es beim Liegegeld, wenn der Schaden nicht höher ist, und ein höherer Schaden gibt genau diesen Betrag; ergänzend sind es Liegegeld und Schaden zusammen; ohne Tagessatz ist der Betrag nicht angegeben. -/
theorem anspruch_604_gdw (l : Schadenslesart) (t s x : Nat) :
    (∀ r, anspruch604Cent l t (some s) x = some r → t * s ≤ r ∧ x ≤ r) ∧
    (x ≤ t * s → anspruch604Cent .ersetzt t (some s) x = some (t * s)) ∧
    (t * s ≤ x → anspruch604Cent .ersetzt t (some s) x = some x) ∧
    anspruch604Cent .ergaenzt t (some s) x = some (t * s + x) ∧
    anspruch604Cent l t none x = none := by
  refine ⟨fun r hr => ?_, fun h => ?_, fun h => ?_, ?_, rfl⟩
  · cases l <;> simp only [anspruch604Cent, liegegeldUndSchaden, Option.map_some, Option.some.injEq] at hr <;> omega
  · simp only [anspruch604Cent, liegegeldUndSchaden, Option.map_some, Option.some.injEq]
    omega
  · simp only [anspruch604Cent, liegegeldUndSchaden, Option.map_some, Option.some.injEq]
    omega
  · simp [anspruch604Cent, liegegeldUndSchaden]

/-! ## § 605: Unterfrachtverträge -/

/-- § 605: Hat bei der Verfrachtung des Schiffes im ganzen oder eines verhältnismäßigen Teiles oder eines bestimmt bezeichneten Raumes des Schiffes der Befrachter Unterfrachtverträge über Stückgüter geschlossen, so bleiben für die Rechte und Pflichten des ursprünglichen Verfrachters die §§ 594 bis 602 maßgebend (`ja`); bei Stückgütern als Gegenstand des ursprünglichen Vertrags oder ohne Unterfrachtverträge sagt § 605 nichts (`offen`, nie `nein`).
    @key p605/t1 -/
def unterfrachtMassgeblich (g : Vertragsgegenstand) (unterfrachtvertraegeUeberStueckgueter : Bool) : Wertung :=
  match g with
  | .schiffImGanzen | .verhaeltnismaessigerTeil | .bestimmtBezeichneterRaum => if unterfrachtvertraegeUeberStueckgueter then .ja else .offen
  | .stueckgueter => .offen

/-- **Befund (§ 605):** Die §§ 594 bis 602 bleiben genau bei Verfrachtung des Schiffes im ganzen, eines Teils oder eines Raumes mit Unterfrachtverträgen über Stückgüter maßgebend; sonst sagt § 605 nichts, nie `nein`. -/
theorem unterfracht_605_gdw (g : Vertragsgegenstand) (b : Bool) :
    (unterfrachtMassgeblich g b = .ja ↔ g ≠ .stueckgueter ∧ b = true) ∧ unterfrachtMassgeblich g b ≠ .nein := by
  cases g <;> cases b <;> simp [unterfrachtMassgeblich]

/-! ## § 606: Sorgfalt und Haftung des Verfrachters -/

/-- Die Tätigkeiten, bei denen § 606 Satz 1 die Sorgfalt eines ordentlichen Verfrachters verlangt; ‚andere‘ ist jede weitere Tätigkeit. -/
inductive Verfrachterhandlung where
  | einladen
  | stauen
  | befoerdern
  | behandeln
  | ausladen
  | andere
  deriving DecidableEq, Repr

/-- § 606 Satz 1: Der Verfrachter ist verpflichtet, beim Einladen, Stauen, Befördern, Behandeln und Ausladen der Güter mit der Sorgfalt eines ordentlichen Verfrachters zu verfahren: Die Pflicht besteht (`ja`), wenn es um den Verfrachter und eine der fünf genannten Tätigkeiten geht; sonst sagt § 606 Satz 1 nichts (`offen`).
    @key p606/t1/satz1 -/
def sorgfaltspflichtVerfrachter (istVerfrachter : Bool) (h : Verfrachterhandlung) : Wertung :=
  if istVerfrachter = true ∧ h ≠ .andere then .ja else .offen

/-- § 606 Satz 2: Der Verfrachter haftet für den Schaden, der durch Verlust oder Beschädigung der Güter in der Zeit von der Annahme bis zur Ablieferung entsteht, es sei denn, dass der Verlust oder die Beschädigung auf Umständen beruht, die durch die Sorgfalt eines ordentlichen Verfrachters nicht abgewendet werden konnten: Die Haftung besteht (`ja`), wenn Verlust oder Beschädigung und die Zeit zwischen Annahme und Ablieferung feststehen und die Unabwendbarkeit feststehend fehlt; sie besteht nicht (`nein`), wenn eine dieser notwendigen Bedingungen feststehend fehlt oder die Unabwendbarkeit feststeht; sonst `offen`.
    @key p606/t1/satz2 -/
def haftungVerfrachter (verlustOderBeschaedigung inZeitVonAnnahmeBisAblieferung unabwendbar : Wertung) : Wertung :=
  Wertung.und verlustOderBeschaedigung (Wertung.und inZeitVonAnnahmeBisAblieferung (Wertung.nicht unabwendbar))

/-- **Befund (§ 606 Satz 1):** Die Sorgfaltspflicht besteht genau für den Verfrachter bei einer der fünf Tätigkeiten, sonst `offen`, nie `nein`. -/
theorem sorgfalt_606_gdw (v : Bool) (h : Verfrachterhandlung) :
    (sorgfaltspflichtVerfrachter v h = .ja ↔ v = true ∧ h ≠ .andere) ∧ sorgfaltspflichtVerfrachter v h ≠ .nein := by
  cases v <;> cases h <;> simp [sorgfaltspflichtVerfrachter]

/-- **Befund (§ 606 Satz 2):** Die Haftung besteht genau, wenn Verlust oder Beschädigung in der Obhutszeit feststehen und die Unabwendbarkeit feststehend fehlt; sie besteht nicht genau, wenn eines davon feststehend fehlt oder die Unabwendbarkeit feststeht. -/
theorem haftung_606_gdw (v i u : Wertung) :
    (haftungVerfrachter v i u = .ja ↔ v = .ja ∧ i = .ja ∧ u = .nein) ∧
    (haftungVerfrachter v i u = .nein ↔ v = .nein ∨ i = .nein ∨ u = .ja) := by
  cases v <;> cases i <;> cases u <;> simp [haftungVerfrachter, Wertung.und, Wertung.nicht]

/-! ## § 607: Zurechnung fremden Verschuldens -/

/-- Wessen Verschulden dem Verfrachter nach § 607 zugerechnet wird oder nicht; ‚andere‘ ist jede weitere Person. -/
inductive Verschuldenstraeger where
  | verfrachterSelbst
  | leute
  | schiffsbesatzung
  | andere
  deriving DecidableEq, Repr

/-- Woraus der Schaden entstanden ist (§ 607 Abs 2): durch ein Verhalten bei der Führung, bei der sonstigen Bedienung des Schiffes, durch Feuer, durch eine Maßnahme, die überwiegend im Interesse der Ladung getroffen wird, oder anders. -/
inductive Schadensursache where
  | fuehrung
  | bedienung
  | feuer
  | massnahmeUeberwiegendFuerLadung
  | sonstige
  deriving DecidableEq, Repr

/-- § 607 Abs 2 Satz 2: Zur Bedienung des Schiffes gehören nicht solche Maßnahmen, die überwiegend im Interesse der Ladung getroffen werden: Nur Führung und sonstige Bedienung gehören zur Bedienung, die Maßnahme überwiegend für die Ladung nicht.
    @key p607/abs2/satz2 -/
def gehoertZurBedienung (u : Schadensursache) : Bool :=
  match u with
  | .fuehrung | .bedienung => true
  | .feuer | .massnahmeUeberwiegendFuerLadung | .sonstige => false

/-- § 607 Abs 1 und Abs 2 Satz 1: Der Verfrachter hat ein Verschulden seiner Leute und der Schiffsbesatzung in gleichem Umfang zu vertreten wie eigenes Verschulden (Abs 1: das Verschulden zählt, so wie es feststeht); ist der Schaden aber durch ein Verhalten bei der Führung oder der sonstigen Bedienung des Schiffes oder durch Feuer entstanden, hat er nur sein eigenes Verschulden zu vertreten (Abs 2 Satz 1: das Verschulden der Leute und der Schiffsbesatzung zählt nicht, `nein`); bei anderen Personen sagt § 607 nichts (`offen`).
    @key p607/abs1, p607/abs2/satz1 -/
def zugerechnetesVerschulden (t : Verschuldenstraeger) (u : Schadensursache) (verschulden : Wertung) : Wertung :=
  match t with
  | .verfrachterSelbst => verschulden
  | .leute | .schiffsbesatzung => if gehoertZurBedienung u = true ∨ u = .feuer then .nein else verschulden
  | .andere => .offen

/-- **Befund (§ 607):** Eigenes Verschulden zählt immer; das der Leute und der Schiffsbesatzung zählt wie eigenes, außer bei Schaden durch Führung, Bedienung oder Feuer (dort nicht); bei Maßnahmen überwiegend im Interesse der Ladung gehört das Verhalten nicht zur Bedienung, das Verschulden zählt also; bei anderen Personen sagt der Text nichts. -/
theorem zurechnung_607_gdw (u : Schadensursache) (w : Wertung) (t : Verschuldenstraeger) :
    zugerechnetesVerschulden .verfrachterSelbst u w = w ∧
    zugerechnetesVerschulden .andere u w = .offen ∧
    ((t = .leute ∨ t = .schiffsbesatzung) →
      ((u = .fuehrung ∨ u = .bedienung ∨ u = .feuer) → zugerechnetesVerschulden t u w = .nein) ∧
      ((u = .massnahmeUeberwiegendFuerLadung ∨ u = .sonstige) → zugerechnetesVerschulden t u w = w)) := by
  refine ⟨rfl, rfl, fun ht => ⟨fun hu => ?_, fun hu => ?_⟩⟩
  · rcases ht with rfl | rfl <;> rcases hu with rfl | rfl | rfl <;> rfl
  · rcases ht with rfl | rfl <;> rcases hu with rfl | rfl <;> rfl

/-- Entfaltet die Definition (`rfl`): Eine Maßnahme überwiegend im Interesse der Ladung gehört nicht zur Bedienung (§ 607 Abs 2 Satz 2, Text). -/
theorem ladung_keine_bedienung_607 : gehoertZurBedienung .massnahmeUeberwiegendFuerLadung = false := rfl

/-! ## § 608: Haftungsbefreiungen -/

/-- Die sieben Gründe des § 608 Abs 1 (Z 1 bis 7); ‚andere‘ ist jeder weitere Grund. -/
inductive Befreiungsgrund where
  | seegefahr
  | kriegUnruhenVerfuegungQuarantaene
  | beschlagnahme
  | arbeitsbehinderung
  | handlungAbladerEigentuemer
  | rettung
  | schwundMaengelNatur
  | andere
  deriving DecidableEq, Repr

/-- § 608 Abs 2: Ist ein Schaden eingetreten, der nach den Umständen des Falles aus einer der im Abs 1 bezeichneten Gefahren entstehen konnte, so wird vermutet, dass der Schaden aus dieser Gefahr entstanden ist. Ob der Schaden aus der Gefahr entstanden ist: Steht es fest (`ja`/`nein`), gilt das; steht nichts fest (`offen`), gilt die Vermutung (`ja`), wenn der Schaden nach den Umständen aus der Gefahr entstehen konnte, sonst `offen`. Ein Gegenbeweis (Feststellung ‚nein‘) bricht die Vermutung.
    @key p608/abs2 -/
def ursacheAusGefahr (festgestellt konnteAusGefahrEntstehen : Wertung) : Wertung :=
  match festgestellt with
  | .ja => .ja
  | .nein => .nein
  | .offen => nurJa konnteAusGefahrEntstehen

/-- § 608 Abs 1 und 3: Der Verfrachter haftet nicht für Schäden aus den sieben Gründen (Z 1 bis 7: Gefahren der See, kriegerische Ereignisse, Beschlagnahme, Arbeitsbehinderung, Handlungen des Abladers oder Eigentümers, Rettung, Schwund und verborgene Mängel); die Haftungsbefreiung tritt nicht ein, wenn nachgewiesen wird, dass der Eintritt der Gefahr auf einem Umstand beruht, den der Verfrachter zu vertreten hat (Abs 3). Die Befreiung besteht (`ja`), wenn der Grund zu den sieben gehört, die Gefahr Ursache war und der Nachweis eines zu vertretenden Umstands nicht erbracht ist (‚nein‘); sie besteht nicht (`nein`), wenn die Ursache feststehend fehlt oder der Nachweis erbracht ist; bei einem anderen Grund sagt § 608 nichts (`offen`).
    @key p608/abs1/satz1, p608/abs1/z1, p608/abs1/z2, p608/abs1/z3, p608/abs1/z4, p608/abs1/z5, p608/abs1/z6, p608/abs1/z7, p608/abs3 -/
def befreit608 (g : Befreiungsgrund) (ursache nachweisUmstandVertreten : Wertung) : Wertung :=
  match g with
  | .andere => .offen
  | _ => Wertung.und ursache (Wertung.nicht nachweisUmstandVertreten)

/-- **Befund (§ 608 Abs 2):** Steht die Ursache fest, gilt sie; fehlt jede Feststellung, gilt die Vermutung genau, wenn der Schaden aus der Gefahr entstehen konnte (sonst `offen`, nie `nein`); ein Gegenbeweis bricht die Vermutung. -/
theorem vermutung_608_gdw (f k : Wertung) :
    (ursacheAusGefahr f k = .ja ↔ f = .ja ∨ (f = .offen ∧ k = .ja)) ∧
    (ursacheAusGefahr .offen k ≠ .nein) ∧ ursacheAusGefahr .nein k = .nein := by
  refine ⟨?_, ?_, rfl⟩
  · cases f <;> cases k <;> simp [ursacheAusGefahr, nurJa]
  · cases k <;> simp [ursacheAusGefahr, nurJa]

/-- **Befund (§ 608 Abs 1 und 3):** Die Befreiung besteht genau bei einem der sieben Gründe, feststehender Ursache und nicht erbrachtem Nachweis eines zu vertretenden Umstands; ist der Nachweis erbracht, tritt sie nicht ein (`nein`); bei einem anderen Grund sagt § 608 nichts. -/
theorem befreiung_608_gdw (g : Befreiungsgrund) (u n : Wertung) :
    (befreit608 g u n = .ja ↔ g ≠ .andere ∧ u = .ja ∧ n = .nein) ∧
    (g ≠ .andere → n = .ja → befreit608 g u n = .nein) ∧
    befreit608 .andere u n = .offen := by
  refine ⟨?_, fun hg hn => ?_, rfl⟩
  · cases g <;> cases u <;> cases n <;> simp [befreit608, Wertung.und, Wertung.nicht]
  · cases g <;> cases u <;> simp_all [befreit608, Wertung.und, Wertung.nicht]

/-! ## § 609: Falsche Angabe im Konnossement -/

/-- Wer die falsche Angabe im Konnossement bewirkt hat (§ 609); ‚andere‘ ist jede weitere Person. -/
inductive Urheber609 where
  | befrachter
  | ablader
  | andere
  deriving DecidableEq, Repr

/-- § 609: Der Verfrachter ist von jeder Haftung frei, wenn der Befrachter oder der Ablader wissentlich bewirkt hat, dass die Art oder der Wert des Gutes im Konnossement falsch angegeben ist: Die Freiheit besteht (`ja`), wenn Befrachter oder Ablader wissentlich handelte und die Angabe falsch ist; sie besteht nicht (`nein`), wenn eines davon feststehend fehlt; bei anderen Personen sagt § 609 nichts (`offen`).
    @key p609/t1 -/
def haftungsfrei609 (u : Urheber609) (wissentlichBewirkt falscheAngabeArtOderWert : Wertung) : Wertung :=
  match u with
  | .andere => .offen
  | _ => Wertung.und wissentlichBewirkt falscheAngabeArtOderWert

/-- **Befund (§ 609):** Die Haftungsfreiheit besteht genau, wenn Befrachter oder Ablader wissentlich eine falsche Angabe von Art oder Wert bewirkt hat; bei anderen Personen sagt der Text nichts. -/
theorem haftungsfrei_609_gdw (u : Urheber609) (w f : Wertung) :
    (haftungsfrei609 u w f = .ja ↔ u ≠ .andere ∧ w = .ja ∧ f = .ja) ∧ haftungsfrei609 .andere w f = .offen := by
  refine ⟨?_, rfl⟩
  cases u <;> cases w <;> cases f <;> simp [haftungsfrei609, Wertung.und]

/-! ## Zusammenführung der §§ 606 bis 609 -/

/-- Haftung nach § 606 Satz 2, vermindert um die Haftungsbefreiungen der §§ 608 und 609 (Lesart des Modells: Ausnahmen zur Haftung, siehe Wortlautfragen): Die Haftung besteht (`ja`), wenn § 606 Satz 2 sie gibt und keine Befreiung besteht (`nein`); sie besteht nicht (`nein`), wenn § 606 Satz 2 sie nicht gibt oder eine Befreiung besteht.
    @key p606/t1/satz2 -/
def haftungNachBefreiungen (haftung606 befreit608' haftungsfrei609' : Wertung) : Wertung :=
  Wertung.und haftung606 (Wertung.nicht (Wertung.oder befreit608' haftungsfrei609'))

/-- **Befund (§§ 606, 608, 609):** Besteht eine Befreiung nach § 608 oder § 609 (`ja`), besteht keine Haftung (`nein`); ohne Befreiung (beide `nein`) bleibt es bei § 606 Satz 2. -/
theorem befreiungen_606_bis_609 (h b f : Wertung) :
    ((b = .ja ∨ f = .ja) → haftungNachBefreiungen h b f = .nein) ∧ haftungNachBefreiungen h .nein .nein = h := by
  refine ⟨fun hx => ?_, ?_⟩
  · cases h <;> cases b <;> cases f <;> simp_all [haftungNachBefreiungen, Wertung.und, Wertung.oder, Wertung.nicht]
  · cases h <;> simp [haftungNachBefreiungen, Wertung.und, Wertung.oder, Wertung.nicht]

/-- **Beispiele (§§ 604 bis 609):** Abnahme und Hinterlegung bei Stückgütern; Liegegeld (5 Tage, Tagessatz 1000 Cent: ohne höheren Schaden 5000 Cent; bei 7000 Cent Schaden ersetzend 7000 Cent, ergänzend 12000 Cent; bei 5000 Cent Schaden ersetzend 5000 Cent, ergänzend 10000 Cent); Unterfrachtverträge; Sorgfaltspflicht und Haftung; Zurechnung; Befreiung mit Vermutung und Gegenbeweis; falsche Angabe im Konnossement. -/
theorem abnahme_haftung_beispiele :
    abnahmepflichtStueckgueter .stueckgueter .ja = .ja ∧ abnahmepflichtStueckgueter .stueckgueter .offen = .offen ∧
    abnahmepflichtStueckgueter .schiffImGanzen .ja = .offen ∧
    bekanntmachungGeboten .stueckgueter .ja = .ja ∧ bekanntmachungGeboten .stueckgueter .nein = .offen ∧
    hinterlegungBefugt604 .stueckgueter .ja .ja .ja .ja = .ja ∧ hinterlegungBefugt604 .stueckgueter .ja .ja .ja .offen = .offen ∧
    hinterlegungBefugt604 .schiffImGanzen .ja .ja .ja .ja = .offen ∧
    hinterlegungspflicht604 .stueckgueter .ja .nein .nein = .ja ∧ hinterlegungspflicht604 .stueckgueter .nein .nein .nein = .offen ∧
    hinterlegungspflicht604 .bestimmtBezeichneterRaum .ja .nein .nein = .offen ∧
    benachrichtigungDurchBekanntmachung .stueckgueter .nein .ja .nein = .ja ∧
    benachrichtigungDurchBekanntmachung .stueckgueter .nein .nein .nein = .offen ∧
    liegegeldAnspruch604 .stueckgueter .ja .ja .nein = .ja ∧ liegegeldAnspruch604 .stueckgueter .ja .nein .ja = .ja ∧
    liegegeldAnspruch604 .stueckgueter .nein .ja .nein = .offen ∧ liegegeldAnspruch604 .stueckgueter .ja .nein .nein = .offen ∧
    liegegeldAnspruch604 .schiffImGanzen .ja .ja .nein = .offen ∧
    anspruch604Cent .ersetzt 5 (some 1000) 0 = some 5000 ∧ anspruch604Cent .ergaenzt 5 (some 1000) 0 = some 5000 ∧
    anspruch604Cent .ersetzt 5 (some 1000) 7000 = some 7000 ∧ anspruch604Cent .ergaenzt 5 (some 1000) 7000 = some 12000 ∧
    anspruch604Cent .ersetzt 5 (some 1000) 5000 = some 5000 ∧ anspruch604Cent .ergaenzt 5 (some 1000) 5000 = some 10000 ∧
    anspruch604Cent .ersetzt 5 none 7000 = none ∧ anspruch604Cent .ergaenzt 5 none 7000 = none ∧
    unterfrachtMassgeblich .schiffImGanzen true = .ja ∧ unterfrachtMassgeblich .verhaeltnismaessigerTeil true = .ja ∧
    unterfrachtMassgeblich .bestimmtBezeichneterRaum true = .ja ∧ unterfrachtMassgeblich .schiffImGanzen false = .offen ∧
    unterfrachtMassgeblich .stueckgueter true = .offen ∧
    sorgfaltspflichtVerfrachter true .stauen = .ja ∧ sorgfaltspflichtVerfrachter true .andere = .offen ∧
    sorgfaltspflichtVerfrachter false .stauen = .offen ∧
    haftungVerfrachter .ja .ja .nein = .ja ∧ haftungVerfrachter .ja .ja .ja = .nein ∧ haftungVerfrachter .nein .ja .nein = .nein ∧
    haftungVerfrachter .ja .nein .nein = .nein ∧ haftungVerfrachter .ja .ja .offen = .offen ∧ haftungVerfrachter .offen .ja .nein = .offen := by
  decide +kernel

/-- **Beispiele (§§ 607 bis 609):** Zurechnung, Befreiung mit Vermutung und Gegenbeweis, falsche Angabe, Zusammenführung. -/
theorem befreiung_607_609_beispiele :
    zugerechnetesVerschulden .leute .fuehrung .ja = .nein ∧ zugerechnetesVerschulden .schiffsbesatzung .feuer .ja = .nein ∧
    zugerechnetesVerschulden .leute .massnahmeUeberwiegendFuerLadung .ja = .ja ∧ zugerechnetesVerschulden .leute .sonstige .ja = .ja ∧
    zugerechnetesVerschulden .leute .sonstige .offen = .offen ∧ zugerechnetesVerschulden .verfrachterSelbst .fuehrung .ja = .ja ∧
    zugerechnetesVerschulden .andere .sonstige .ja = .offen ∧
    gehoertZurBedienung .bedienung = true ∧ gehoertZurBedienung .feuer = false ∧
    ursacheAusGefahr .offen .ja = .ja ∧ ursacheAusGefahr .offen .offen = .offen ∧ ursacheAusGefahr .nein .ja = .nein ∧
    ursacheAusGefahr .ja .nein = .ja ∧
    befreit608 .seegefahr .ja .nein = .ja ∧ befreit608 .seegefahr .ja .ja = .nein ∧ befreit608 .seegefahr .nein .nein = .nein ∧
    befreit608 .seegefahr .ja .offen = .offen ∧ befreit608 .schwundMaengelNatur .ja .nein = .ja ∧
    befreit608 .rettung .ja .nein = .ja ∧ befreit608 .andere .ja .nein = .offen ∧
    haftungsfrei609 .befrachter .ja .ja = .ja ∧ haftungsfrei609 .ablader .ja .ja = .ja ∧ haftungsfrei609 .befrachter .nein .ja = .nein ∧
    haftungsfrei609 .befrachter .ja .nein = .nein ∧ haftungsfrei609 .befrachter .ja .offen = .offen ∧ haftungsfrei609 .andere .ja .ja = .offen ∧
    haftungNachBefreiungen .ja .nein .nein = .ja ∧ haftungNachBefreiungen .ja .ja .nein = .nein ∧
    haftungNachBefreiungen .ja .nein .ja = .nein ∧ haftungNachBefreiungen .ja .offen .nein = .offen ∧
    haftungNachBefreiungen .nein .nein .nein = .nein := by
  decide +kernel

end AustrianLawLean.UGB.AbnahmeStueckgueterHaftungVerfrachter

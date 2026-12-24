import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.Schiffer

/-!
# Seehandel: Besichtigung, Anzeige von Verlust oder Beschädigung, Jahresfrist, Kosten und Frachtzahlung (§§ 610 bis 615 UGB)

Fassung: RIS, geltende Fassung vom 18. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 610 (`NOR12022144`), § 611 (`NOR12022145`), § 612 (`NOR12022146`), § 613 (`NOR12022147`), § 614 (`NOR12022148`), § 615 (`NOR12022149`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘, im Anschluss an die Haftung des Verfrachters (§§ 606 bis 609, Modul zu Abnahme von Stückgütern und Haftung des Verfrachters); Inkrafttreten laut RIS: 1. 1. 1940 (zuletzt geändert durch dRGBl. I S 2501/1939). **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung (RIS, 18. 12. 2026):** Der RIS-Text der §§ 610 bis 615 trägt keinen Aufhebungs- und keinen Derogationsvermerk. Zur Geltung des Fünften Buches insgesamt gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10, §§ 474 bis 480) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen), kein authentischer Text, Vermerke ‚aufgehoben‘ nur bei § 474 und ‚derogiert‘ bei § 521 und § 566 Abs 2. Das Modell rechnet nach dem RIS-Text. Modelliert ist: die Besichtigung vor der Übernahme und die Zuziehung der Gegenpartei (§ 610), Form, Zeitpunkt und Inhalt der Anzeige von Verlust oder Beschädigung, ihre Entbehrlichkeit bei Feststellung und die Vermutung bei fehlender Anzeige (§ 611), die Jahresfrist für die gerichtliche Geltendmachung (§ 612), die Kosten der Besichtigung (§ 613), die Zahlungspflicht des Empfängers und die Auslieferung gegen Zahlung (§ 614) und das Recht des Verfrachters, bis zur Zahlung oder Sicherstellung von Haverei, Bergungs- und Hilfskosten und Bodmereigeldern nicht auszuliefern (§ 615). Wo der Text schweigt, ist das Ergebnis `offen`, nie ‚nein‘; ‚nein‘ steht nur, wo der Text es bestimmt oder eine notwendige Bedingung feststehend fehlt.

Zitate:
* **§ 610 UGB:**
  * § 610 Satz 1: „Bevor der Empfänger die Güter übernimmt, kann er und der Schiffer, um den Zustand der Güter oder um deren Maß, Zahl oder Gewicht festzustellen, sie durch die zuständige Behörde oder durch die hierzu amtlich bestellten Sachverständigen besichtigen lassen.“
  * § 610 Satz 2: „Die Gegenpartei ist, soweit tunlich, zuzuziehen.“
* **§ 611 UGB:**
  * § 611 Abs 1 Satz 1: „Ein Verlust oder eine Beschädigung der Güter ist dem Verfrachter oder seinem Vertreter im Löschungshafen spätestens bei der Auslieferung der Güter an den schriftlich anzuzeigen, der nach dem Frachtvertrag zum Empfang der Güter berechtigt ist.“
  * § 611 Abs 1 Satz 2: „War der Verlust oder die Beschädigung äußerlich nicht erkennbar, so genügt es, wenn die Anzeige innerhalb von drei Tagen nach diesem Zeitpunkt abgesandt wird.“
  * § 611 Abs 1 Satz 3: „In der Anzeige ist der Verlust oder die Beschädigung allgemein zu kennzeichnen.“
  * § 611 Abs 2: „Der Anzeige bedarf es nicht, wenn der Zustand der Güter oder deren Maß, Zahl oder Gewicht spätestens in dem im Abs. 1 Satz 1 genannten Zeitpunkt unter Zuziehung beider Parteien durch die zuständige Behörde oder durch die hierzu amtlich bestellten Sachverständigen festgestellt worden ist.“
  * § 611 Abs 3: „Ist ein Verlust oder eine Beschädigung der Güter weder angezeigt noch festgestellt worden, so wird vermutet, daß der Verfrachter die Güter so abgeliefert hat, wie sie im Konossement beschrieben sind, und daß, falls ein Verlust oder eine Beschädigung der Güter nachgewiesen ist, dieser Schaden auf einem Umstand beruht, den der Verfrachter nicht zu vertreten hat.“
* **§ 612 UGB:**
  * § 612: „Der Verfrachter wird von jeder Haftung für Verluste oder Beschädigungen der Güter frei, wenn der Anspruch nicht innerhalb eines Jahres seit der Auslieferung der Güter (§ 611 Abs. 1 Satz 1) oder seit dem Zeitpunkt, zu dem sie hätten ausgeliefert werden müssen, gerichtlich geltend gemacht wird.“
* **§ 613 UGB:**
  * § 613 Abs 1: „Die Kosten der Besichtigung trägt der Antragsteller.“
  * § 613 Abs 2: „Ist die Besichtigung von dem Empfänger beantragt und wird ein Verlust oder eine Beschädigung ermittelt, wofür der Verfrachter Ersatz zu leisten hat, so fallen diesem die Kosten zur Last.“
* **§ 614 UGB:**
  * § 614 Abs 1: „Durch die Annahme der Güter wird der Empfänger verpflichtet, nach Maßgabe des Frachtvertrags oder des Konnossements, auf deren Grund die Empfangnahme geschieht, die Fracht nebst allen Nebengebühren sowie das etwaige Liegegeld zu bezahlen, die ausgelegten Zölle und übrigen Auslagen zu erstatten und die ihm sonst obliegenden Verpflichtungen zu erfüllen.“
  * § 614 Abs 2: „Der Verfrachter hat die Güter gegen Zahlung der Fracht und gegen Erfüllung der übrigen Verpflichtungen des Empfängers auszuliefern.“
* **§ 615 UGB:**
  * § 615 Abs 1: „Der Verfrachter ist nicht verpflichtet, die Güter früher auszuliefern, als bis die darauf haftenden Beiträge zur großen Haverei, Bergungs- und Hilfskosten und Bodmereigelder bezahlt oder sichergestellt sind.“
  * § 615 Abs 2: „Ist die Verbodmung für Rechnung des Reeders geschehen, so gilt diese Vorschrift unbeschadet der Verpflichtung des Verfrachters, für die Befreiung der Güter von der Bodmereischuld noch vor der Auslieferung zu sorgen.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 610, § 611, § 612, § 613, § 614 und § 615 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §610“ bis „UGB §615“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 611 Abs 1 Satz 1 verlangt die Anzeige ‚spätestens bei der Auslieferung‘, Satz 2 lässt bei äußerlich nicht erkennbarem Verlust oder Beschädigung die Absendung ‚innerhalb von drei Tagen nach diesem Zeitpunkt‘ genügen. Das Modell nimmt als Zeitpunkt der Anzeige bei Satz 1 den Tag des Zugangs, bei Satz 2 den Tag der Absendung (zwei getrennte Eingaben von `anzeigeRechtzeitig611`; der Absendungstag liegt nicht nach dem Zugangstag); ist die Erkennbarkeit offen, rechnet es beide Lesarten, Satz 1 mit dem Zugangstag und Satz 2 mit dem Absendungstag, und gibt dazwischen `offen`, wenn sie verschieden ausgehen: Wird die Anzeige am Auslieferungstag abgesandt und geht sie erst einen Tag später zu, ist sie nach Satz 2 rechtzeitig, nach Satz 1 verspätet, und das Modell gibt bei offener Erkennbarkeit `offen`, nicht `ja` (`zugang_absendung_611_beispiele`). Ob der Tag der Auslieferung bei den drei Tagen mitzählt, sagt der Text nicht; das Modell zählt ihn nicht mit (drei volle Tage danach, `dreiTageEnde`). Die Absendung ist eine Handlung innerhalb einer Frist; das Ende rückt daher nach der Voreinstellung des Zivilrechts (`Fristfunktion.zivilrecht`, `Grundlagen.Fristende`) auf den nächsten Werktag.
* § 611 Abs 1 Satz 1 nennt die Anzeige ‚dem Verfrachter oder seinem Vertreter im Löschungshafen‘; wer Vertreter ist, sagt der Text nicht (andere Adressaten: `offen`). Wie genau der Verlust oder die Beschädigung ‚allgemein‘ gekennzeichnet sein muss (Satz 3), ist eine Wertung der Eingabe.
* § 611 Abs 3 sagt ‚weder angezeigt noch festgestellt‘ und nicht, ob eine verspätete oder formwidrige Anzeige als Anzeige zählt; das Modell nimmt die Angabe ‚angezeigt‘ als Wertung des Aufrufers (`anzeigeWirksam` rechnet Form und Zeitpunkt zusammen). Die Vermutung ist als bestehend modelliert; ob und wie sie widerlegt wird, sagt der Text nicht.
* § 612 sagt ‚seit der Auslieferung der Güter … oder seit dem Zeitpunkt, zu dem sie hätten ausgeliefert werden müssen‘; das Modell nimmt die tatsächliche Auslieferung, wenn sie stattfand, sonst den Zeitpunkt, zu dem ausgeliefert hätte werden müssen (`jahresfristBeginn`). Der Tag des Ereignisses zählt nicht mit; das Ende ist der Tag mit derselben Zahl im folgenden Jahr (`Datum.plusJahre`), verschoben nach der Voreinstellung des Zivilrechts, weil die gerichtliche Geltendmachung eine Handlung ist. Ob § 612 eine Verjährungs- oder Präklusivfrist ist, sagt der Text nicht (‚wird … frei‘); das Modell gibt die Rechtsfolge ‚frei von der Haftung‘ unabhängig davon.
* § 613 Abs 2 sagt, bei Besichtigung auf Antrag des Empfängers und ermitteltem ersatzpflichtigem Verlust ‚fallen‘ dem Verfrachter die Kosten zur Last; das Modell nimmt das als Ausnahme zu Abs 1 (der Antragsteller trägt). Beantragt der Schiffer, sagt Abs 2 nichts (`offen`).
* § 614 Abs 2 sagt nicht ausdrücklich, dass der Verfrachter die Auslieferung bis zur Zahlung verweigern darf (‚gegen Zahlung‘); das Modell gibt nur die Auslieferungspflicht bei Zahlung und Erfüllung (`ja`), sonst `offen`. § 615 Abs 1 formuliert dagegen ausdrücklich ‚nicht verpflichtet‘.

## Befunde

* **Besichtigung (`besichtigung_610_gdw`):** Vor der Übernahme können Empfänger und Schiffer die Güter durch die zuständige Behörde oder amtlich bestellte Sachverständige besichtigen lassen; die Gegenpartei ist, soweit tunlich, zuzuziehen.
* **Anzeige (`anzeige_611_gdw`, `entbehrlich_611_gdw`, `vermutung_611_gdw`):** Die Anzeige muss schriftlich an Verfrachter oder Vertreter im Löschungshafen gehen und den Schaden allgemein kennzeichnen; sie ist spätestens bei der Auslieferung zu machen, bei äußerlich nicht erkennbarem Schaden genügt die Absendung binnen drei Tagen; sie entfällt bei Feststellung unter Zuziehung beider Parteien; fehlen Anzeige und Feststellung, gilt die Vermutung ordnungsgemäßer Ablieferung.
* **Jahresfrist (`verjaehrung_612_gdw`, `jahresfrist_beispiele`):** Der Verfrachter wird frei, wenn der Anspruch nicht innerhalb eines Jahres seit Auslieferung oder geschuldeter Auslieferung gerichtlich geltend gemacht wird; fällt das Ende auf einen freien Tag, rückt es.
* **Kosten (`kosten_613_gdw`):** Die Kosten trägt der Antragsteller; hat der Empfänger beantragt und ist ein ersatzpflichtiger Verlust ermittelt, trägt sie der Verfrachter.
* **Frachtzahlung (`zahlung_614_gdw`):** Mit der Annahme wird der Empfänger zur Zahlung von Fracht, Nebengebühren, Liegegeld und Auslagen verpflichtet; die Auslieferung geschieht gegen Zahlung.
* **Zurückbehaltung (`zurueckbehaltung_615_gdw`):** Der Verfrachter ist nicht zur früheren Auslieferung verpflichtet, wenn Haverei, Bergungs- und Hilfskosten oder Bodmereigelder weder bezahlt noch sichergestellt sind; die Pflicht, bei Verbodmung für Rechnung des Reeders die Befreiung von der Bodmereischuld zu besorgen, bleibt unberührt.

**Annahmen:**
* Tatsachen (Antragsteller, Besichtigungsstelle, Adressat, Zeitpunkte, Anspruchsart) sind Pflichteingaben ohne Voreinstellung; ungewisse Tatsachen und unbestimmte Rechtsbegriffe (Tunlichkeit, Schriftlichkeit, allgemeine Kennzeichnung, Erkennbarkeit, Feststellung, Nachweis, Sicherstellung) sind Wertungen, ebenfalls Pflichteingaben ohne Vorgabewert (der Aufrufer übergibt `.offen`, wo nichts feststeht).
* Beträge in ganzen Cent. Fristen werden nach `Grundlagen.Fristende` gerechnet; der Stichtag einer noch nicht erhobenen Geltendmachung wird vom Aufrufer übergeben.
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; zur Geltung des Fünften Buches siehe den Absatz ‚Geltung‘ im Kopf.

## Nicht modelliert

* Das Verfahren der Besichtigung im Einzelnen (Behörde, Sachverständige, Verfahren, Gebühren), der Inhalt der Anzeige im Einzelnen, die Beweiswürdigung zur Vermutung des § 611 Abs 3, Höhe von Fracht, Nebengebühren, Liegegeld, Zöllen und Auslagen im Einzelnen sowie Beitragsberechnung der großen Haverei, Bergungs- und Hilfskosten und Bodmereigelder (nur die Bedingung ‚bezahlt oder sichergestellt‘).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 610 bis 615 UGB (Seehandel, Frachtgeschäft: Besichtigung, Anzeige von Verlust oder Beschädigung mit drei Tagen, Vermutung, Jahresfrist, Kosten der Besichtigung, Zahlung gegen Auslieferung, Zurückbehaltung bis Sicherstellung) | `besichtigung_610_gdw`, `anzeige_611_gdw`, `entbehrlich_611_gdw`, `vermutung_611_gdw`, `verjaehrung_612_gdw`, `kosten_613_gdw`, `zahlung_614_gdw`, `zurueckbehaltung_615_gdw`

namespace AustrianLawLean.UGB.BesichtigungAnzeigeFrachtzahlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion Ende argKalender)
open AustrianLawLean.UGB.Schiffer (nurJa)

/-! ## § 610: Besichtigung -/

/-- Wer die Besichtigung beantragt (§ 610 Satz 1: der Empfänger und der Schiffer); ‚andere‘ ist jede weitere Person. -/
inductive Antragsteller where
  | empfaenger
  | schiffer
  | andere
  deriving DecidableEq, Repr

/-- Wer besichtigt (§ 610 Satz 1: die zuständige Behörde oder die amtlich bestellten Sachverständigen); ‚andere‘ ist jede weitere Stelle. -/
inductive Besichtigungsstelle where
  | zustaendigeBehoerde
  | amtlichBestellteSachverstaendige
  | andere
  deriving DecidableEq, Repr

/-- Was festgestellt werden soll (§ 610 Satz 1: der Zustand der Güter oder deren Maß, Zahl oder Gewicht); ‚andere‘ ist jedes weitere Ziel. -/
inductive Feststellungsziel where
  | zustand
  | mass
  | zahl
  | gewicht
  | andere
  deriving DecidableEq, Repr

/-- § 610 Satz 1: Bevor der Empfänger die Güter übernimmt, kann er und der Schiffer, um den Zustand der Güter oder um deren Maß, Zahl oder Gewicht festzustellen, sie durch die zuständige Behörde oder durch die hierzu amtlich bestellten Sachverständigen besichtigen lassen: Die Befugnis besteht (`ja`) für Empfänger und Schiffer vor der Übernahme, mit einer der genannten Stellen und einem der genannten Ziele; sonst sagt § 610 nichts (`offen`, nie `nein`).
    @key p610/t1/satz1 -/
def besichtigungBefugt (a : Antragsteller) (s : Besichtigungsstelle) (z : Feststellungsziel) (vorUebernahme : Bool) : Wertung :=
  if a ≠ .andere ∧ s ≠ .andere ∧ z ≠ .andere ∧ vorUebernahme = true then .ja else .offen

/-- § 610 Satz 2: Die Gegenpartei ist, soweit tunlich, zuzuziehen: Die Pflicht besteht (`ja`), wenn das Zuziehen tunlich ist, sie besteht nicht (`nein`), wenn es feststehend untunlich ist; bei anderen Antragstellern sagt § 610 nichts (`offen`).
    @key p610/t1/satz2 -/
def gegenparteiZuzuziehen (a : Antragsteller) (tunlich : Wertung) : Wertung :=
  match a with
  | .andere => .offen
  | _ => tunlich

/-- **Befund (§ 610):** Die Befugnis besteht genau für Empfänger oder Schiffer vor der Übernahme mit genannter Stelle und genanntem Ziel, sonst `offen`, nie `nein`; die Pflicht zur Zuziehung folgt der Tunlichkeit. -/
theorem besichtigung_610_gdw (a : Antragsteller) (s : Besichtigungsstelle) (z : Feststellungsziel) (v : Bool) (t : Wertung) :
    (besichtigungBefugt a s z v = .ja ↔ a ≠ .andere ∧ s ≠ .andere ∧ z ≠ .andere ∧ v = true) ∧ besichtigungBefugt a s z v ≠ .nein ∧
    (a ≠ .andere → gegenparteiZuzuziehen a t = t) ∧ gegenparteiZuzuziehen .andere t = .offen := by
  refine ⟨?_, ?_, fun h => ?_, rfl⟩
  · cases a <;> cases s <;> cases z <;> cases v <;> simp [besichtigungBefugt]
  · cases a <;> cases s <;> cases z <;> cases v <;> simp [besichtigungBefugt]
  · cases a <;> simp_all [gegenparteiZuzuziehen]

/-! ## § 611: Anzeige von Verlust oder Beschädigung -/

/-- Wem die Anzeige gemacht wird (§ 611 Abs 1 Satz 1): dem Verfrachter oder seinem Vertreter im Löschungshafen; ‚andere‘ ist jeder weitere Adressat. -/
inductive Adressat611 where
  | verfrachter
  | vertreterImLoeschungshafen
  | andere
  deriving DecidableEq, Repr

/-- Form und Inhalt der Anzeige (§ 611 Abs 1 Satz 1 und 3): Adressat, Schriftlichkeit und allgemeine Kennzeichnung des Verlusts oder der Beschädigung. -/
structure Anzeige611 where
  adressat : Adressat611
  schriftlich : Wertung
  kennzeichnetAllgemein : Wertung
  deriving DecidableEq, Repr

/-- Ob der Adressat genügt: Verfrachter oder Vertreter im Löschungshafen (`ja`), jeder andere `offen`. -/
def adressatGenuegt (a : Adressat611) : Wertung :=
  match a with
  | .andere => .offen
  | _ => .ja

/-- § 611 Abs 1 Satz 1 und 3: Der Verlust oder die Beschädigung ist dem Verfrachter oder seinem Vertreter im Löschungshafen schriftlich anzuzeigen, und in der Anzeige ist der Verlust oder die Beschädigung allgemein zu kennzeichnen: Die Form genügt (`ja`), wenn Adressat, Schriftlichkeit und allgemeine Kennzeichnung feststehen; sie genügt nicht (`nein`), wenn die Schriftlichkeit oder die Kennzeichnung feststehend fehlt; sonst `offen`.
    @key p611/abs1/satz1, p611/abs1/satz3 -/
def anzeigeFormGenuegt (a : Anzeige611) : Wertung :=
  Wertung.und (adressatGenuegt a.adressat) (Wertung.und a.schriftlich a.kennzeichnetAllgemein)

/-- Das Ende der drei Tage des § 611 Abs 1 Satz 2: drei Tage nach der Auslieferung (der Tag der Auslieferung zählt nicht mit), das Ende rückt als Handlungsfrist nach der Voreinstellung des Zivilrechts (`Fristfunktion.zivilrecht`).
    @key p611/abs1/satz2 -/
def dreiTageEnde (auslieferung : Datum) : Ende :=
  Fristfunktion.zivilrecht.ende (argKalender .offen) (Datum.plusTage auslieferung 3).toTag

/-- § 611 Abs 1 Satz 1 und 2: Die Anzeige ist spätestens bei der Auslieferung zu machen (Satz 1); war der Verlust oder die Beschädigung äußerlich nicht erkennbar, genügt es, wenn die Anzeige innerhalb von drei Tagen nach diesem Zeitpunkt abgesandt wird (Satz 2). Satz 1 rechnet mit dem Tag des Zugangs (`zugang`), Satz 2 mit dem Tag der Absendung (`absendung`, nicht nach dem Zugang). Rechtzeitig ist die Anzeige (`ja`), wenn sie nach der anwendbaren Regel rechtzeitig ist, nicht rechtzeitig (`nein`), wenn nicht; ist offen, ob der Verlust äußerlich erkennbar war, gilt das Ergebnis, wenn beide Lesarten (Satz 1 mit dem Zugang, Satz 2 mit der Absendung) übereinstimmen, sonst `offen`.
    @key p611/abs1/satz1, p611/abs1/satz2 -/
def anzeigeRechtzeitig611 (aeusserlichErkennbar : Wertung) (auslieferung zugang absendung : Datum) : Wertung :=
  let beiAuslieferung := Wertung.ofBool (Datum.le zugang auslieferung)
  let binnenDreiTage := (dreiTageEnde auslieferung).rechtzeitig absendung.toTag
  match aeusserlichErkennbar with
  | .ja => beiAuslieferung
  | .nein => binnenDreiTage
  | .offen => if beiAuslieferung = binnenDreiTage then beiAuslieferung else .offen

/-- § 611 Abs 1: Die Anzeige ist wirksam (`ja`), wenn Form und Zeitpunkt feststehend genügen (Kleene-Und); sie ist nicht wirksam (`nein`), wenn eines von beiden feststehend fehlt; sonst `offen`.
    @key p611/abs1/satz1 -/
def anzeigeWirksam (a : Anzeige611) (aeusserlichErkennbar : Wertung) (auslieferung zugang absendung : Datum) : Wertung :=
  Wertung.und (anzeigeFormGenuegt a) (anzeigeRechtzeitig611 aeusserlichErkennbar auslieferung zugang absendung)

/-- § 611 Abs 2: Der Anzeige bedarf es nicht, wenn der Zustand der Güter oder deren Maß, Zahl oder Gewicht spätestens im Zeitpunkt der Auslieferung unter Zuziehung beider Parteien durch die zuständige Behörde oder die amtlich bestellten Sachverständigen festgestellt worden ist: Die Anzeige ist entbehrlich (`ja`), wenn alle drei Voraussetzungen feststehen; sie ist nach Abs 2 nicht entbehrlich (`nein`), wenn eine feststehend fehlt (es bleibt bei Abs 1); sonst `offen`.
    @key p611/abs2 -/
def anzeigeEntbehrlich (festgestelltSpaetestensBeiAuslieferung beideParteienZugezogen durchBehoerdeOderSachverstaendige : Wertung) : Wertung :=
  Wertung.und festgestelltSpaetestensBeiAuslieferung (Wertung.und beideParteienZugezogen durchBehoerdeOderSachverstaendige)

/-- § 611 Abs 3 (erster Teil): Ist ein Verlust oder eine Beschädigung der Güter weder angezeigt noch festgestellt worden, so wird vermutet, dass der Verfrachter die Güter so abgeliefert hat, wie sie im Konnossement beschrieben sind: Die Vermutung besteht (`ja`), wenn weder Anzeige noch Feststellung feststehen (beide ‚nein‘); sie besteht nicht (`nein`), wenn eines davon feststeht (‚ja‘); sonst `offen`.
    @key p611/abs3 -/
def vermutetOrdnungsgemaessAbgeliefert (angezeigt festgestellt : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht angezeigt) (Wertung.nicht festgestellt)

/-- § 611 Abs 3 (zweiter Teil): … und dass, falls ein Verlust oder eine Beschädigung der Güter nachgewiesen ist, dieser Schaden auf einem Umstand beruht, den der Verfrachter nicht zu vertreten hat: Die Vermutung besteht (`ja`), wenn weder Anzeige noch Feststellung vorliegen und der Verlust oder die Beschädigung nachgewiesen ist; sie besteht nicht (`nein`), wenn eines davon feststehend fehlt; sonst `offen`.
    @key p611/abs3 -/
def vermutetNichtZuVertreten (angezeigt festgestellt verlustNachgewiesen : Wertung) : Wertung :=
  Wertung.und (vermutetOrdnungsgemaessAbgeliefert angezeigt festgestellt) verlustNachgewiesen

/-- **Befund (§ 611 Abs 1 Satz 1 und 3):** Die Form genügt genau, wenn Adressat, Schriftlichkeit und Kennzeichnung feststehen; sie genügt nicht genau, wenn Schriftlichkeit oder Kennzeichnung feststehend fehlt. -/
theorem anzeige_611_gdw (a : Anzeige611) :
    (anzeigeFormGenuegt a = .ja ↔ a.adressat ≠ .andere ∧ a.schriftlich = .ja ∧ a.kennzeichnetAllgemein = .ja) ∧
    (anzeigeFormGenuegt a = .nein ↔ a.schriftlich = .nein ∨ a.kennzeichnetAllgemein = .nein) := by
  obtain ⟨ad, s, k⟩ := a
  cases ad <;> cases s <;> cases k <;> simp [anzeigeFormGenuegt, adressatGenuegt, Wertung.und]

/-- Entfaltet die Definitionen (`rfl`): Bei äußerlich erkennbarem Verlust zählt der Tag bis zur Auslieferung (Satz 1), bei nicht erkennbarem das Ende der drei Tage (Satz 2). -/
theorem anzeige_frist_611 (auslieferung zugang absendung : Datum) :
    anzeigeRechtzeitig611 .ja auslieferung zugang absendung = Wertung.ofBool (Datum.le zugang auslieferung) ∧
    anzeigeRechtzeitig611 .nein auslieferung zugang absendung = (dreiTageEnde auslieferung).rechtzeitig absendung.toTag := ⟨rfl, rfl⟩

/-- **Befund (§ 611 Abs 2):** Die Anzeige ist genau dann entbehrlich, wenn alle drei Voraussetzungen feststehen; sie ist nach Abs 2 nicht entbehrlich genau, wenn eine feststehend fehlt. -/
theorem entbehrlich_611_gdw (f b d : Wertung) :
    (anzeigeEntbehrlich f b d = .ja ↔ f = .ja ∧ b = .ja ∧ d = .ja) ∧
    (anzeigeEntbehrlich f b d = .nein ↔ f = .nein ∨ b = .nein ∨ d = .nein) := by
  cases f <;> cases b <;> cases d <;> simp [anzeigeEntbehrlich, Wertung.und]

/-- **Befund (§ 611 Abs 3):** Die Vermutung besteht genau, wenn weder Anzeige noch Feststellung vorliegen (beide ‚nein‘), und nicht genau, wenn eines davon feststeht; die zweite Vermutung braucht zusätzlich den Nachweis von Verlust oder Beschädigung. -/
theorem vermutung_611_gdw (a f n : Wertung) :
    (vermutetOrdnungsgemaessAbgeliefert a f = .ja ↔ a = .nein ∧ f = .nein) ∧
    (vermutetOrdnungsgemaessAbgeliefert a f = .nein ↔ a = .ja ∨ f = .ja) ∧
    (vermutetNichtZuVertreten a f n = .ja ↔ a = .nein ∧ f = .nein ∧ n = .ja) ∧
    (n = .nein → vermutetNichtZuVertreten a f n = .nein) := by
  refine ⟨?_, ?_, ?_, fun h => ?_⟩
  · cases a <;> cases f <;> simp [vermutetOrdnungsgemaessAbgeliefert, Wertung.und, Wertung.nicht]
  · cases a <;> cases f <;> simp [vermutetOrdnungsgemaessAbgeliefert, Wertung.und, Wertung.nicht]
  · cases a <;> cases f <;> cases n <;> simp [vermutetNichtZuVertreten, vermutetOrdnungsgemaessAbgeliefert, Wertung.und, Wertung.nicht]
  · subst h
    cases a <;> cases f <;> simp [vermutetNichtZuVertreten, vermutetOrdnungsgemaessAbgeliefert, Wertung.und, Wertung.nicht]

/-! ## § 612: Jahresfrist -/

/-- Die Art des Anspruchs (§ 612: Verluste oder Beschädigungen der Güter); ‚andere‘ ist jeder weitere Anspruch. -/
inductive Anspruchsart612 where
  | verlustOderBeschaedigung
  | andere
  deriving DecidableEq, Repr

/-- § 612: Beginn der Jahresfrist ist die Auslieferung der Güter (§ 611 Abs 1 Satz 1) oder, wenn nicht ausgeliefert wurde, der Zeitpunkt, zu dem sie hätten ausgeliefert werden müssen.
    @key p612/t1 -/
def jahresfristBeginn (ausgeliefert : Bool) (auslieferung haetteAusgeliefertWerdenMuessen : Datum) : Datum :=
  if ausgeliefert then auslieferung else haetteAusgeliefertWerdenMuessen

/-- § 612: Das Ende der Jahresfrist: ein Jahr nach dem Beginn (der Tag des Ereignisses zählt nicht mit), das Ende rückt als Frist für eine Handlung (gerichtliche Geltendmachung) nach der Voreinstellung des Zivilrechts (`Fristfunktion.zivilrecht`).
    @key p612/t1 -/
def jahresfristEnde (beginn : Datum) : Ende :=
  Fristfunktion.zivilrecht.ende (argKalender .offen) (Datum.plusJahre beginn 1).toTag

/-- Ob der Anspruch rechtzeitig gerichtlich geltend gemacht wurde: am angegebenen Tag (`ja` bis zum Ende, `nein` danach); ist er noch nicht geltend gemacht, `nein`, wenn am Stichtag die Frist schon ausgelaufen ist, sonst `offen`.
    @key p612/t1 -/
def rechtzeitigGeltendGemacht (beginn stichtag : Datum) (geltendGemachtAm : Option Datum) : Wertung :=
  match geltendGemachtAm with
  | some t => (jahresfristEnde beginn).rechtzeitig t.toTag
  | none => if (jahresfristEnde beginn).rechtzeitig stichtag.toTag = .nein then .nein else .offen

/-- § 612: Der Verfrachter wird von jeder Haftung für Verluste oder Beschädigungen der Güter frei, wenn der Anspruch nicht innerhalb eines Jahres seit der Auslieferung der Güter oder seit dem Zeitpunkt, zu dem sie hätten ausgeliefert werden müssen, gerichtlich geltend gemacht wird: Die Freiheit besteht (`ja`), wenn die Geltendmachung nicht rechtzeitig war; sie besteht nicht (`nein`), wenn sie rechtzeitig war; bei anderen Ansprüchen sagt § 612 nichts (`offen`).
    @key p612/t1 -/
def haftungsfrei612 (art : Anspruchsart612) (beginn stichtag : Datum) (geltendGemachtAm : Option Datum) : Wertung :=
  match art with
  | .andere => .offen
  | .verlustOderBeschaedigung => Wertung.nicht (rechtzeitigGeltendGemacht beginn stichtag geltendGemachtAm)

/-- **Befund (§ 612):** Die Freiheit besteht genau, wenn die Geltendmachung nach dem Ende der Jahresfrist liegt, und nicht genau, wenn sie bis zum Ende erfolgt; ist nichts geltend gemacht, besteht sie genau, wenn am Stichtag die Frist ausgelaufen ist, und ist nie `nein`; bei anderen Ansprüchen sagt § 612 nichts. -/
theorem verjaehrung_612_gdw (b s t : Datum) :
    (haftungsfrei612 .verlustOderBeschaedigung b s (some t) = .ja ↔ (jahresfristEnde b).rechtzeitig t.toTag = .nein) ∧
    (haftungsfrei612 .verlustOderBeschaedigung b s (some t) = .nein ↔ (jahresfristEnde b).rechtzeitig t.toTag = .ja) ∧
    (haftungsfrei612 .verlustOderBeschaedigung b s none = .ja ↔ (jahresfristEnde b).rechtzeitig s.toTag = .nein) ∧
    haftungsfrei612 .verlustOderBeschaedigung b s none ≠ .nein ∧
    (∀ g, haftungsfrei612 .andere b s g = .offen) := by
  refine ⟨?_, ?_, ?_, ?_, fun g => rfl⟩
  · simp only [haftungsfrei612, rechtzeitigGeltendGemacht]
    generalize (jahresfristEnde b).rechtzeitig t.toTag = w
    cases w <;> simp [Wertung.nicht]
  · simp only [haftungsfrei612, rechtzeitigGeltendGemacht]
    generalize (jahresfristEnde b).rechtzeitig t.toTag = w
    cases w <;> simp [Wertung.nicht]
  · simp only [haftungsfrei612, rechtzeitigGeltendGemacht]
    generalize (jahresfristEnde b).rechtzeitig s.toTag = w
    cases w <;> simp [Wertung.nicht]
  · simp only [haftungsfrei612, rechtzeitigGeltendGemacht]
    generalize (jahresfristEnde b).rechtzeitig s.toTag = w
    cases w <;> simp [Wertung.nicht]

/-! ## § 613: Kosten der Besichtigung -/

/-- § 613 Abs 1: Die Kosten der Besichtigung trägt der Antragsteller (`ja` für den Schiffer; für den Empfänger gilt Abs 1, soweit nicht Abs 2 dem Verfrachter die Kosten auferlegt: `nein`, wenn ein ersatzpflichtiger Verlust ermittelt ist, sonst Abs 1; bei anderen Antragstellern sagt § 613 nichts: `offen`).
    @key p613/abs1 -/
def antragstellerTraegtKosten (a : Antragsteller) (ersatzpflichtigerVerlustErmittelt : Wertung) : Wertung :=
  match a with
  | .schiffer => .ja
  | .empfaenger => Wertung.nicht ersatzpflichtigerVerlustErmittelt
  | .andere => .offen

/-- § 613 Abs 2: Ist die Besichtigung von dem Empfänger beantragt und wird ein Verlust oder eine Beschädigung ermittelt, wofür der Verfrachter Ersatz zu leisten hat, so fallen diesem die Kosten zur Last: Der Verfrachter trägt die Kosten (`ja`), wenn der Empfänger beantragt hat und ein ersatzpflichtiger Verlust ermittelt ist; sonst sagt Abs 2 nichts (`offen`).
    @key p613/abs2 -/
def verfrachterTraegtKosten (a : Antragsteller) (ersatzpflichtigerVerlustErmittelt : Wertung) : Wertung :=
  match a with
  | .empfaenger => nurJa ersatzpflichtigerVerlustErmittelt
  | _ => .offen

/-- **Befund (§ 613):** Der Schiffer als Antragsteller trägt die Kosten; der Empfänger trägt sie genau, wenn kein ersatzpflichtiger Verlust ermittelt ist; der Verfrachter trägt sie genau, wenn der Empfänger beantragt hat und ein solcher Verlust ermittelt ist (dann trägt der Antragsteller sie nicht). -/
theorem kosten_613_gdw (a : Antragsteller) (e : Wertung) :
    antragstellerTraegtKosten .schiffer e = .ja ∧
    (antragstellerTraegtKosten a e = .nein ↔ a = .empfaenger ∧ e = .ja) ∧
    (verfrachterTraegtKosten a e = .ja ↔ a = .empfaenger ∧ e = .ja) ∧
    (antragstellerTraegtKosten .empfaenger e = .ja ↔ e = .nein) := by
  refine ⟨rfl, ?_, ?_, ?_⟩
  · cases a <;> cases e <;> simp [antragstellerTraegtKosten, Wertung.nicht]
  · cases a <;> cases e <;> simp [verfrachterTraegtKosten, nurJa]
  · cases e <;> simp [antragstellerTraegtKosten, Wertung.nicht]

/-! ## § 614: Frachtzahlung und Auslieferung -/

/-- § 614 Abs 1 (erster Teil): Durch die Annahme der Güter wird der Empfänger verpflichtet, nach Maßgabe des Frachtvertrags oder des Konnossements die Fracht samt Nebengebühren und das etwaige Liegegeld zu zahlen, ausgelegte Zölle und Auslagen zu erstatten und die ihm sonst obliegenden Verpflichtungen zu erfüllen: Die Verpflichtung entsteht (`ja`), wenn die Annahme der Güter feststeht; sonst `offen`, nie `nein`.
    @key p614/abs1 -/
def empfaengerVerpflichtetDurchAnnahme (gueterAngenommen : Wertung) : Wertung := nurJa gueterAngenommen

/-- § 614 Abs 1 (zweiter Teil): Die Summe in Cent aus Fracht, Nebengebühren, Liegegeld und ausgelegten Zöllen und Auslagen.
    @key p614/abs1 -/
def empfaengerSchuldCent (fracht nebengebuehren liegegeld zoelleUndAuslagen : Nat) : Nat :=
  fracht + nebengebuehren + liegegeld + zoelleUndAuslagen

/-- § 614 Abs 2: Der Verfrachter hat die Güter gegen Zahlung der Fracht und gegen Erfüllung der übrigen Verpflichtungen des Empfängers auszuliefern: Die Pflicht zur Auslieferung gegen Zahlung besteht (`ja`), wenn Zahlung der Fracht und Erfüllung der übrigen Verpflichtungen feststehen; sonst `offen`, nie `nein` (der Text sagt nicht, dass er sonst nicht ausliefern darf).
    @key p614/abs2 -/
def auslieferungGegenZahlung (frachtGezahlt uebrigeVerpflichtungenErfuellt : Wertung) : Wertung :=
  nurJa (Wertung.und frachtGezahlt uebrigeVerpflichtungenErfuellt)

/-- **Befund (§ 614):** Die Verpflichtung des Empfängers entsteht genau mit der Annahme; die Summe ist mindestens jeder Posten; die Auslieferungspflicht besteht genau bei Zahlung und Erfüllung; beides ist nie `nein`. -/
theorem zahlung_614_gdw (g f u : Wertung) (a b c d : Nat) :
    (empfaengerVerpflichtetDurchAnnahme g = .ja ↔ g = .ja) ∧ empfaengerVerpflichtetDurchAnnahme g ≠ .nein ∧
    (a ≤ empfaengerSchuldCent a b c d ∧ b ≤ empfaengerSchuldCent a b c d ∧ c ≤ empfaengerSchuldCent a b c d ∧ d ≤ empfaengerSchuldCent a b c d) ∧
    empfaengerSchuldCent 0 0 0 0 = 0 ∧
    (auslieferungGegenZahlung f u = .ja ↔ f = .ja ∧ u = .ja) ∧ auslieferungGegenZahlung f u ≠ .nein := by
  refine ⟨?_, ?_, ?_, rfl, ?_, ?_⟩
  · cases g <;> simp [empfaengerVerpflichtetDurchAnnahme, nurJa]
  · cases g <;> simp [empfaengerVerpflichtetDurchAnnahme, nurJa]
  · simp only [empfaengerSchuldCent]
    omega
  · cases f <;> cases u <;> simp [auslieferungGegenZahlung, nurJa, Wertung.und]
  · cases f <;> cases u <;> simp [auslieferungGegenZahlung, nurJa, Wertung.und]

/-! ## § 615: Zurückbehaltung bis Zahlung oder Sicherstellung -/

/-- § 615 Abs 1: Der Verfrachter ist nicht verpflichtet, die Güter früher auszuliefern, als bis die darauf haftenden Beiträge zur großen Haverei, Bergungs- und Hilfskosten und Bodmereigelder bezahlt oder sichergestellt sind: Er ist nicht verpflichtet (`ja`), wenn feststeht, dass einer der drei Posten weder bezahlt noch sichergestellt ist (‚nein‘); sonst sagt § 615 Abs 1 nichts (`offen`, nie `nein`). Haftet ein Posten nicht auf den Gütern, übergibt der Aufrufer ‚ja‘.
    @key p615/abs1 -/
def auslieferungNichtGeschuldetVorSicherung (haverei bergungHilfe bodmerei : Wertung) : Wertung :=
  nurJa (Wertung.oder (Wertung.nicht haverei) (Wertung.oder (Wertung.nicht bergungHilfe) (Wertung.nicht bodmerei)))

/-- § 615 Abs 2: Ist die Verbodmung für Rechnung des Reeders geschehen, so gilt diese Vorschrift unbeschadet der Verpflichtung des Verfrachters, für die Befreiung der Güter von der Bodmereischuld noch vor der Auslieferung zu sorgen: Die Pflicht besteht (`ja`), wenn die Verbodmung für Rechnung des Reeders feststeht; sie hängt nicht von der Zahlung oder Sicherstellung nach Abs 1 ab; sonst `offen`, nie `nein`.
    @key p615/abs2 -/
def befreiungVonBodmereischuldGeboten (verbodmungFuerRechnungDesReeders : Wertung) : Wertung :=
  nurJa verbodmungFuerRechnungDesReeders

/-- **Befund (§ 615):** Der Verfrachter ist nicht verpflichtet genau, wenn einer der drei Posten feststehend weder bezahlt noch sichergestellt ist, sonst `offen`, nie `nein`; die Pflicht des Abs 2 besteht genau bei Verbodmung für Rechnung des Reeders und ist unabhängig von den Posten des Abs 1 (die Funktion nimmt sie nicht entgegen). -/
theorem zurueckbehaltung_615_gdw (h b d v : Wertung) :
    (auslieferungNichtGeschuldetVorSicherung h b d = .ja ↔ h = .nein ∨ b = .nein ∨ d = .nein) ∧
    auslieferungNichtGeschuldetVorSicherung h b d ≠ .nein ∧
    (befreiungVonBodmereischuldGeboten v = .ja ↔ v = .ja) ∧ befreiungVonBodmereischuldGeboten v ≠ .nein := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · cases h <;> cases b <;> cases d <;> simp [auslieferungNichtGeschuldetVorSicherung, nurJa, Wertung.oder, Wertung.nicht]
  · cases h <;> cases b <;> cases d <;> simp [auslieferungNichtGeschuldetVorSicherung, nurJa, Wertung.oder, Wertung.nicht]
  · cases v <;> simp [befreiungVonBodmereischuldGeboten, nurJa]
  · cases v <;> simp [befreiungVonBodmereischuldGeboten, nurJa]

/-- **Beispiele (§§ 610 bis 611):** Besichtigung, Zuziehung, Form der Anzeige, Zeitpunkt (Auslieferung Montag, 2. 11. 2026: erkennbar bis 2. 11. rechtzeitig, 3. 11. nicht; nicht erkennbar bis Donnerstag, 5. 11. rechtzeitig, 6. 11. nicht; ist die Erkennbarkeit offen: 2. 11. `ja`, 3. bis 5. 11. `offen`, 6. 11. `nein`; Auslieferung Mittwoch, 2. 12. 2026: drei Tage enden am Samstag, 5. 12., und rücken auf Montag, 7. 12.: 7. 12. `ja`, 8. 12. `nein`), Entbehrlichkeit und Vermutung. -/
theorem besichtigung_anzeige_beispiele :
    besichtigungBefugt .empfaenger .zustaendigeBehoerde .zustand true = .ja ∧ besichtigungBefugt .schiffer .amtlichBestellteSachverstaendige .gewicht true = .ja ∧
    besichtigungBefugt .empfaenger .zustaendigeBehoerde .zustand false = .offen ∧ besichtigungBefugt .andere .zustaendigeBehoerde .zahl true = .offen ∧
    besichtigungBefugt .empfaenger .andere .mass true = .offen ∧ besichtigungBefugt .empfaenger .zustaendigeBehoerde .andere true = .offen ∧
    gegenparteiZuzuziehen .empfaenger .ja = .ja ∧ gegenparteiZuzuziehen .schiffer .nein = .nein ∧ gegenparteiZuzuziehen .andere .ja = .offen ∧
    anzeigeFormGenuegt ⟨.verfrachter, .ja, .ja⟩ = .ja ∧ anzeigeFormGenuegt ⟨.vertreterImLoeschungshafen, .ja, .ja⟩ = .ja ∧
    anzeigeFormGenuegt ⟨.verfrachter, .nein, .ja⟩ = .nein ∧ anzeigeFormGenuegt ⟨.verfrachter, .ja, .nein⟩ = .nein ∧
    anzeigeFormGenuegt ⟨.andere, .ja, .ja⟩ = .offen ∧ anzeigeFormGenuegt ⟨.verfrachter, .offen, .ja⟩ = .offen ∧
    anzeigeRechtzeitig611 .ja ⟨2026, 11, 2⟩ ⟨2026, 11, 2⟩ ⟨2026, 11, 2⟩ = .ja ∧ anzeigeRechtzeitig611 .ja ⟨2026, 11, 2⟩ ⟨2026, 11, 3⟩ ⟨2026, 11, 3⟩ = .nein ∧
    anzeigeRechtzeitig611 .nein ⟨2026, 11, 2⟩ ⟨2026, 11, 5⟩ ⟨2026, 11, 5⟩ = .ja ∧ anzeigeRechtzeitig611 .nein ⟨2026, 11, 2⟩ ⟨2026, 11, 6⟩ ⟨2026, 11, 6⟩ = .nein ∧
    anzeigeRechtzeitig611 .offen ⟨2026, 11, 2⟩ ⟨2026, 11, 2⟩ ⟨2026, 11, 2⟩ = .ja ∧ anzeigeRechtzeitig611 .offen ⟨2026, 11, 2⟩ ⟨2026, 11, 3⟩ ⟨2026, 11, 3⟩ = .offen ∧
    anzeigeRechtzeitig611 .offen ⟨2026, 11, 2⟩ ⟨2026, 11, 5⟩ ⟨2026, 11, 5⟩ = .offen ∧ anzeigeRechtzeitig611 .offen ⟨2026, 11, 2⟩ ⟨2026, 11, 6⟩ ⟨2026, 11, 6⟩ = .nein ∧
    anzeigeRechtzeitig611 .nein ⟨2026, 12, 2⟩ ⟨2026, 12, 5⟩ ⟨2026, 12, 5⟩ = .ja ∧ anzeigeRechtzeitig611 .nein ⟨2026, 12, 2⟩ ⟨2026, 12, 7⟩ ⟨2026, 12, 7⟩ = .ja ∧
    anzeigeRechtzeitig611 .nein ⟨2026, 12, 2⟩ ⟨2026, 12, 8⟩ ⟨2026, 12, 8⟩ = .nein ∧ anzeigeRechtzeitig611 .ja ⟨2026, 12, 2⟩ ⟨2026, 12, 5⟩ ⟨2026, 12, 5⟩ = .nein ∧
    anzeigeWirksam ⟨.verfrachter, .ja, .ja⟩ .nein ⟨2026, 11, 2⟩ ⟨2026, 11, 5⟩ ⟨2026, 11, 5⟩ = .ja ∧
    anzeigeWirksam ⟨.verfrachter, .ja, .ja⟩ .nein ⟨2026, 11, 2⟩ ⟨2026, 11, 6⟩ ⟨2026, 11, 6⟩ = .nein ∧
    anzeigeWirksam ⟨.verfrachter, .nein, .ja⟩ .nein ⟨2026, 11, 2⟩ ⟨2026, 11, 5⟩ ⟨2026, 11, 5⟩ = .nein ∧
    anzeigeWirksam ⟨.verfrachter, .ja, .ja⟩ .offen ⟨2026, 11, 2⟩ ⟨2026, 11, 3⟩ ⟨2026, 11, 3⟩ = .offen ∧
    anzeigeWirksam ⟨.verfrachter, .ja, .ja⟩ .nein ⟨2026, 11, 2⟩ ⟨2026, 11, 4⟩ ⟨2026, 11, 2⟩ = .ja ∧
    anzeigeWirksam ⟨.verfrachter, .ja, .ja⟩ .ja ⟨2026, 11, 2⟩ ⟨2026, 11, 4⟩ ⟨2026, 11, 2⟩ = .nein ∧
    anzeigeWirksam ⟨.verfrachter, .ja, .ja⟩ .offen ⟨2026, 11, 2⟩ ⟨2026, 11, 4⟩ ⟨2026, 11, 2⟩ = .offen ∧
    anzeigeEntbehrlich .ja .ja .ja = .ja ∧ anzeigeEntbehrlich .ja .nein .ja = .nein ∧ anzeigeEntbehrlich .ja .ja .offen = .offen ∧
    vermutetOrdnungsgemaessAbgeliefert .nein .nein = .ja ∧ vermutetOrdnungsgemaessAbgeliefert .ja .nein = .nein ∧
    vermutetOrdnungsgemaessAbgeliefert .nein .ja = .nein ∧ vermutetOrdnungsgemaessAbgeliefert .offen .nein = .offen ∧
    vermutetNichtZuVertreten .nein .nein .ja = .ja ∧ vermutetNichtZuVertreten .nein .nein .nein = .nein ∧
    vermutetNichtZuVertreten .ja .nein .ja = .nein ∧ vermutetNichtZuVertreten .nein .nein .offen = .offen := by
  decide +kernel

/-- **Beispiele (§ 611 Abs 1 Satz 1 und 2: Zugang und Absendung sind verschiedene Tage):** Auslieferung Montag, 2. 11. 2026; die Anzeige wird am 2. 11. abgesandt und geht am 4. 11. zu. Ist der Verlust äußerlich erkennbar, gilt Satz 1 mit dem Zugang am 4. 11.: verspätet (`nein`). Ist er nicht erkennbar, gilt Satz 2 mit der Absendung am 2. 11.: rechtzeitig (`ja`). Ist die Erkennbarkeit offen, gehen die Lesarten auseinander: `offen`, nicht `ja`. Übergibt man als Zugang ebenfalls den Absendungstag (2. 11.), kommt bei offener Erkennbarkeit `ja` heraus, obwohl der Zugang nach Satz 1 verspätet ist; deshalb gibt es zwei getrennte Eingaben. Wird die Anzeige am 2. 11. abgesandt und geht noch am 2. 11. zu, ist sie nach beiden Lesarten rechtzeitig (`ja`); wird sie am 5. 11. abgesandt, ist sie nach beiden verspätet (`nein`). -/
theorem zugang_absendung_611_beispiele :
    anzeigeRechtzeitig611 .ja ⟨2026, 11, 2⟩ ⟨2026, 11, 4⟩ ⟨2026, 11, 2⟩ = .nein ∧
    anzeigeRechtzeitig611 .nein ⟨2026, 11, 2⟩ ⟨2026, 11, 4⟩ ⟨2026, 11, 2⟩ = .ja ∧
    anzeigeRechtzeitig611 .offen ⟨2026, 11, 2⟩ ⟨2026, 11, 4⟩ ⟨2026, 11, 2⟩ = .offen ∧
    anzeigeRechtzeitig611 .offen ⟨2026, 11, 2⟩ ⟨2026, 11, 4⟩ ⟨2026, 11, 4⟩ = .offen ∧
    anzeigeRechtzeitig611 .offen ⟨2026, 11, 2⟩ ⟨2026, 11, 2⟩ ⟨2026, 11, 2⟩ = .ja ∧
    anzeigeRechtzeitig611 .offen ⟨2026, 11, 2⟩ ⟨2026, 11, 6⟩ ⟨2026, 11, 5⟩ = .offen ∧
    anzeigeRechtzeitig611 .offen ⟨2026, 11, 2⟩ ⟨2026, 11, 6⟩ ⟨2026, 11, 6⟩ = .nein ∧
    anzeigeRechtzeitig611 .offen ⟨2026, 11, 2⟩ ⟨2026, 11, 3⟩ ⟨2026, 11, 3⟩ = .offen := by
  decide +kernel

/-- **Beispiele (§§ 612 bis 615):** Jahresfrist (Auslieferung Dienstag, 3. 3. 2026: Ende Mittwoch, 3. 3. 2027, am 3. 3. rechtzeitig, am 4. 3. nicht; ausgeliefert Freitag, 5. 12. 2025: das Jahr endet am Samstag, 5. 12. 2026, und rückt auf Montag, 7. 12.: am 7. 12. rechtzeitig, am 8. 12. nicht; nichts geltend gemacht: am 3. 3. 2027 `offen`, am 4. 3. 2027 frei), Kosten, Zahlung, Zurückbehaltung. -/
theorem jahresfrist_beispiele :
    jahresfristBeginn true ⟨2026, 3, 3⟩ ⟨2026, 4, 1⟩ = ⟨2026, 3, 3⟩ ∧ jahresfristBeginn false ⟨2026, 3, 3⟩ ⟨2026, 4, 1⟩ = ⟨2026, 4, 1⟩ ∧
    haftungsfrei612 .verlustOderBeschaedigung ⟨2026, 3, 3⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 3, 3⟩) = .nein ∧
    haftungsfrei612 .verlustOderBeschaedigung ⟨2026, 3, 3⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 3, 4⟩) = .ja ∧
    haftungsfrei612 .verlustOderBeschaedigung ⟨2025, 12, 5⟩ ⟨2026, 12, 1⟩ (some ⟨2026, 12, 7⟩) = .nein ∧
    haftungsfrei612 .verlustOderBeschaedigung ⟨2025, 12, 5⟩ ⟨2026, 12, 1⟩ (some ⟨2026, 12, 8⟩) = .ja ∧
    haftungsfrei612 .verlustOderBeschaedigung ⟨2026, 3, 3⟩ ⟨2027, 3, 3⟩ none = .offen ∧
    haftungsfrei612 .verlustOderBeschaedigung ⟨2026, 3, 3⟩ ⟨2027, 3, 4⟩ none = .ja ∧
    haftungsfrei612 .verlustOderBeschaedigung ⟨2026, 3, 3⟩ ⟨2026, 9, 1⟩ none = .offen ∧
    haftungsfrei612 .andere ⟨2026, 3, 3⟩ ⟨2027, 3, 4⟩ none = .offen ∧
    antragstellerTraegtKosten .schiffer .ja = .ja ∧ antragstellerTraegtKosten .empfaenger .ja = .nein ∧
    antragstellerTraegtKosten .empfaenger .nein = .ja ∧ antragstellerTraegtKosten .empfaenger .offen = .offen ∧
    antragstellerTraegtKosten .andere .ja = .offen ∧
    verfrachterTraegtKosten .empfaenger .ja = .ja ∧ verfrachterTraegtKosten .empfaenger .nein = .offen ∧
    verfrachterTraegtKosten .schiffer .ja = .offen ∧
    empfaengerVerpflichtetDurchAnnahme .ja = .ja ∧ empfaengerVerpflichtetDurchAnnahme .nein = .offen ∧
    empfaengerSchuldCent 10000 500 2000 300 = 12800 ∧
    auslieferungGegenZahlung .ja .ja = .ja ∧ auslieferungGegenZahlung .ja .nein = .offen ∧ auslieferungGegenZahlung .nein .ja = .offen ∧
    auslieferungNichtGeschuldetVorSicherung .nein .ja .ja = .ja ∧ auslieferungNichtGeschuldetVorSicherung .ja .nein .ja = .ja ∧
    auslieferungNichtGeschuldetVorSicherung .ja .ja .nein = .ja ∧ auslieferungNichtGeschuldetVorSicherung .ja .ja .ja = .offen ∧
    auslieferungNichtGeschuldetVorSicherung .ja .offen .ja = .offen ∧
    befreiungVonBodmereischuldGeboten .ja = .ja ∧ befreiungVonBodmereischuldGeboten .nein = .offen := by
  decide +kernel

/-- **Beispiele (Karfreitag, § 611 Abs 1 Satz 2 und § 612):** Fällt das Ende einer Frist auf den Karfreitag (26. 3. 2027), hängt es davon ab, ob der Karfreitag als freier Tag gilt (Notifikation offen): Das Ende ist dann der 26. 3. 2027 oder, bei Verschiebung über Samstag, Sonntag und Ostermontag (29. 3.), Dienstag, 30. 3. 2027; dazwischen `offen`. Drei Tage nach Auslieferung am 23. 3. 2027: am 26. 3. `ja`, am 27. und 30. 3. `offen`, am 31. 3. `nein`. Jahresfrist ab 26. 3. 2026: am 26. 3. 2027 rechtzeitig, am 27. und 30. 3. `offen`, am 31. 3. nicht rechtzeitig. -/
theorem karfreitag_beispiele :
    anzeigeRechtzeitig611 .nein ⟨2027, 3, 23⟩ ⟨2027, 3, 26⟩ ⟨2027, 3, 26⟩ = .ja ∧ anzeigeRechtzeitig611 .nein ⟨2027, 3, 23⟩ ⟨2027, 3, 27⟩ ⟨2027, 3, 27⟩ = .offen ∧
    anzeigeRechtzeitig611 .nein ⟨2027, 3, 23⟩ ⟨2027, 3, 30⟩ ⟨2027, 3, 30⟩ = .offen ∧ anzeigeRechtzeitig611 .nein ⟨2027, 3, 23⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ = .nein ∧
    haftungsfrei612 .verlustOderBeschaedigung ⟨2026, 3, 26⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 3, 26⟩) = .nein ∧
    haftungsfrei612 .verlustOderBeschaedigung ⟨2026, 3, 26⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 3, 27⟩) = .offen ∧
    haftungsfrei612 .verlustOderBeschaedigung ⟨2026, 3, 26⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 3, 30⟩) = .offen ∧
    haftungsfrei612 .verlustOderBeschaedigung ⟨2026, 3, 26⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 3, 31⟩) = .ja ∧
    haftungsfrei612 .verlustOderBeschaedigung ⟨2026, 3, 26⟩ ⟨2027, 3, 30⟩ none = .offen ∧
    haftungsfrei612 .verlustOderBeschaedigung ⟨2026, 3, 26⟩ ⟨2027, 3, 31⟩ none = .ja := by
  decide +kernel

end AustrianLawLean.UGB.BesichtigungAnzeigeFrachtzahlung

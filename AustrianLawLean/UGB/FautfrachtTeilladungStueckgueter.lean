import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.SchifferEntlassungHeuer
import AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz
import AustrianLawLean.UGB.WartezeitRuecktrittFautfracht
import AustrianLawLean.UGB.FautfrachtZusammengesetzteReisen
import AustrianLawLean.UGB.LiegegeldLadezeitBerechnung

/-!
# Seehandel: Fautfracht, Teilladung und Stückgüter, Papiere (§§ 586 bis 591 UGB)

Fassung: RIS, geltende Fassung vom 18. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 586 (`NOR12022120`), § 587 (`NOR12022121`), § 588 (`NOR12022122`), § 589 (`NOR12022123`), § 590 (`NOR12022124`), § 591 (`NOR12022125`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘, im Anschluss an die Fautfracht bei zusammengesetzten Reisen (§§ 583 bis 585, Modul zur Fautfracht bei zusammengesetzten Reisen); Inkrafttreten laut RIS: 1. 3. 1939. **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung (RIS, 18. 12. 2026):** Der RIS-Text der §§ 586 bis 591 trägt keinen Aufhebungs- und keinen Derogationsvermerk; die Konsolidierung nennt keine spätere Änderung. Zur Geltung des Fünften Buches insgesamt gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10, §§ 474 bis 480) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen), kein authentischer Text, Vermerke ‚aufgehoben‘ nur bei § 474 und ‚derogiert‘ bei § 521 und § 566 Abs 2. Das Modell rechnet nach dem RIS-Text. Modelliert ist: keine Anrechnung der Fracht für andere Ladungsgüter auf die Fautfracht bei unberührtem Abzug nach § 584 Abs 1, Fautfracht ohne Ausführung der Reise und daneben bestehende Forderungen (§ 586); die Abweichungen bei Verfrachtung eines Teils oder Raumes (§ 587: volle Fracht als Fautfracht, Sperre der Wiederausladung, Ersatz von Kosten und Schaden, Rückfall auf die §§ 581, 582); die Abladung von Stückgütern, die Folgen der Säumnis und die Kundgabe vor der Abreise (§ 588); der Rücktritt nach der Abladung (§ 589); der gerichtlich bestimmte Zeitpunkt der Abreise (§ 590) und die Zustellung der Papiere (§ 591). Wo der Text schweigt, ist das Ergebnis `offen` oder `none`, nie ‚nein‘; ‚nein‘ steht nur, wo der Text es bestimmt oder eine notwendige Bedingung feststehend fehlt.

Zitate:
* **§ 586 UGB:**
  * § 586 Abs 1 Satz 1: „Auf die Fautfracht wird die Fracht, welche der Verfrachter für andere Ladungsgüter erhält, nicht angerechnet.“
  * § 586 Abs 1 Satz 2: „Die Vorschrift des § 584, Abs. 1, bleibt unberührt.“
  * § 586 Abs 2: „Der Anspruch des Verfrachters auf Fautfracht ist nicht davon abhängig, daß er die im Vertrage bezeichnete Reise ausführt.“
  * § 586 Abs 3: „Durch die Fautfracht werden die Ansprüche des Verfrachters auf Liegegeld und die übrigen ihm etwa zustehenden Forderungen (§ 614) nicht ausgeschlossen.“
* **§ 587 UGB:**
  * § 587 Satz 1: „Ist ein verhältnismäßiger Teil oder ein bestimmt bezeichneter Raum des Schiffes verfrachtet, so gelten die Vorschriften der §§ 567 bis 586 mit folgenden Abweichungen:“
  * § 587 Z 1 Satz 1: „Der Verfrachter erhält in den Fällen, in denen er sich nach diesen Vorschriften mit einem Teile der Fracht begnügen müßte, als Fautfracht die volle Fracht, es sei denn, daß sämtliche Befrachter zurücktreten oder keine Ladung liefern.“
  * § 587 Z 1 Satz 2: „Von der vollen Fracht kommt jedoch die Fracht für diejenigen Güter in Abzug, welche der Verfrachter an Stelle der nicht gelieferten annimmt.“
  * § 587 Z 2 Satz 1: „In den Fällen der §§ 581, 582 kann der Befrachter die Wiederausladung nicht verlangen, wenn sie eine Verzögerung der Reise zur Folge haben oder eine Umladung nötig machen würde, es sei denn, daß alle übrigen Befrachter zustimmen.“
  * § 587 Z 2 Satz 2: „Außerdem ist der Befrachter verpflichtet, sowohl die Kosten als auch den Schaden zu ersetzen, welche durch die Wiederausladung entstehen.“
  * § 587 Z 2 Satz 3: „Machen sämtliche Befrachter von dem Rechte des Rücktritts Gebrauch, so hat es bei den Vorschriften der §§ 581, 582 sein Bewenden.“
* **§ 588 UGB:**
  * § 588 Abs 1: „Hat der Frachtvertrag Stückgüter zum Gegenstande, so muß der Befrachter auf die Aufforderung des Schiffers ohne Verzug die Abladung bewirken.“
  * § 588 Abs 2 Satz 1: „Ist der Befrachter säumig, so ist der Verfrachter nicht verpflichtet, auf die Lieferung der Güter zu warten; der Befrachter muß, wenn die Reise ohne die Güter angetreten wird, gleichwohl die volle Fracht entrichten.“
  * § 588 Abs 2 Satz 2: „Es kommt von der letzteren jedoch die Fracht für diejenigen Güter in Abzug, welche der Verfrachter an Stelle der nichtgelieferten annimmt.“
  * § 588 Abs 3 Satz 1: „Der Verfrachter, der den Anspruch auf die Fracht gegen den säumigen Befrachter geltend machen will, ist bei Verlust des Anspruchs verpflichtet, dies dem Befrachter vor der Abreise kundzugeben.“
  * § 588 Abs 3 Satz 2: „Auf diese Erklärung finden die Vorschriften des § 571 Anwendung.“
* **§ 589 UGB:**
  * § 589 Abs 1: „Nach der Abladung kann der Befrachter auch gegen Berichtigung der vollen Fracht sowie aller sonstigen Forderungen des Verfrachters (§ 614) und gegen Berichtigung oder Sicherstellung der im § 615 bezeichneten Forderungen nur nach Maßgabe des § 587 Nr. 2 Abs. 1, von dem Vertrage zurücktreten und die Wiederausladung der Güter fordern.“
  * § 589 Abs 2: „Die Vorschrift des § 582, Abs. 3, findet Anwendung.“
* **§ 590 UGB:**
  * § 590: „Ist ein Schiff auf Stückgüter angelegt und die Zeit der Abreise nicht festgesetzt, so hat auf Antrag des Befrachters der Richter nach den Umständen des Falles den Zeitpunkt zu bestimmen, über welchen hinaus der Antritt der Reise nicht verschoben werden darf.“
* **§ 591 UGB:**
  * § 591: „Bei jeder Art von Frachtvertrag hat der Befrachter innerhalb der Zeit, binnen welcher die Güter zu liefern sind, dem Schiffer zugleich alle zur Verschiffung der Güter erforderlichen Papiere zuzustellen.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 586, § 587, § 588, § 589, § 590 und § 591 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §586“ bis „UGB §591“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 586 Abs 1 Satz 2 sagt, § 584 Abs 1 ‚bleibe unberührt‘. § 584 Abs 1 gilt für ‚andere zusammengesetzte Reisen‘ und lässt einen angemessenen Bruchteil abziehen, wenn der Verfrachter Kosten erspart und Gelegenheit zu anderweitigem Frachtverdienst hatte. Ob die Fracht, die der Verfrachter ‚für andere Ladungsgüter erhält‘ (Satz 1), selbst ein solcher anderweitiger Frachtverdienst ist, der den Abzug begründet, oder ob Satz 1 und der Abzug nebeneinander stehen, sagt der Text nicht. **Lesart des Modells:** Der Abzug nach § 584 Abs 1 bleibt wie dort bestimmt (auch mit Höchstgrenze nach Abs 2); die Höhe der Fracht für andere Güter geht in die Rechnung nicht ein (Satz `fautfracht_586_satz2`). Für Fautfracht nach den §§ 580 und 583 sagt Satz 2 nichts, das Modell gibt dort `none`.
* § 586 Abs 3 sagt, die Fautfracht schließe Ansprüche auf Liegegeld und ‚die übrigen ihm etwa zustehenden Forderungen‘ nicht aus. Ob solche Ansprüche bestehen, regeln andere Vorschriften (§§ 572, 594, 614); das Modell gibt nur, dass die Fautfracht an dieser Frage nichts ändert (Satz `weitere_ansprueche_586`), und rechnet keine Summe.
* § 587 Satz 1 nennt ‚einen verhältnismäßigen Teil oder einen bestimmt bezeichneten Raum des Schiffes‘. Für die Verfrachtung des Schiffes im ganzen und für Stückgüter sagt § 587 nichts (`offen`). § 587 Z 1 Satz 1 nennt die ‚Fälle, in denen er sich nach diesen Vorschriften mit einem Teile der Fracht begnügen müßte‘ (Hälfte nach § 580 Abs 1, zwei Dritteile nach § 583, Abzug nach § 584): Welche Vorschrift im Einzelfall vorgeht, sagt der Text nicht (siehe Modul zur Fautfracht bei zusammengesetzten Reisen); das Modell nimmt den Betrag ‚nach den Vorschriften‘ als Spanne und die Frage, ob der Verfrachter sich mit einem Teil begnügen müsste, als Wertung der Eingabe.
* § 587 Z 1 Satz 1 nennt zwei Ausnahmen: ‚sämtliche Befrachter zurücktreten oder keine Ladung liefern‘. Das Modell führt je Ausnahme eine Wertung (nicht eine Sammelwertung). Z 1 Satz 2 sagt nicht, ob der Abzug auch gilt, wenn die Ausnahme eingreift; das Modell rechnet den Abzug nur auf die volle Fracht.
* § 587 Z 2 Satz 1 verweist auf ‚die Fälle der §§ 581, 582‘; § 589 Abs 1 verweist auf ‚§ 587 Nr. 2 Abs. 1‘ ohne den Zusatz, dass ein verhältnismäßiger Teil oder ein Raum verfrachtet sein müsse. **Lesart des Modells:** Die Sperre der Wiederausladung (Verzögerung der Reise oder Umladung, ohne Zustimmung der übrigen Befrachter) gilt in § 589 Abs 1 für den Rücktritt nach der Abladung ohne die Beschränkung auf Teil und Raum; in § 587 gilt sie nur dort (Sätze `sperre_587_gdw` und `ruecktritt_589_gdw`).
* § 587 Z 2 Satz 3 sagt, es habe bei den §§ 581, 582 ‚sein Bewenden‘, wenn sämtliche Befrachter zurücktreten. Der Text nennt nicht ausdrücklich, dass dann auch der Ersatz nach Z 2 Satz 2 entfällt; **Lesart des Modells:** ‚bei den Vorschriften der §§ 581, 582 sein Bewenden‘ heißt Rückfall auf diese Vorschriften insgesamt: Die Sperre der Wiederausladung greift dann nicht, und die Ersatzpflicht steht nicht fest (`offen`, Sätze `ersatz_587_gdw` und `bewenden_587_gdw`); die engere Lesart (nur Satz 1 entfällt, Satz 2 gilt weiter) würde bei feststehender Wiederausladung zum Ersatz führen, `bewenden_587_lesart_beispiele` zeigt den Unterschied. Satz 2 knüpft mit der Wiederausladung an die Fälle der §§ 581, 582 an (Satz 1 steht davor); das Modell führt diese Voraussetzung als Eingabe (`ersatzpflicht587`).
* § 588 Abs 1 verlangt die Abladung ‚ohne Verzug‘ ‚auf die Aufforderung des Schiffers‘; eine Frist nennt der Text nicht. Das Modell führt die Aufforderung als Tatsache und rechnet keine Frist. Wann der Befrachter ‚säumig‘ ist (Abs 2), ist eine Wertung der Eingabe.
* § 588 Abs 3 Satz 1: ‚bei Verlust des Anspruchs‘ ist die Kundgabe ‚vor der Abreise‘ Voraussetzung des Anspruchs auf die volle Fracht; das Modell gibt ohne Kundgabe `nein` (der Anspruch ist verloren), mit Kundgabe `ja` (nur wenn Säumnis und Reiseantritt ohne die Güter feststehen). Ob der Anspruch aus anderen Gründen besteht, sagt § 588 nicht.
* § 589 Abs 1 verlangt die Berichtigung ‚der vollen Fracht sowie aller sonstigen Forderungen des Verfrachters (§ 614) und … Berichtigung oder Sicherstellung der im § 615 bezeichneten Forderungen‘. Welche Forderungen das im Einzelnen sind, regeln die §§ 614 und 615 (Modul zur Frachtzahlung); das Modell nimmt die Erfüllung als Wertungen der Eingabe.
* § 590 sagt, der Richter habe ‚den Zeitpunkt zu bestimmen, über welchen hinaus der Antritt der Reise nicht verschoben werden darf‘. Ob der Antritt vor dem Zeitpunkt zulässig ist, regelt der Text nicht; das Modell sagt nur, dass ein Antritt nach diesem Zeitpunkt verboten ist (`ja` für ‚verboten‘), sonst `offen`. Der Zeitpunkt wird als Tag gerechnet (Annahme: Tagesgenauigkeit); eine Uhrzeit kennt das Modell nicht.
* § 591 verlangt die Zustellung der Papiere ‚innerhalb der Zeit, binnen welcher die Güter zu liefern sind‘ ‚zugleich‘ mit den Gütern. Das Ende dieser Zeit berechnen die Vorschriften über die Ladezeit (Modul zu Umladung, Verdeck und Ladezeit); ob ein Ende auf einem freien Tag auf den nächsten Werktag rückt, sagt der Text nicht: Das Modell rechnet beide Lesarten, dazwischen `offen` (`anspruchBisAblauf` aus dem Modul zur Entlassung des Schiffers).

## Befunde

* **Fautfracht (`anrechnung_586`, `fautfracht_586_satz2`, `anspruch_586_abs2`, `weitere_ansprueche_586`):** Die Fracht für andere Ladungsgüter wird auf die Fautfracht nicht angerechnet; der Abzug nach § 584 Abs 1 bleibt unberührt; der Anspruch auf Fautfracht hängt nicht davon ab, ob die Reise ausgeführt wird; Liegegeld und übrige Forderungen bleiben von der Fautfracht unberührt.
* **Teilladung und Raum (`anwendbar_587_gdw`, `fautfracht_teilraum_gdw`, `abzug_587`, `sperre_587_gdw`, `ersatz_587_gdw`, `bewenden_587_gdw`):** Bei Verfrachtung eines Teils oder Raumes erhält der Verfrachter als Fautfracht die volle Fracht (abzüglich der Fracht der an Stelle der nicht gelieferten angenommenen Güter), wenn er sich sonst mit einem Teil begnügen müsste und nicht sämtliche Befrachter zurücktreten oder keine Ladung liefern; die Wiederausladung kann bei Verzögerung oder Umladung nicht verlangt werden, wenn die übrigen Befrachter nicht zustimmen; Kosten und Schaden sind zu ersetzen; treten sämtliche Befrachter zurück, bleibt es bei den §§ 581, 582.
* **Stückgüter (`abladung_588_gdw`, `saeumnis_588_gdw`, `fracht_588_gdw`, `kundgabe_588_gdw`):** Bei Stückgütern ist auf die Aufforderung ohne Verzug abzuladen; der säumige Befrachter schuldet bei Reiseantritt ohne die Güter die volle Fracht, abzüglich der Fracht der angenommenen Ersatzgüter, aber nur, wenn der Verfrachter dies vor der Abreise kundgegeben hat; die Kundgabe ist formfrei.
* **Rücktritt, Abreise und Papiere (`ruecktritt_589_gdw`, `reiseaenderung_589_gdw`, `richterzeit_590_gdw`, `papiere_591_gdw`):** Der Rücktritt nach der Abladung ist nur gegen Berichtigung der Forderungen und nach Maßgabe der Sperre der Wiederausladung möglich; zum Zweck der Wiederausladung muss der Verfrachter die Reise nicht ändern; ein Antritt nach dem vom Richter bestimmten Zeitpunkt ist verboten; die Papiere sind mit den Gütern innerhalb der Lieferzeit zuzustellen.

**Annahmen:**
* Beträge in ganzen Cent. Die Fracht ist eine Eingabe; das Modell rechnet nur, was der Text anordnet (volle Fracht, Abzug der Fracht für Ersatzgüter, Summe von Kosten und Schaden). Tatsachen (Vertragsgegenstand, Aufforderung des Schiffers, Reiseantritt ohne die Güter, Kundgabe, Festsetzung der Abreisezeit, Antrag des Befrachters) sind Pflichteingaben ohne Voreinstellung; ungewisse Tatsachen und unbestimmte Rechtsbegriffe (Säumnis, Verzögerung, Umladung, Zustimmung, Zahlung und Sicherstellung der Forderungen, Vollständigkeit der Papiere) sind Wertungen, ebenfalls Pflichteingaben ohne Vorgabewert (der Aufrufer übergibt `.offen`, wo nichts feststeht).
* Der Rücktritt vom Vertrag selbst ist hier nicht geprüft, sondern in den Modulen zu Wartezeit und Rücktritt (§§ 577 bis 582) geregelt; dieses Modul rechnet nur die Abweichungen und Ergänzungen der §§ 586 bis 591.
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; zur Geltung des Fünften Buches siehe den Absatz ‚Geltung‘ im Kopf.

## Nicht modelliert

* Die Höhe eines ‚angemessenen‘ Bruchteils des Abzugs nach § 584 Abs 1 (Eingabe, Modul zur Fautfracht bei zusammengesetzten Reisen), die Inhalte der §§ 614 und 615 (Forderungen des Verfrachters und Haftung der Güter, später im Seehandel), die Bestimmung des Zeitpunkts durch den Richter ‚nach den Umständen des Falles‘ (der Text nennt keine Formel), das Verfahren vor Gericht, der Begriff der ‚erforderlichen Papiere‘ über die eine Wertung hinaus und die Berechnung des Endes der Lieferzeit (Modul zu Umladung, Verdeck und Ladezeit).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 586 bis 591 UGB (Seehandel, Frachtgeschäft: Fautfracht ohne Anrechnung, Teilladung und Raum, Abladung von Stückgütern, Rücktritt nach der Abladung, Zeitpunkt der Abreise, Papiere) | `fautfracht_586_satz2`, `fautfracht_teilraum_gdw`, `sperre_587_gdw`, `fracht_588_gdw`, `ruecktritt_589_gdw`, `richterzeit_590_gdw`, `papiere_591_gdw`

namespace AustrianLawLean.UGB.FautfrachtTeilladungStueckgueter

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Schiffer (nurJa)
open AustrianLawLean.UGB.SchifferEntlassungHeuer (anspruchBisAblauf)
open AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz (Vertragsgegenstand)
open AustrianLawLean.UGB.FautfrachtZusammengesetzteReisen (Zusammensetzung fautfracht584)
open AustrianLawLean.UGB.WartezeitRuecktrittFautfracht (pflichtReiseaenderung)
open AustrianLawLean.UGB.LiegegeldLadezeitBerechnung (Erklaerung besondereFormErforderlich befugnisOeffentlicheUrkunde)

/-! ## § 586: Fautfracht -/

/-- § 586 Abs 1 Satz 1: Auf die Fautfracht wird die Fracht, welche der Verfrachter für andere Ladungsgüter erhält, nicht angerechnet: Die Fautfracht in Cent bleibt, was sie nach den übrigen Vorschriften ist; die Fracht für andere Ladungsgüter geht nicht in die Rechnung ein (vom Text verlangte Unerheblichkeit, `anrechnung_586`).
    @key p586/abs1/satz1 -/
def fautfrachtOhneAnrechnung (fautfrachtCent _frachtAndereGueterCent : Nat) : Nat := fautfrachtCent

/-- **Befund (§ 586 Abs 1 Satz 1):** Die Fautfracht ist unabhängig davon, wie hoch die Fracht für andere Ladungsgüter ist. -/
theorem anrechnung_586 (f a b : Nat) :
    fautfrachtOhneAnrechnung f a = f ∧ fautfrachtOhneAnrechnung f a = fautfrachtOhneAnrechnung f b := ⟨rfl, rfl⟩

/-- § 586 Abs 1 Satz 2: Die Vorschrift des § 584 Abs 1 bleibt unberührt: Bei anderen zusammengesetzten Reisen gilt die Fautfracht nach § 584 Abs 1 und 2 als Spanne (kleinster, größter Betrag) in Cent, unabhängig von der Fracht für andere Ladungsgüter (siehe Wortlautfragen); bei Rückladung und Anfahrt aus einem anderen Hafen (§ 583) sagt Satz 2 nichts (`none`).
    @key p586/abs1/satz2 -/
def fautfrachtNach586 (z : Zusammensetzung) (bedungeneFrachtCent : Nat) (annahme : Wertung) (abzugCent : Option Nat)
    (_frachtAndereGueterCent : Nat) : Option (Nat × Nat) :=
  match z with
  | .andere => some (fautfracht584 bedungeneFrachtCent annahme abzugCent)
  | _ => none

/-- **Befund (§ 586 Abs 1 Satz 2):** Bei anderen zusammengesetzten Reisen bleibt der Abzug nach § 584 Abs 1 unverändert, auch wenn der Verfrachter Fracht für andere Güter erhält; bei Rückladung und Anfahrt gibt Satz 2 keinen Betrag. -/
theorem fautfracht_586_satz2 (z : Zusammensetzung) (f : Nat) (w : Wertung) (a : Option Nat) (r r' : Nat) :
    (z = .andere → fautfrachtNach586 z f w a r = some (fautfracht584 f w a)) ∧
    (z ≠ .andere → fautfrachtNach586 z f w a r = none) ∧
    fautfrachtNach586 z f w a r = fautfrachtNach586 z f w a r' := by
  cases z <;> simp [fautfrachtNach586]

/-- § 586 Abs 2: Der Anspruch des Verfrachters auf Fautfracht ist nicht davon abhängig, dass er die im Vertrag bezeichnete Reise ausführt: Der Anspruch besteht, wenn seine Voraussetzungen nach den §§ 577 bis 585 vorliegen (anspruchDemGrunde), gleichgültig, ob die Reise ausgeführt wird.
    @key p586/abs2 -/
def fautfrachtAnspruch (anspruchDemGrunde : Wertung) (_reiseAusgefuehrt : Bool) : Wertung := anspruchDemGrunde

/-- **Befund (§ 586 Abs 2):** Ob die Reise ausgeführt wird, ändert am Anspruch auf Fautfracht nichts. -/
theorem anspruch_586_abs2 (w : Wertung) :
    fautfrachtAnspruch w true = fautfrachtAnspruch w false ∧ fautfrachtAnspruch w true = w := ⟨rfl, rfl⟩

/-- § 586 Abs 3: Durch die Fautfracht werden die Ansprüche des Verfrachters auf Liegegeld und die übrigen ihm etwa zustehenden Forderungen (§ 614) nicht ausgeschlossen: Ob ein solcher Anspruch besteht (`anspruchOhneFautfracht`), hängt davon ab, nicht aber davon, ob Fautfracht geschuldet wird.
    @key p586/abs3 -/
def weitereAnsprueche (anspruchOhneFautfracht : Wertung) (_fautfrachtGeschuldet : Wertung) : Wertung := anspruchOhneFautfracht

/-- **Befund (§ 586 Abs 3):** Die Fautfracht schließt Liegegeld und übrige Forderungen nicht aus: Das Ergebnis ist für jede Lage der Fautfracht gleich. -/
theorem weitere_ansprueche_586 (a f f' : Wertung) :
    weitereAnsprueche a f = weitereAnsprueche a f' ∧ weitereAnsprueche a f = a := ⟨rfl, rfl⟩

/-! ## § 587: Teilladung und Raum -/

/-- § 587 Satz 1: Ist ein verhältnismäßiger Teil oder ein bestimmt bezeichneter Raum des Schiffes verfrachtet, so gelten die §§ 567 bis 586 mit den Abweichungen der Ziffern 1 und 2: Die Abweichungen gelten bei Teil oder Raum (`ja`); für das Schiff im ganzen und für Stückgüter sagt § 587 nichts (`offen`).
    @key p587/t1/satz1 -/
def anwendbar587 (g : Vertragsgegenstand) : Wertung :=
  match g with
  | .verhaeltnismaessigerTeil => .ja
  | .bestimmtBezeichneterRaum => .ja
  | _ => .offen

/-- **Befund (§ 587 Satz 1):** Die Abweichungen gelten genau bei Teil oder Raum; sonst `offen`, nie `nein`. -/
theorem anwendbar_587_gdw (g : Vertragsgegenstand) :
    (anwendbar587 g = .ja ↔ g = .verhaeltnismaessigerTeil ∨ g = .bestimmtBezeichneterRaum) ∧ anwendbar587 g ≠ .nein := by
  cases g <;> simp [anwendbar587]

/-- § 587 Z 1 Satz 2 und § 588 Abs 2 Satz 2: Von der vollen Fracht kommt die Fracht für diejenigen Güter in Abzug, welche der Verfrachter an Stelle der nicht gelieferten annimmt: die volle Fracht abzüglich der Fracht der Ersatzgüter in Cent (nicht unter null).
    @key p587/z1/satz2, p588/abs2/satz2 -/
def frachtAbzugErsatzgueter (volleFrachtCent ersatzFrachtCent : Nat) : Nat := volleFrachtCent - ersatzFrachtCent

/-- **Befund (§ 587 Z 1 Satz 2, § 588 Abs 2 Satz 2):** Der Abzug mindert die Fracht höchstens auf null und nie über die volle Fracht hinaus; ohne Ersatzgüter bleibt die volle Fracht; ein Abzug von mehr als der vollen Fracht ergibt null. -/
theorem abzug_587 (v e : Nat) :
    frachtAbzugErsatzgueter v e ≤ v ∧ frachtAbzugErsatzgueter v 0 = v ∧ (v ≤ e → frachtAbzugErsatzgueter v e = 0) ∧
    frachtAbzugErsatzgueter v e + e ≥ v := by
  unfold frachtAbzugErsatzgueter
  omega

/-- § 587 Z 1 Satz 1: Der Verfrachter erhält in den Fällen, in denen er sich nach den Vorschriften mit einem Teil der Fracht begnügen müsste, als Fautfracht die volle Fracht, es sei denn, dass sämtliche Befrachter zurücktreten oder keine Ladung liefern; die Fautfracht in Cent als Spanne (kleinster, größter Betrag): Bei Teil oder Raum, einem Fall des Teilbetrags und keiner der beiden Ausnahmen (`ja`) ist es die volle Fracht (abzüglich der Fracht für Ersatzgüter, Satz 2); steht fest, dass die Voraussetzungen fehlen (`nein`), bleibt es bei dem Betrag nach den Vorschriften (`betragNachVorschriften`); sonst reicht die Spanne vom kleineren Betrag bis zum größeren.
    @key p587/z1/satz1 -/
def fautfrachtTeilraum (g : Vertragsgegenstand) (betragNachVorschriften : Nat × Nat) (volleFrachtCent ersatzFrachtCent : Nat)
    (begnuegtMitTeil alleBefrachterTretenZurueck alleBefrachterLiefernKeineLadung : Wertung) : Nat × Nat :=
  let voll := frachtAbzugErsatzgueter volleFrachtCent ersatzFrachtCent
  match Wertung.und (anwendbar587 g) (Wertung.und begnuegtMitTeil
      (Wertung.und (Wertung.nicht alleBefrachterTretenZurueck) (Wertung.nicht alleBefrachterLiefernKeineLadung))) with
  | .ja => (voll, voll)
  | .nein => betragNachVorschriften
  | .offen => (min betragNachVorschriften.1 voll, max betragNachVorschriften.2 voll)

/-- **Befund (§ 587 Z 1 Satz 1):** Die volle Fracht (abzüglich Ersatzgüter) steht genau fest, wenn Teil oder Raum verfrachtet ist, der Verfrachter sich sonst mit einem Teil begnügen müsste und sämtliche Befrachter weder zurücktreten noch ohne Ladung bleiben; scheitert eine dieser Voraussetzungen feststehend, bleibt es beim Betrag nach den Vorschriften. -/
theorem fautfracht_teilraum_gdw (g : Vertragsgegenstand) (b : Nat × Nat) (v e : Nat) (t z l : Wertung) :
    (g = .verhaeltnismaessigerTeil ∨ g = .bestimmtBezeichneterRaum → t = .ja → z = .nein → l = .nein →
      fautfrachtTeilraum g b v e t z l = (frachtAbzugErsatzgueter v e, frachtAbzugErsatzgueter v e)) ∧
    (z = .ja → fautfrachtTeilraum g b v e t z l = b) ∧ (l = .ja → fautfrachtTeilraum g b v e t z l = b) ∧
    (t = .nein → fautfrachtTeilraum g b v e t z l = b) := by
  refine ⟨fun hg ht hz hl => ?_, fun h => ?_, fun h => ?_, fun h => ?_⟩
  · rcases hg with rfl | rfl <;> simp [fautfrachtTeilraum, anwendbar587, ht, hz, hl, Wertung.und, Wertung.nicht]
  · cases g <;> cases t <;> cases l <;> simp [fautfrachtTeilraum, anwendbar587, h, Wertung.und, Wertung.nicht]
  · cases g <;> cases t <;> cases z <;> simp [fautfrachtTeilraum, anwendbar587, h, Wertung.und, Wertung.nicht]
  · cases g <;> cases z <;> cases l <;> simp [fautfrachtTeilraum, anwendbar587, h, Wertung.und, Wertung.nicht]

/-- Der Kern der Sperre in § 587 Z 2 Satz 1 und § 589 Abs 1: Die Wiederausladung hat eine Verzögerung der Reise zur Folge oder macht eine Umladung nötig, und nicht alle übrigen Befrachter stimmen zu (`ja`: die Sperre greift; `nein`: sie greift feststehend nicht; sonst `offen`). Treten sämtliche Befrachter zurück, greift sie nicht (Z 2 Satz 3; Lesart des Modells ‚sein Bewenden‘ als Rückfall auf die §§ 581, 582 insgesamt, siehe `bewendenBei581Und582`).
    @key p587/z2/satz1 -/
def sperreWiederausladung (verzoegerung umladung alleUebrigenStimmenZu alleBefrachterTretenZurueck : Wertung) : Wertung :=
  Wertung.und (Wertung.oder verzoegerung umladung)
    (Wertung.und (Wertung.nicht alleUebrigenStimmenZu) (Wertung.nicht alleBefrachterTretenZurueck))

/-- § 587 Z 2 Satz 1: In den Fällen der §§ 581, 582 kann der Befrachter die Wiederausladung nicht verlangen, wenn sie eine Verzögerung der Reise zur Folge haben oder eine Umladung nötig machen würde, es sei denn, dass alle übrigen Befrachter zustimmen: Bei Teil oder Raum, in einem Fall der §§ 581, 582 und greifender Sperre kann er sie nicht verlangen (`nein`); sonst sagt Satz 1 nichts (`offen`, nie `ja`).
    @key p587/z2/satz1 -/
def wiederausladungVerlangbar587 (g : Vertragsgegenstand) (fall581Oder582 verzoegerung umladung alleUebrigenStimmenZu alleBefrachterTretenZurueck : Wertung) : Wertung :=
  match Wertung.und (anwendbar587 g) (Wertung.und fall581Oder582
      (sperreWiederausladung verzoegerung umladung alleUebrigenStimmenZu alleBefrachterTretenZurueck)) with
  | .ja => .nein
  | _ => .offen

/-- **Befund (§ 587 Z 2 Satz 1):** Die Sperre greift genau, wenn mindestens eine der beiden Folgen feststeht und weder die übrigen Befrachter zustimmen noch sämtliche zurücktreten; sie greift nicht, wenn beide Folgen feststehend fehlen. Die Wiederausladung ist feststehend nicht verlangbar genau bei Teil oder Raum, einem Fall der §§ 581, 582 und greifender Sperre; sonst `offen`. -/
theorem sperre_587_gdw (g : Vertragsgegenstand) (f v u z a : Wertung) :
    (sperreWiederausladung v u z a = .ja ↔ (v = .ja ∨ u = .ja) ∧ z = .nein ∧ a = .nein) ∧
    (v = .nein → u = .nein → sperreWiederausladung v u z a = .nein) ∧
    (wiederausladungVerlangbar587 g f v u z a = .nein ↔
      (g = .verhaeltnismaessigerTeil ∨ g = .bestimmtBezeichneterRaum) ∧ f = .ja ∧ sperreWiederausladung v u z a = .ja) ∧
    wiederausladungVerlangbar587 g f v u z a ≠ .ja := by
  refine ⟨?_, fun hv hu => ?_, ?_, ?_⟩
  · cases v <;> cases u <;> cases z <;> cases a <;> simp [sperreWiederausladung, Wertung.und, Wertung.oder, Wertung.nicht]
  · simp [sperreWiederausladung, hv, hu, Wertung.und, Wertung.oder]
  · cases g <;> cases f <;> cases v <;> cases u <;> cases z <;> cases a <;>
      simp [wiederausladungVerlangbar587, sperreWiederausladung, anwendbar587, Wertung.und, Wertung.oder, Wertung.nicht]
  · cases h : Wertung.und (anwendbar587 g) (Wertung.und f (sperreWiederausladung v u z a)) <;> simp [wiederausladungVerlangbar587, h]

/-- § 587 Z 2 Satz 3: Machen sämtliche Befrachter von dem Recht des Rücktritts Gebrauch, so hat es bei den Vorschriften der §§ 581, 582 sein Bewenden: Bei Teil oder Raum und feststehendem Rücktritt sämtlicher Befrachter gelten allein die §§ 581, 582 (`ja`), die Abweichungen der Z 2 Satz 1 und 2 nicht; sonst `offen`. **Lesart des Modells:** ‚sein Bewenden‘ heißt Rückfall auf die §§ 581, 582 insgesamt: Die Sperre des Satzes 1 greift dann nicht (`sperreWiederausladung`), und die Ersatzpflicht des Satzes 2 steht nicht fest (`ersatzpflicht587` gibt `offen`, nicht `ja`). Die engere Lesart (nur Satz 1 entfällt, Satz 2 gilt weiter) würde bei feststehender Wiederausladung `ja` geben; `bewenden_587_lesart_beispiele` zeigt den Unterschied (Wortlautfragen).
    @key p587/z2/satz3 -/
def bewendenBei581Und582 (g : Vertragsgegenstand) (alleBefrachterTretenZurueck : Wertung) : Wertung :=
  nurJa (Wertung.und (anwendbar587 g) alleBefrachterTretenZurueck)

/-- § 587 Z 2 Satz 2: Der Befrachter ist verpflichtet, sowohl die Kosten als auch den Schaden zu ersetzen, welche durch die Wiederausladung entstehen: Die Pflicht besteht bei Teil oder Raum, in den Fällen der §§ 581, 582 (der Satz folgt der Sperre des Satzes 1 und knüpft an dieselben Fälle an) und feststehender Wiederausladung, es sei denn, sämtliche Befrachter treten zurück (dann bleibt es bei den §§ 581, 582, Satz 3); sonst `offen`.
    @key p587/z2/satz2 -/
def ersatzpflicht587 (g : Vertragsgegenstand) (fall581Oder582 wiederausladung alleBefrachterTretenZurueck : Wertung) : Wertung :=
  nurJa (Wertung.und (anwendbar587 g) (Wertung.und fall581Oder582 (Wertung.und wiederausladung (Wertung.nicht alleBefrachterTretenZurueck))))

/-- § 587 Z 2 Satz 2: Der Betrag, den der Befrachter zu ersetzen hat: Kosten und Schaden zusammen in Cent (keines ersetzt das andere).
    @key p587/z2/satz2 -/
def ersatzBetrag587 (kostenCent schadenCent : Nat) : Nat := kostenCent + schadenCent

/-- **Befund (§ 587 Z 2 Satz 2 und 3):** Der Ersatz besteht genau bei Teil oder Raum, feststehender Wiederausladung und keinem Rücktritt sämtlicher Befrachter, nie als `nein`; treten sämtliche Befrachter zurück, gelten allein die §§ 581, 582 (`bewendenBei581Und582`); der Betrag ist Kosten plus Schaden. -/
theorem ersatz_587_gdw (g : Vertragsgegenstand) (f w a : Wertung) (k s : Nat) :
    (ersatzpflicht587 g f w a = .ja ↔ (g = .verhaeltnismaessigerTeil ∨ g = .bestimmtBezeichneterRaum) ∧ f = .ja ∧ w = .ja ∧ a = .nein) ∧
    ersatzpflicht587 g f w a ≠ .nein ∧ (a = .ja → ersatzpflicht587 g f w a = .offen) ∧ (f ≠ .ja → ersatzpflicht587 g f w a = .offen) ∧
    ersatzBetrag587 k s = k + s ∧ k ≤ ersatzBetrag587 k s ∧ s ≤ ersatzBetrag587 k s := by
  refine ⟨?_, ?_, fun h => ?_, fun h => ?_, rfl, ?_, ?_⟩
  · cases g <;> cases f <;> cases w <;> cases a <;> simp [ersatzpflicht587, anwendbar587, nurJa, Wertung.und, Wertung.nicht]
  · cases g <;> cases f <;> cases w <;> cases a <;> simp [ersatzpflicht587, anwendbar587, nurJa, Wertung.und, Wertung.nicht]
  · cases g <;> cases f <;> cases w <;> simp [ersatzpflicht587, anwendbar587, nurJa, h, Wertung.und, Wertung.nicht]
  · cases g <;> cases f <;> cases w <;> cases a <;> simp_all [ersatzpflicht587, anwendbar587, nurJa, Wertung.und, Wertung.nicht]
  · unfold ersatzBetrag587; omega
  · unfold ersatzBetrag587; omega

/-- **Befund (§ 587 Z 2 Satz 3):** Bei Teil oder Raum und feststehendem Rücktritt sämtlicher Befrachter bleibt es bei den §§ 581, 582 (`ja`): Dann greift die Sperre der Wiederausladung nicht (die Wiederausladung ist nicht feststehend verwehrt), und die Ersatzpflicht nach Z 2 Satz 2 ist nicht feststehend; sonst `offen`, nie `nein`. -/
theorem bewenden_587_gdw (g : Vertragsgegenstand) (a f v u z : Wertung) :
    (bewendenBei581Und582 g a = .ja ↔ (g = .verhaeltnismaessigerTeil ∨ g = .bestimmtBezeichneterRaum) ∧ a = .ja) ∧
    bewendenBei581Und582 g a ≠ .nein ∧
    (a = .ja → wiederausladungVerlangbar587 g f v u z a = .offen) := by
  refine ⟨?_, ?_, fun h => ?_⟩
  · cases g <;> cases a <;> simp [bewendenBei581Und582, anwendbar587, nurJa, Wertung.und]
  · cases g <;> cases a <;> simp [bewendenBei581Und582, anwendbar587, nurJa, Wertung.und]
  · cases g <;> cases f <;> cases v <;> cases u <;> cases z <;>
      simp [wiederausladungVerlangbar587, sperreWiederausladung, anwendbar587, h, Wertung.und, Wertung.oder, Wertung.nicht]

/-! ## § 588: Stückgüter -/

/-- § 588 Abs 1: Hat der Frachtvertrag Stückgüter zum Gegenstand, so muss der Befrachter auf die Aufforderung des Schiffers ohne Verzug die Abladung bewirken: Die Pflicht besteht bei Stückgütern und ergangener Aufforderung (`ja`); sonst sagt Abs 1 nichts (`offen`).
    @key p588/abs1 -/
def abladungspflicht (g : Vertragsgegenstand) (aufforderungDesSchiffers : Bool) : Wertung :=
  if g = .stueckgueter && aufforderungDesSchiffers then .ja else .offen

/-- § 588 Abs 2 Satz 1 (erster Teil): Ist der Befrachter säumig, so ist der Verfrachter nicht verpflichtet, auf die Lieferung der Güter zu warten: Bei Stückgütern und feststehender Säumnis besteht keine Pflicht zu warten (`nein`); sonst `offen`.
    @key p588/abs2/satz1 -/
def wartepflichtVerfrachter588 (g : Vertragsgegenstand) (saeumig : Wertung) : Wertung :=
  if g = .stueckgueter && saeumig = .ja then .nein else .offen

/-- § 588 Abs 2 Satz 1 (zweiter Teil) und Abs 3 Satz 1: Der säumige Befrachter muss, wenn die Reise ohne die Güter angetreten wird, gleichwohl die volle Fracht entrichten; der Verfrachter, der den Anspruch geltend machen will, ist bei Verlust des Anspruchs verpflichtet, dies dem Befrachter vor der Abreise kundzugeben: Bei Stückgütern, feststehender Säumnis und Reiseantritt ohne die Güter besteht der Anspruch mit Kundgabe vor der Abreise (`ja`) und ist ohne sie verloren (`nein`); sonst sagt § 588 nichts (`offen`).
    @key p588/abs2/satz1, p588/abs3/satz1 -/
def volleFrachtGeschuldet588 (g : Vertragsgegenstand) (saeumig : Wertung) (reiseOhneGueterAngetreten kundgabeVorAbreise : Bool) : Wertung :=
  match g, Wertung.und saeumig (Wertung.ofBool reiseOhneGueterAngetreten) with
  | .stueckgueter, .ja => if kundgabeVorAbreise then .ja else .nein
  | _, _ => .offen

/-- **Befund (§ 588 Abs 1 und 2):** Die Abladungspflicht besteht genau bei Stückgütern und ergangener Aufforderung; bei Säumnis ist der Verfrachter nicht zum Warten verpflichtet; die volle Fracht ist bei Säumnis, Reiseantritt ohne die Güter und Kundgabe geschuldet, ohne Kundgabe nicht; bei fehlender Säumnis oder fehlendem Reiseantritt sagt § 588 nichts. -/
theorem abladung_588_gdw (g : Vertragsgegenstand) (b : Bool) (s : Wertung) (r k : Bool) :
    (abladungspflicht g b = .ja ↔ g = .stueckgueter ∧ b = true) ∧ abladungspflicht g b ≠ .nein ∧
    (wartepflichtVerfrachter588 g s = .nein ↔ g = .stueckgueter ∧ s = .ja) ∧ wartepflichtVerfrachter588 g s ≠ .ja ∧
    (volleFrachtGeschuldet588 g s r k = .ja ↔ g = .stueckgueter ∧ s = .ja ∧ r = true ∧ k = true) ∧
    (volleFrachtGeschuldet588 g s r k = .nein ↔ g = .stueckgueter ∧ s = .ja ∧ r = true ∧ k = false) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · cases g <;> cases b <;> simp [abladungspflicht]
  · cases g <;> cases b <;> simp [abladungspflicht]
  · cases g <;> cases s <;> simp [wartepflichtVerfrachter588]
  · cases g <;> cases s <;> simp [wartepflichtVerfrachter588]
  · cases g <;> cases s <;> cases r <;> cases k <;> simp [volleFrachtGeschuldet588, Wertung.und, Wertung.ofBool]
  · cases g <;> cases s <;> cases r <;> cases k <;> simp [volleFrachtGeschuldet588, Wertung.und, Wertung.ofBool]

/-- **Befund (§ 588 Abs 2):** Die Säumnis des Befrachters befreit den Verfrachter nur vom Warten (`nein` bei Stückgütern), sie begründet aus sich allein keine Fracht: ohne Kundgabe ist der Anspruch auf die volle Fracht verloren, mit ihr besteht er genau bei Säumnis und Reiseantritt ohne die Güter. -/
theorem saeumnis_588_gdw (s : Wertung) (r : Bool) :
    volleFrachtGeschuldet588 .stueckgueter s r false ≠ .ja ∧ (s = .nein → volleFrachtGeschuldet588 .stueckgueter s r true = .offen) ∧
    (r = false → volleFrachtGeschuldet588 .stueckgueter s r true = .offen) := by
  refine ⟨?_, fun h => ?_, fun h => ?_⟩
  · cases s <;> cases r <;> simp [volleFrachtGeschuldet588, Wertung.und, Wertung.ofBool]
  · cases r <;> simp [volleFrachtGeschuldet588, h, Wertung.und, Wertung.ofBool]
  · cases s <;> simp [volleFrachtGeschuldet588, h, Wertung.und, Wertung.ofBool]

/-- **Befund (§ 588 Abs 2 Satz 2):** Von der vollen Fracht kommt die Fracht für die angenommenen Ersatzgüter in Abzug: Bei 10000 Cent voller Fracht und 3000 Cent Fracht für Ersatzgüter sind es 7000 Cent. -/
theorem fracht_588_gdw :
    frachtAbzugErsatzgueter 10000 3000 = 7000 ∧ frachtAbzugErsatzgueter 10000 0 = 10000 ∧ frachtAbzugErsatzgueter 10000 10000 = 0 ∧
    frachtAbzugErsatzgueter 3000 10000 = 0 := by
  decide

/-- § 588 Abs 3 Satz 2: Auf die Kundgabe des Verfrachters finden die Vorschriften des § 571 Anwendung: Die Kundgabe ist an keine besondere Form gebunden (`nein`, wenn sie vorliegt); gibt es keine Kundgabe, sagt der Text nichts (`offen`).
    @key p588/abs3/satz2 -/
def kundgabeBesondereForm (kundgabe : Bool) : Wertung := if kundgabe then .nein else .offen

/-- § 588 Abs 3 Satz 2 (mit § 571 Satz 2): Weigert sich der Befrachter, den Empfang der Kundgabe in genügender Weise zu bescheinigen, so ist der Verfrachter befugt, eine öffentliche Urkunde darüber auf Kosten des Befrachters errichten zu lassen: Die Befugnis besteht bei Kundgabe und feststehender Weigerung (`ja`); sonst `offen`.
    @key p588/abs3/satz2 -/
def befugnisUrkunde588 (kundgabe : Bool) (weigerung : Wertung) : Wertung :=
  if kundgabe then nurJa weigerung else .offen

/-- **Befund (§ 588 Abs 3 Satz 2):** Die Kundgabe nach § 588 Abs 3 behandelt § 571 wie die Erklärungen nach den §§ 569 und 570: keine besondere Form und eine Urkundenbefugnis bei Weigerung, Ergebnis wie dort (`besondereFormErforderlich`, `befugnisOeffentlicheUrkunde`). -/
theorem kundgabe_588_gdw (w : Wertung) :
    kundgabeBesondereForm true = besondereFormErforderlich .nichtLaengerWarten ∧ kundgabeBesondereForm false = .offen ∧
    befugnisUrkunde588 true w = befugnisOeffentlicheUrkunde .nichtLaengerWarten w ∧ befugnisUrkunde588 false w = .offen ∧
    (befugnisUrkunde588 true w = .ja ↔ w = .ja) := by
  refine ⟨rfl, rfl, ?_, rfl, ?_⟩
  · cases w <;> rfl
  · cases w <;> simp [befugnisUrkunde588, nurJa]

/-! ## § 589: Rücktritt nach der Abladung -/

/-- § 589 Abs 1: Nach der Abladung kann der Befrachter auch gegen Berichtigung der vollen Fracht sowie aller sonstigen Forderungen des Verfrachters (§ 614) und gegen Berichtigung oder Sicherstellung der im § 615 bezeichneten Forderungen nur nach Maßgabe des § 587 Z 2 Abs 1 von dem Vertrag zurücktreten und die Wiederausladung der Güter fordern: Das Recht besteht (`ja`), wenn die Abladung erfolgt ist, die drei Leistungen erbracht sind und die Sperre der Wiederausladung feststehend nicht greift; es besteht nicht (`nein`), wenn eine Voraussetzung feststehend fehlt oder die Sperre greift; sonst `offen`.
    @key p589/abs1 -/
def ruecktrittNachAbladung (abladungErfolgt volleFrachtBeglichen sonstigeForderungenBeglichen forderungen615Gesichert
    verzoegerung umladung alleUebrigenStimmenZu alleBefrachterTretenZurueck : Wertung) : Wertung :=
  Wertung.und abladungErfolgt (Wertung.und volleFrachtBeglichen (Wertung.und sonstigeForderungenBeglichen
    (Wertung.und forderungen615Gesichert
      (Wertung.nicht (sperreWiederausladung verzoegerung umladung alleUebrigenStimmenZu alleBefrachterTretenZurueck)))))

/-- **Befund (§ 589 Abs 1):** Der Rücktritt nach der Abladung ist möglich genau, wenn abgeladen ist, die volle Fracht, die sonstigen Forderungen und die Forderungen nach § 615 erfüllt oder sichergestellt sind und die Sperre nicht greift; er ist nicht möglich, sobald eine Voraussetzung feststehend fehlt oder die Sperre feststehend greift. Das gilt ohne Beschränkung auf Teil und Raum (Lesart). -/
theorem ruecktritt_589_gdw (a f s g v u z t : Wertung) :
    (ruecktrittNachAbladung a f s g v u z t = .ja ↔
      a = .ja ∧ f = .ja ∧ s = .ja ∧ g = .ja ∧ sperreWiederausladung v u z t = .nein) ∧
    (ruecktrittNachAbladung a f s g v u z t = .nein ↔
      a = .nein ∨ f = .nein ∨ s = .nein ∨ g = .nein ∨ sperreWiederausladung v u z t = .ja) := by
  have h : ∀ x : Wertung, x = .nein ∨ x = .ja ∨ x = .offen := by intro x; cases x <;> simp
  constructor <;>
  · cases a <;> cases f <;> cases s <;> cases g <;> cases hs : sperreWiederausladung v u z t <;>
      simp [ruecktrittNachAbladung, hs, Wertung.und, Wertung.nicht]

/-- § 589 Abs 2: Die Vorschrift des § 582 Abs 3 findet Anwendung: Zum Zweck der Wiederausladung der Güter die Reise zu ändern oder einen Hafen anzulaufen, ist der Verfrachter nicht verpflichtet: Bei feststehendem Zweck der Wiederausladung besteht keine Pflicht (`nein`); sonst `offen`.
    @key p589/abs2 -/
def pflichtReiseaenderung589 (zweckWiederausladung : Wertung) : Wertung :=
  match zweckWiederausladung with
  | .ja => .nein
  | _ => .offen

/-- **Befund (§ 589 Abs 2):** Die Pflicht zur Reiseänderung fehlt genau bei feststehendem Zweck der Wiederausladung (sonst `offen`, nie `ja`), das Ergebnis ist das des § 582 Abs 3 (`pflichtReiseaenderung`). -/
theorem reiseaenderung_589_gdw (w : Wertung) :
    (pflichtReiseaenderung589 w = .nein ↔ w = .ja) ∧ pflichtReiseaenderung589 w ≠ .ja ∧
    pflichtReiseaenderung589 w = pflichtReiseaenderung w := by
  cases w <;> simp [pflichtReiseaenderung589, pflichtReiseaenderung]

/-! ## § 590: Abreise bei Stückgütern -/

/-- § 590 (erster Teil): Ist ein Schiff auf Stückgüter angelegt und die Zeit der Abreise nicht festgesetzt, so hat auf Antrag des Befrachters der Richter nach den Umständen des Falles den Zeitpunkt zu bestimmen: Der Richter hat den Zeitpunkt zu bestimmen (`ja`), wenn das Schiff auf Stückgüter angelegt, die Abreisezeit nicht festgesetzt und der Antrag gestellt ist; sonst sagt § 590 nichts (`offen`).
    @key p590/t1 -/
def richterBestimmtAbreisezeit (aufStueckgueterAngelegt abreisezeitFestgesetzt antragDesBefrachters : Bool) : Wertung :=
  if aufStueckgueterAngelegt && !abreisezeitFestgesetzt && antragDesBefrachters then .ja else .offen

/-- § 590 (zweiter Teil): Der Antritt der Reise darf über den vom Richter bestimmten Zeitpunkt hinaus nicht verschoben werden: Ein Antritt an einem Tag nach dem Zeitpunkt ist verboten (`ja`), sonst sagt § 590 nichts (`offen`, nie `nein`).
    @key p590/t1 -/
def verschiebungVerboten590 (zeitpunkt antritt : Datum) : Wertung :=
  if zeitpunkt.toTag < antritt.toTag then .ja else .offen

/-- **Befund (§ 590):** Der Richter bestimmt den Zeitpunkt genau bei Anlegung auf Stückgüter, nicht festgesetzter Abreisezeit und Antrag; ein Antritt nach dem bestimmten Tag ist verboten, am Tag selbst und davor sagt § 590 nichts. -/
theorem richterzeit_590_gdw (a f b : Bool) (z t : Datum) :
    (richterBestimmtAbreisezeit a f b = .ja ↔ a = true ∧ f = false ∧ b = true) ∧ richterBestimmtAbreisezeit a f b ≠ .nein ∧
    (verschiebungVerboten590 z t = .ja ↔ z.toTag < t.toTag) ∧ verschiebungVerboten590 z t ≠ .nein := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · cases a <;> cases f <;> cases b <;> simp [richterBestimmtAbreisezeit]
  · cases a <;> cases f <;> cases b <;> simp [richterBestimmtAbreisezeit]
  · unfold verschiebungVerboten590; split <;> simp_all
  · unfold verschiebungVerboten590; split <;> simp

/-! ## § 591: Papiere -/

/-- § 591: Bei jeder Art von Frachtvertrag hat der Befrachter innerhalb der Zeit, binnen welcher die Güter zu liefern sind, dem Schiffer zugleich alle zur Verschiffung der Güter erforderlichen Papiere zuzustellen: Die Pflicht ist erfüllt (`ja`), wenn die Zustellung an einem Tag bis zum Ende der Lieferzeit erfolgt, alle erforderlichen Papiere zugestellt sind und das zugleich mit den Gütern geschieht; sie ist verletzt (`nein`), wenn die Zustellung nach dem spätesten möglichen Ende der Lieferzeit liegt oder eine der beiden Eigenschaften feststehend fehlt; sonst `offen`. Das Ende der Lieferzeit wird mit beiden Lesarten zur Verschiebung auf einen Werktag gerechnet (`anspruchBisAblauf`). Der Vertragsgegenstand ändert nichts (‚bei jeder Art von Frachtvertrag‘).
    @key p591/t1 -/
def papierePflichtErfuellt (lieferzeitEnde zustellung : Datum) (alleErforderlichenPapiere zugleichMitGuetern : Wertung) : Wertung :=
  Wertung.und (anspruchBisAblauf lieferzeitEnde zustellung) (Wertung.und alleErforderlichenPapiere zugleichMitGuetern)

/-- **Befund (§ 591):** Die Pflicht ist erfüllt genau, wenn die Zustellung bis zum rechnerischen Ende erfolgt (`ja` nach beiden Lesarten) und beide Eigenschaften feststehen; sie ist verletzt genau, wenn die Zustellung nach dem spätesten möglichen Ende liegt oder eine Eigenschaft feststehend fehlt. -/
theorem papiere_591_gdw (e z : Datum) (a g : Wertung) :
    (papierePflichtErfuellt e z a g = .ja ↔ anspruchBisAblauf e z = .ja ∧ a = .ja ∧ g = .ja) ∧
    (papierePflichtErfuellt e z a g = .nein ↔ anspruchBisAblauf e z = .nein ∨ a = .nein ∨ g = .nein) := by
  cases h : anspruchBisAblauf e z <;> cases a <;> cases g <;> simp [papierePflichtErfuellt, h, Wertung.und]

/-- **Beispiele (§§ 586 und 587):** Fautfracht: 10000 Cent bei Abzug 3000 Cent bleiben 7000 Cent (unabhängig von 4000 Cent Fracht für andere Güter); bei Rückladung kein Betrag nach Satz 2. Teilladung: volle Fracht 10000 Cent mit 2500 Cent Fracht für Ersatzgüter ergibt 7500 Cent bei Teil oder Raum; fehlt eine Voraussetzung feststehend, bleibt es beim Betrag nach den Vorschriften (5000 bis 6667 Cent); ist der Teilfall offen, reicht die Spanne von 5000 bis 7500 Cent; beim Schiff im ganzen oder bei Stückgütern ist die Anwendbarkeit offen. -/
theorem teilladung_586_beispiele :
    fautfrachtOhneAnrechnung 10000 4000 = 10000 ∧
    fautfrachtNach586 .andere 10000 .ja (some 3000) 4000 = some (7000, 7000) ∧
    fautfrachtNach586 .rueckladung 10000 .ja (some 3000) 4000 = none ∧
    fautfrachtAnspruch .ja false = .ja ∧ fautfrachtAnspruch .offen true = .offen ∧
    weitereAnsprueche .ja .nein = .ja ∧
    anwendbar587 .verhaeltnismaessigerTeil = .ja ∧ anwendbar587 .schiffImGanzen = .offen ∧
    fautfrachtTeilraum .verhaeltnismaessigerTeil (5000, 6667) 10000 2500 .ja .nein .nein = (7500, 7500) ∧
    fautfrachtTeilraum .verhaeltnismaessigerTeil (5000, 6667) 10000 2500 .ja .ja .nein = (5000, 6667) ∧
    fautfrachtTeilraum .verhaeltnismaessigerTeil (5000, 6667) 10000 2500 .ja .nein .ja = (5000, 6667) ∧
    fautfrachtTeilraum .verhaeltnismaessigerTeil (5000, 6667) 10000 2500 .nein .nein .nein = (5000, 6667) ∧
    fautfrachtTeilraum .verhaeltnismaessigerTeil (5000, 6667) 10000 2500 .offen .nein .nein = (5000, 7500) ∧
    fautfrachtTeilraum .stueckgueter (5000, 6667) 10000 2500 .ja .nein .nein = (5000, 7500) ∧
    sperreWiederausladung .ja .nein .nein .nein = .ja ∧ sperreWiederausladung .ja .nein .ja .nein = .nein ∧
    sperreWiederausladung .ja .nein .nein .ja = .nein ∧ sperreWiederausladung .nein .nein .nein .nein = .nein ∧
    sperreWiederausladung .offen .nein .nein .nein = .offen ∧
    wiederausladungVerlangbar587 .bestimmtBezeichneterRaum .ja .ja .nein .nein .nein = .nein ∧
    wiederausladungVerlangbar587 .bestimmtBezeichneterRaum .ja .ja .nein .ja .nein = .offen ∧
    wiederausladungVerlangbar587 .schiffImGanzen .ja .ja .nein .nein .nein = .offen ∧
    bewendenBei581Und582 .verhaeltnismaessigerTeil .ja = .ja ∧ bewendenBei581Und582 .verhaeltnismaessigerTeil .nein = .offen ∧
    ersatzpflicht587 .verhaeltnismaessigerTeil .ja .ja .nein = .ja ∧ ersatzpflicht587 .verhaeltnismaessigerTeil .ja .ja .ja = .offen ∧
    ersatzpflicht587 .verhaeltnismaessigerTeil .nein .ja .nein = .offen ∧ ersatzpflicht587 .verhaeltnismaessigerTeil .offen .ja .nein = .offen ∧
    ersatzBetrag587 700 300 = 1000 := by
  decide +kernel

/-- **Beispiele (§ 587 Z 2 Satz 3, Lesarten):** Bei Teil, einem Fall der §§ 581, 582 und feststehender Wiederausladung ist der Befrachter ersatzpflichtig (`ja`), wenn nicht sämtliche Befrachter zurücktreten. Treten alle zurück, bleibt es bei den §§ 581, 582 insgesamt (Lesart des Modells): kein Ersatz nach Satz 2 (`offen`) und keine Sperre; nach der engeren Lesart (nur Satz 1 entfällt) wäre der Ersatz `ja`. Fehlt der Fall der §§ 581, 582 feststehend, sagt Satz 2 nichts (`offen`). -/
theorem bewenden_587_lesart_beispiele :
    ersatzpflicht587 .verhaeltnismaessigerTeil .ja .ja .nein = .ja ∧ ersatzpflicht587 .verhaeltnismaessigerTeil .ja .ja .ja = .offen ∧
    bewendenBei581Und582 .verhaeltnismaessigerTeil .ja = .ja ∧
    sperreWiederausladung .ja .nein .nein .ja = .nein ∧ sperreWiederausladung .ja .nein .nein .nein = .ja ∧
    ersatzpflicht587 .bestimmtBezeichneterRaum .nein .ja .nein = .offen := by
  decide +kernel

/-- **Beispiele (§§ 588 und 589):** Abladung, Säumnis und volle Fracht mit und ohne Kundgabe; Rücktritt nach der Abladung mit und ohne Sperre. -/
theorem stueckgueter_beispiele :
    abladungspflicht .stueckgueter true = .ja ∧ abladungspflicht .stueckgueter false = .offen ∧ abladungspflicht .schiffImGanzen true = .offen ∧
    wartepflichtVerfrachter588 .stueckgueter .ja = .nein ∧ wartepflichtVerfrachter588 .stueckgueter .offen = .offen ∧
    volleFrachtGeschuldet588 .stueckgueter .ja true true = .ja ∧ volleFrachtGeschuldet588 .stueckgueter .ja true false = .nein ∧
    volleFrachtGeschuldet588 .stueckgueter .ja false true = .offen ∧ volleFrachtGeschuldet588 .stueckgueter .nein true true = .offen ∧
    kundgabeBesondereForm true = .nein ∧ befugnisUrkunde588 true .ja = .ja ∧ befugnisUrkunde588 true .offen = .offen ∧
    befugnisUrkunde588 false .ja = .offen ∧
    ruecktrittNachAbladung .ja .ja .ja .ja .nein .nein .nein .nein = .ja ∧
    ruecktrittNachAbladung .ja .ja .ja .ja .ja .nein .nein .nein = .nein ∧
    ruecktrittNachAbladung .ja .ja .ja .ja .ja .nein .ja .nein = .ja ∧
    ruecktrittNachAbladung .ja .nein .ja .ja .nein .nein .nein .nein = .nein ∧
    ruecktrittNachAbladung .ja .ja .ja .offen .nein .nein .nein .nein = .offen ∧
    pflichtReiseaenderung589 .ja = .nein ∧ pflichtReiseaenderung589 .nein = .offen := by
  decide +kernel

/-- **Beispiele (§§ 590 und 591):** Der Richter bestimmt die Abreisezeit nur bei Antrag; Richterzeit am Mittwoch, 16. 12. 2026 (der Antritt am 17. 12. ist verboten, am 16. 12. offen); Lieferzeit endet am Mittwoch, 16. 12. 2026: Zustellung am 16. 12. `ja`, am 17. 12. `nein`. -/
theorem abreise_papiere_beispiele :
    richterBestimmtAbreisezeit true false true = .ja ∧ richterBestimmtAbreisezeit true true true = .offen ∧
    richterBestimmtAbreisezeit true false false = .offen ∧ richterBestimmtAbreisezeit false false true = .offen ∧
    verschiebungVerboten590 ⟨2026, 12, 16⟩ ⟨2026, 12, 17⟩ = .ja ∧ verschiebungVerboten590 ⟨2026, 12, 16⟩ ⟨2026, 12, 16⟩ = .offen ∧
    verschiebungVerboten590 ⟨2026, 12, 16⟩ ⟨2026, 12, 15⟩ = .offen ∧
    papierePflichtErfuellt ⟨2026, 12, 16⟩ ⟨2026, 12, 16⟩ .ja .ja = .ja ∧
    papierePflichtErfuellt ⟨2026, 12, 16⟩ ⟨2026, 12, 17⟩ .ja .ja = .nein ∧
    papierePflichtErfuellt ⟨2026, 12, 16⟩ ⟨2026, 12, 15⟩ .nein .ja = .nein ∧
    papierePflichtErfuellt ⟨2026, 12, 16⟩ ⟨2026, 12, 15⟩ .ja .nein = .nein ∧
    papierePflichtErfuellt ⟨2026, 12, 16⟩ ⟨2026, 12, 15⟩ .offen .ja = .offen := by
  decide +kernel

end AustrianLawLean.UGB.FautfrachtTeilladungStueckgueter

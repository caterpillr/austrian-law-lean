import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz

/-!
# Seehandel: Teilladung, Wartezeit, Rücktritt und Wiederausladung (§§ 577 bis 582 UGB)

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 577 (`NOR12022111`), § 578 (`NOR12022112`), § 579 (`NOR12022113`), § 580 (`NOR12022114`), § 581 (`NOR12022115`), § 582 (`NOR12022116`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘, im Anschluss an die Berechnung der Ladezeit und das Liegegeld (§§ 571 bis 576); Inkrafttreten laut RIS: 1. 3. 1939. **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung (RIS, 17. 12. 2026):** Der RIS-Text der §§ 577 bis 582 trägt keinen Aufhebungs- und keinen Derogationsvermerk; die Konsolidierung nennt keine spätere Änderung. Zur Geltung des Fünften Buches insgesamt gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10, §§ 474 bis 480) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen), kein authentischer Text, Vermerke ‚aufgehoben‘ nur bei § 474 und ‚derogiert‘ bei § 521 und § 566 Abs 2. Das Modell rechnet nach dem RIS-Text. Modelliert ist, was gilt, wenn die Ladung von einem Dritten zu liefern ist und dieser ausbleibt (§ 577), die Pflicht zum Antritt der Reise ohne volle Ladung samt den Forderungen des Verfrachters (§ 578), seine Befugnis nach Ablauf der Wartezeit (§ 579), der Rücktritt des Befrachters vor dem Antritt gegen die Fautfracht und was als Antritt der Reise gilt (§ 580), die Kosten und der Aufenthalt bei Wiederausladung nach Rücktritt (§ 581) und der Rücktritt nach dem Antritt der Reise (§ 582). Wo der Text schweigt, ist das Ergebnis `offen` oder `none`, nie `nein`; ‚nein‘ steht nur, wo der Text es bestimmt oder eine notwendige Bedingung feststehend fehlt.

Zitate:
* **§ 577 UGB:**
  * § 577 Abs 1: „Soll der Verfrachter die Ladung von einem Dritten erhalten und ist dieser Dritte ungeachtet der von dem Verfrachter in ortsüblicher Weise kundgemachten Bereitschaft zum Laden nicht zu ermitteln oder verweigert er die Lieferung der Ladung, so hat der Verfrachter den Befrachter schleunigst hiervon zu benachrichtigen und nur bis zum Ablaufe der Ladezeit, nicht auch während der etwa vereinbarten Überliegezeit auf die Abladung zu warten, es sei denn, daß er von dem Befrachter oder einem Bevollmächtigten des Befrachters noch innerhalb der Ladezeit eine entgegengesetzte Anweisung erhält.“
  * § 577 Abs 2: „Ist für die Ladezeit und die Löschzeit zusammen eine ungeteilte Frist bestimmt, so wird für den im Abs. 1 erwähnten Fall die Hälfte dieser Frist als Ladezeit angesehen.“
* **§ 578 UGB:**
  * § 578 Satz 1: „Der Verfrachter hat auf Verlangen des Befrachters die Reise auch ohne die volle bedungene Ladung anzutreten.“
  * § 578 Satz 2: „Es gebührt ihm aber alsdann nicht nur die volle Fracht und das etwaige Liegegeld, sondern er ist auch berechtigt, soweit ihm durch die Unvollständigkeit der Ladung die Sicherheit für die volle Fracht entgeht, die Bestellung einer anderweitigen Sicherheit zu fordern.“
  * § 578 Satz 3: „Außerdem sind ihm die Mehrkosten, die ihm infolge der Unvollständigkeit der Ladung etwa erwachsen, durch den Befrachter zu erstatten.“
* **§ 579 UGB:**
  * § 579: „Hat der Befrachter bis zum Ablaufe der Zeit, während welcher der Verfrachter auf die Abladung zu warten verpflichtet ist (Wartezeit), die Abladung nicht vollständig bewirkt, so ist der Verfrachter befugt, sofern der Befrachter nicht von dem Vertrage zurücktritt, die Reise anzutreten und die im § 578 bezeichneten Forderungen geltend zu machen.“
* **§ 580 UGB:**
  * § 580 Abs 1: „Der Befrachter kann vor dem Antritte der Reise, sei diese eine einfache oder eine zusammengesetzte, von dem Vertrag unter der Verpflichtung zurücktreten, die Hälfte der bedungenen Fracht als Fautfracht zu zahlen.“
  * § 580 Abs 2 Satz 1: „Im Sinne dieser Vorschrift wird die Reise schon dann als angetreten erachtet:“
  * § 580 Abs 2 Z 1: „wenn der Befrachter den Schiffer bereits abgefertigt hat;“
  * § 580 Abs 2 Z 2: „wenn er die Ladung bereits ganz oder zu einem Teile geliefert hat und die Wartezeit verstrichen ist.“
* **§ 581 UGB:**
  * § 581 Abs 1 Satz 1: „Macht der Befrachter von dem im § 580 bezeichneten Rechte Gebrauch, nachdem Ladung geliefert ist, so hat er auch die Kosten der Einladung und Wiederausladung zu tragen und für die Zeit der Wiederausladung, soweit sie nicht in die Ladezeit fällt, Liegegeld (§ 572) zu zahlen.“
  * § 581 Abs 1 Satz 2: „Die Wiederausladung ist mit möglichster Beschleunigung zu bewirken.“
  * § 581 Abs 2 Satz 1: „Der Verfrachter ist verpflichtet, den Aufenthalt, den die Wiederausladung verursacht, selbst dann sich gefallen zu lassen, wenn dadurch die Wartezeit überschritten wird.“
  * § 581 Abs 2 Satz 2: „Für die Zeit nach dem Ablaufe der Wartezeit hat er Anspruch auf Liegegeld und auf Ersatz des durch die Überschreitung der Wartezeit entstandenen Schadens, soweit der letztere den Betrag dieses Liegegeldes übersteigt.“
* **§ 582 UGB:**
  * § 582 Abs 1: „Nachdem die Reise im Sinne des § 580 angetreten ist, kann der Befrachter nur gegen Berichtigung der vollen Fracht sowie aller sonstigen Forderungen des Verfrachters (§ 614) und gegen Berichtigung oder Sicherstellung der im § 615 bezeichneten Forderungen von dem Vertrage zurücktreten und die Wiederausladung der Güter fordern.“
  * § 582 Abs 2: „Im Falle der Wiederausladung hat der Befrachter nicht nur die hierdurch entstehenden Mehrkosten, sondern auch den Schaden zu ersetzen, welcher aus dem durch die Wiederausladung verursachten Aufenthalte dem Verfrachter entsteht.“
  * § 582 Abs 3: „Zum Zwecke der Wiederausladung der Güter die Reise zu ändern oder einen Hafen anzulaufen, ist der Verfrachter nicht verpflichtet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 577, § 578, § 579, § 580, § 581 und § 582 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §577“ bis „UGB §582“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 580 Abs 1 setzt die Fautfracht auf ‚die Hälfte der bedungenen Fracht‘, § 582 Abs 1 verlangt nach dem Antritt der Reise die ‚volle Fracht‘, und § 583 UGB (Modul zu Fautfracht bei zusammengesetzten Reisen) gibt zwei Dritteile der Fracht ‚statt der vollen Fracht‘; § 584 gibt die volle Fracht abzüglich eines Bruchteils. Wie die Hälfte nach § 580 Abs 1 zu diesen Regeln steht, sagt der Text nicht: § 580 Abs 1 gilt nach seinem Wortlaut für die einfache wie für die zusammengesetzte Reise, § 585 verweist aber auf alle drei Vorschriften (§§ 580, 583, 584) und setzt damit voraus, dass je nach Reise und Zeitpunkt eine von ihnen gilt, ohne zu sagen, welche. **Offene Lesart:** Das Modell rechnet jede Vorschrift für sich und führt keine Rangfolge ein; für dieselbe Reise können die Beträge deshalb verschieden sein (Beispiel in `FautfrachtZusammengesetzteReisen.fautfracht_konkurrenz_beispiel`).
* § 577 Abs 1 verlangt, den Befrachter ‚schleunigst‘ zu benachrichtigen. Eine Frist in Tagen nennt der Text nicht; das Modell gibt die Pflicht, nicht ihre Dauer.
* § 577 Abs 2 sagt ‚die Hälfte dieser Frist‘: Bei einer ungeraden Zahl von Tagen sagt der Text nicht, ob auf- oder abzurunden ist. **Offene Lesart:** Das Modell gibt die Spanne zwischen abgerundeter und aufgerundeter Hälfte (`ladezeitAusUngeteilterFrist`).
* § 580 Abs 1 sagt ‚die Hälfte der bedungenen Fracht‘: Bei einem ungeraden Betrag in Cent sagt der Text nicht, ob auf- oder abzurunden ist. **Offene Lesart:** Das Modell gibt die Spanne (`fautfrachtHaelfte`). Innerhalb des § 580 Abs 1 allein ändert die Art der Reise (einfach oder zusammengesetzt) den Betrag nach dem Wortlaut nicht; ob für eine zusammengesetzte Reise stattdessen § 583 oder § 584 gilt, ist die vorige Wortlautfrage, die das Modell offen lässt.
* § 580 Abs 2 Z 2 sagt ‚die Wartezeit verstrichen‘: Das Modell nimmt die Wartezeit als das Gegenteil der Wartepflicht nach § 570 (siehe `UmladungVerdeckLadezeit.wartepflicht`); das Ende der Wartezeit selbst rechnet das Modul zu Umladung, Verdeck und Ladezeit.
* § 581 Abs 1 Satz 1 verlangt Liegegeld ‚für die Zeit der Wiederausladung, soweit sie nicht in die Ladezeit fällt‘. Das Liegegeld ist nach § 572 ein Betrag, der nach dem Wortlaut der §§ 567, 572 für die Überliegezeit bemessen wird; ob er je Tag bemessen wird, sagt der Text nicht. **Annahme des Modells:** Das Liegegeld ist ein Tagessatz (`none` = nicht angegeben); die Rechnung ist ein Hilfsmittel für Beispiele.
* § 581 Abs 2 Satz 2 gibt Liegegeld und Ersatz des Schadens ‚soweit der letztere den Betrag dieses Liegegeldes übersteigt‘: Der Anspruch ist das Liegegeld, vermehrt um den Mehrbetrag des Schadens, also der größere der beiden Beträge (`anspruch_nach_wartezeit_max`).
* § 582 Abs 1 nennt Forderungen nach § 614 und § 615. Diese Paragraphen sind in diesem Modul nicht gelesen; ihre Erfüllung ist eine Wertung der Eingabe.
* § 582 Abs 3 sagt, der Verfrachter sei zur Reiseänderung und zum Anlaufen eines Hafens ‚zum Zwecke der Wiederausladung‘ nicht verpflichtet; ob er es freiwillig darf oder ob eine andere Rechtsgrundlage ihn verpflichtet, sagt der Text nicht.

## Befunde

* **Ladung vom Dritten (`fall_577_gdw`, `warten_577_gdw`, `halbe_ladezeit_spanne`):** Bleibt der Dritte aus oder verweigert er die Lieferung, muss der Verfrachter den Befrachter schleunigst benachrichtigen und braucht nur bis zum Ablauf der Ladezeit zu warten, außer er erhält innerhalb der Ladezeit eine entgegengesetzte Anweisung. Bei ungeteilter Frist für Lade- und Löschzeit gilt die Hälfte als Ladezeit.
* **Teilladung und Wartezeit (`antritt_578_gdw`, `forderungen_578_summe`, `befugnis_579_gdw`):** Auf Verlangen des Befrachters ist die Reise auch ohne volle Ladung anzutreten, dann gebühren volle Fracht, etwaiges Liegegeld und Mehrkosten, dazu Sicherheit; nach Ablauf der Wartezeit ist der Verfrachter ohne Rücktritt des Befrachters zum Antritt befugt.
* **Rücktritt vor dem Antritt (`ruecktritt_580_gdw`, `reise_angetreten_gdw`, `fautfracht_haelfte_spanne`):** Vor dem Antritt kann der Befrachter nach § 580 Abs 1 gegen die halbe Fracht (Fautfracht) zurücktreten (für zusammengesetzte Reisen geben §§ 583 und 584 andere Beträge, deren Verhältnis zu § 580 der Text nicht klärt); als angetreten gilt die Reise auch, wenn der Schiffer abgefertigt ist oder Ladung geliefert und die Wartezeit verstrichen ist.
* **Wiederausladung (`kosten_581_gdw`, `liegegeld_wiederausladung_tage`, `duldung_581_gdw`, `anspruch_nach_wartezeit_max`, `ruecktritt_582_gdw`, `ersatz_582_summe`, `reiseaenderung_582_gdw`):** Nach der Lieferung von Ladung trägt der Befrachter die Kosten der Ein- und Wiederausladung und das Liegegeld für Wiederausladungstage außerhalb der Ladezeit; der Verfrachter muss den Aufenthalt dulden und hat nach der Wartezeit Liegegeld oder den höheren Schaden. Nach dem Antritt der Reise ist der Rücktritt nur gegen volle Fracht und Berichtigung der Forderungen möglich; Mehrkosten und Aufenthaltsschaden sind zu ersetzen; Reiseänderung oder Hafenanlauf zur Wiederausladung schuldet der Verfrachter nicht.

**Annahmen:**
* Beträge in ganzen Cent, Dauer in ganzen Tagen. Beträge, die der Text nicht bestimmt (Fracht, Liegegeld, Mehrkosten, Schaden), sind Eingaben; das Modell rechnet nur, was der Text anordnet (Hälfte, Summe, größerer Betrag). Wertungen (Weigerung, Anweisung, Rücktritt, Erfüllung von Forderungen) und Tatsachen (kundgemachte Bereitschaft, Reiseart) sind Pflichteingaben ohne Vorgabewert; wo etwas nicht feststeht, übergibt der Aufrufer `.offen`.
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; zur Geltung des Fünften Buches siehe den Absatz ‚Geltung‘ im Kopf.

## Nicht modelliert

* Die Rechnung der Wartezeit selbst (Modul zu Umladung, Verdeck und Ladezeit, §§ 567 bis 570), die Höhe der Sicherheit nach § 578 Satz 2 (der Text nennt nur ‚soweit ihm … die Sicherheit … entgeht‘), die Forderungen des Verfrachters nach § 614 und § 615 UGB (nicht gelesen), die Einzelheiten der Kundmachung der Bereitschaft in ortsüblicher Weise und die Rechtsfolgen einer unterlassenen Benachrichtigung nach § 577 Abs 1 (kein Rechtssatz im Text).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 577 bis 582 UGB (Seehandel, Frachtgeschäft: ausbleibender Dritter, Teilladung, Wartezeit, Rücktritt gegen Fautfracht, Antritt der Reise, Wiederausladung) | `fall_577_gdw`, `warten_577_gdw`, `halbe_ladezeit_spanne`, `antritt_578_gdw`, `forderungen_578_summe`, `befugnis_579_gdw`, `ruecktritt_580_gdw`, `reise_angetreten_gdw`, `fautfracht_haelfte_spanne`, `kosten_581_gdw`, `duldung_581_gdw`, `anspruch_nach_wartezeit_max`, `ruecktritt_582_gdw`, `reiseaenderung_582_gdw`

namespace AustrianLawLean.UGB.WartezeitRuecktrittFautfracht

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Schiffer (nurJa)
open AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz (Kostentraeger)

/-! ## § 577: Ladung von einem Dritten -/

/-- § 577 Abs 1 (Voraussetzungen): Der Verfrachter soll die Ladung von einem Dritten erhalten, hat in ortsüblicher Weise seine Bereitschaft zum Laden kundgemacht, und der Dritte ist nicht zu ermitteln oder verweigert die Lieferung. Der Fall liegt vor (`ja`), wenn alle drei Voraussetzungen vorliegen, nicht vor (`nein`), wenn eine feststehend fehlt, sonst `offen`.
    @key p577/abs1 -/
def fall577 (ladungVonDrittem bereitschaftKundgemacht : Bool) (dritterAusbleibtOderVerweigert : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool ladungVonDrittem) (Wertung.und (Wertung.ofBool bereitschaftKundgemacht) dritterAusbleibtOderVerweigert)

/-- **Befund (§ 577 Abs 1):** Der Fall liegt genau vor, wenn die Ladung vom Dritten kommen soll, die Bereitschaft kundgemacht ist und der Dritte ausbleibt oder verweigert; er liegt nicht vor, wenn eine Voraussetzung feststehend fehlt. -/
theorem fall_577_gdw (a b : Bool) (w : Wertung) :
    (fall577 a b w = .ja ↔ a = true ∧ b = true ∧ w = .ja) ∧
    (fall577 a b w = .nein ↔ a = false ∨ b = false ∨ w = .nein) := by
  cases a <;> cases b <;> cases w <;> simp [fall577, Wertung.und, Wertung.ofBool]

/-- § 577 Abs 1: Im Fall des Absatzes hat der Verfrachter den Befrachter schleunigst zu benachrichtigen (`ja`); sonst sagt der Absatz nichts (`offen`).
    @key p577/abs1 -/
def benachrichtigungspflicht (fall : Wertung) : Wertung := nurJa fall

/-- § 577 Abs 1: Im Fall hat der Verfrachter nur bis zum Ablauf der Ladezeit, nicht auch während der etwa vereinbarten Überliegezeit auf die Abladung zu warten (`nein`, die Pflicht zum Warten in der Überliegezeit entfällt), es sei denn, er erhält noch innerhalb der Ladezeit eine entgegengesetzte Anweisung des Befrachters oder seines Bevollmächtigten; dann gilt die Vereinbarung der Überliegezeit (`ueberliegezeitVereinbart`). Sonst sagt der Absatz nichts (`offen`).
    @key p577/abs1 -/
def wartetInUeberliegezeit (fall entgegengesetzteAnweisung ueberliegezeitVereinbart : Wertung) : Wertung :=
  if Wertung.und fall (Wertung.nicht entgegengesetzteAnweisung) = .ja then .nein
  else if Wertung.und fall entgegengesetzteAnweisung = .ja then ueberliegezeitVereinbart
  else .offen

/-- **Befund (§ 577 Abs 1):** Im Fall ohne entgegengesetzte Anweisung entfällt das Warten in der Überliegezeit; mit entgegengesetzter Anweisung gilt die Vereinbarung; sonst offen. -/
theorem warten_577_gdw (f a v : Wertung) :
    (wartetInUeberliegezeit f a v = .nein ↔ (f = .ja ∧ a = .nein) ∨ (f = .ja ∧ a = .ja ∧ v = .nein)) ∧
    (f = .ja ∧ a = .ja → wartetInUeberliegezeit f a v = v) ∧
    (f ≠ .ja → wartetInUeberliegezeit f a v = .offen) ∧
    (benachrichtigungspflicht f = .ja ↔ f = .ja) ∧ benachrichtigungspflicht f ≠ .nein := by
  cases f <;> cases a <;> cases v <;> simp [wartetInUeberliegezeit, benachrichtigungspflicht, nurJa, Wertung.und, Wertung.nicht]

/-- § 577 Abs 2: Ist für die Ladezeit und die Löschzeit zusammen eine ungeteilte Frist bestimmt, so wird im Fall des Abs 1 die Hälfte dieser Frist als Ladezeit angesehen: Bei einer ungeraden Zahl von Tagen steht nicht fest, ob auf- oder abzurunden ist; die Spanne reicht von der abgerundeten bis zur aufgerundeten Hälfte (Offene Lesart).
    @key p577/abs2 -/
def ladezeitAusUngeteilterFrist (fristTage : Nat) : Nat × Nat := (fristTage / 2, (fristTage + 1) / 2)

/-- **Befund (§ 577 Abs 2):** Bei gerader Zahl von Tagen steht die Hälfte fest; bei ungerader unterscheiden sich die Lesarten um genau einen Tag. -/
theorem halbe_ladezeit_spanne (n : Nat) :
    (ladezeitAusUngeteilterFrist n).1 ≤ (ladezeitAusUngeteilterFrist n).2 ∧
    (n % 2 = 0 → (ladezeitAusUngeteilterFrist n).1 = (ladezeitAusUngeteilterFrist n).2) ∧
    (n % 2 = 1 → (ladezeitAusUngeteilterFrist n).2 = (ladezeitAusUngeteilterFrist n).1 + 1) := by
  unfold ladezeitAusUngeteilterFrist
  simp only
  omega

/-! ## § 578: Antritt der Reise ohne volle Ladung -/

/-- § 578 Satz 1: Der Verfrachter hat auf Verlangen des Befrachters die Reise auch ohne die volle bedungene Ladung anzutreten: Die Pflicht besteht bei feststehendem Verlangen (`ja`); sonst sagt der Text nichts (`offen`).
    @key p578/t1/satz1 -/
def antrittspflicht (verlangen : Wertung) : Wertung := nurJa verlangen

/-- **Befund (§ 578 Satz 1):** Die Antrittspflicht besteht genau bei feststehendem Verlangen des Befrachters; sonst `offen`, nie `nein`. -/
theorem antritt_578_gdw (w : Wertung) : (antrittspflicht w = .ja ↔ w = .ja) ∧ antrittspflicht w ≠ .nein := by
  cases w <;> simp [antrittspflicht, nurJa]

/-- Die Forderungen des Verfrachters bei Antritt ohne volle Ladung (§ 578 Satz 2, 3), in Cent. -/
structure Forderungen where
  /-- Die volle Fracht (Satz 2). -/
  volleFracht : Nat
  /-- Das etwaige Liegegeld (Satz 2); null, wenn keines gebührt. -/
  liegegeld : Nat
  /-- Die Mehrkosten infolge der Unvollständigkeit der Ladung (Satz 3); null, wenn keine erwachsen. -/
  mehrkosten : Nat
  deriving DecidableEq, Repr

/-- § 578 Satz 2, 3: Es gebührt dem Verfrachter nicht nur die volle Fracht und das etwaige Liegegeld, sondern auch der Ersatz der Mehrkosten; die Summe der drei Beträge.
    @key p578/t1/satz2, p578/t1/satz3 -/
def summe (f : Forderungen) : Nat := f.volleFracht + f.liegegeld + f.mehrkosten

/-- **Befund (§ 578 Satz 2, 3):** Die Summe ist die volle Fracht plus Liegegeld plus Mehrkosten; ohne Liegegeld und Mehrkosten gebührt die volle Fracht. -/
theorem forderungen_578_summe (f : Forderungen) :
    summe f = f.volleFracht + f.liegegeld + f.mehrkosten ∧
    (f.liegegeld = 0 → f.mehrkosten = 0 → summe f = f.volleFracht) ∧ f.volleFracht ≤ summe f := by
  unfold summe
  omega

/-- § 578 Satz 2: Der Verfrachter ist berechtigt, soweit ihm durch die Unvollständigkeit der Ladung die Sicherheit für die volle Fracht entgeht, die Bestellung einer anderweitigen Sicherheit zu fordern: bei feststehendem Entgehen `ja`; sonst `offen`.
    @key p578/t1/satz2 -/
def anderweitigeSicherheitFordern (sicherheitEntgeht : Wertung) : Wertung := nurJa sicherheitEntgeht

/-! ## § 579: Befugnis nach Ablauf der Wartezeit -/

/-- § 579: Hat der Befrachter bis zum Ablauf der Wartezeit (der Zeit, während welcher der Verfrachter zu warten verpflichtet ist) die Abladung nicht vollständig bewirkt, so ist der Verfrachter befugt, sofern der Befrachter nicht zurücktritt, die Reise anzutreten und die Forderungen des § 578 geltend zu machen. `wartepflichtBesteht` ist die Wertung, dass die Wartepflicht besteht (siehe `UmladungVerdeckLadezeit.wartepflicht`); die Wartezeit ist abgelaufen, wenn sie nicht mehr besteht. Die Befugnis besteht (`ja`), wenn die Abladung feststehend unvollständig, die Wartezeit abgelaufen und kein Rücktritt erfolgt ist; sie besteht nicht (`nein`), wenn eine dieser Voraussetzungen feststehend fehlt; sonst `offen`.
    @key p579/t1 -/
def befugnisAntritt579 (abladungVollstaendig ruecktritt wartepflichtBesteht : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht abladungVollstaendig) (Wertung.und (Wertung.nicht ruecktritt) (Wertung.nicht wartepflichtBesteht))

/-- **Befund (§ 579):** Die Befugnis besteht genau, wenn die Abladung nicht vollständig, kein Rücktritt erfolgt und die Wartepflicht beendet ist; sie besteht nicht, wenn die Abladung vollständig ist, der Befrachter zurücktritt oder die Wartepflicht noch besteht. -/
theorem befugnis_579_gdw (a r w : Wertung) :
    (befugnisAntritt579 a r w = .ja ↔ a = .nein ∧ r = .nein ∧ w = .nein) ∧
    (befugnisAntritt579 a r w = .nein ↔ a = .ja ∨ r = .ja ∨ w = .ja) := by
  cases a <;> cases r <;> cases w <;> simp [befugnisAntritt579, Wertung.und, Wertung.nicht]

/-! ## § 580: Rücktritt vor dem Antritt; Fautfracht -/

/-- Die Art der Reise (§ 580 Abs 1). -/
inductive Reiseart where
  | einfach
  | zusammengesetzt
  deriving DecidableEq, Repr

/-- § 580 Abs 2: Im Sinne dieser Vorschrift wird die Reise schon dann als angetreten erachtet, wenn der Befrachter den Schiffer bereits abgefertigt hat (Z 1) oder wenn er die Ladung bereits ganz oder zu einem Teile geliefert hat und die Wartezeit verstrichen ist (Z 2); selbstverständlich auch, wenn sie tatsächlich angetreten ist. Kleene-`oder` der drei Fälle: `ja`, wenn einer feststeht; `nein`, wenn alle feststehend fehlen; sonst `offen`.
    @key p580/abs2/satz1, p580/abs2/z1, p580/abs2/z2 -/
def reiseAlsAngetreten (tatsaechlichAngetreten schifferAbgefertigt geliefert wartezeitVerstrichen : Wertung) : Wertung :=
  Wertung.oder tatsaechlichAngetreten (Wertung.oder schifferAbgefertigt (Wertung.und geliefert wartezeitVerstrichen))

/-- **Befund (§ 580 Abs 2):** Als angetreten gilt die Reise, wenn sie tatsächlich angetreten ist, der Schiffer abgefertigt ist oder Ladung geliefert und die Wartezeit verstrichen ist; sie gilt nicht als angetreten, wenn alle drei Fälle feststehend fehlen. -/
theorem reise_angetreten_gdw (t s g w : Wertung) :
    (reiseAlsAngetreten t s g w = .ja ↔ t = .ja ∨ s = .ja ∨ (g = .ja ∧ w = .ja)) ∧
    (reiseAlsAngetreten t s g w = .nein ↔ t = .nein ∧ s = .nein ∧ (g = .nein ∨ w = .nein)) := by
  cases t <;> cases s <;> cases g <;> cases w <;> simp [reiseAlsAngetreten, Wertung.und, Wertung.oder]

/-- § 580 Abs 1: Der Befrachter kann vor dem Antritte der Reise vom Vertrag unter der Verpflichtung zurücktreten, die Hälfte der bedungenen Fracht als Fautfracht zu zahlen: Das Recht besteht (`ja`), wenn die Reise im Sinne des Abs 2 feststehend nicht angetreten ist; nach dem Antritt besteht dieses Recht nicht (`nein`, dafür gilt § 582); sonst `offen`.
    @key p580/abs1 -/
def ruecktrittVorAntritt (reiseAngetreten : Wertung) : Wertung := Wertung.nicht reiseAngetreten

/-- **Befund (§ 580 Abs 1):** Das Rücktrittsrecht gegen Fautfracht besteht genau, wenn die Reise nicht angetreten ist, und besteht nicht, wenn sie angetreten ist. -/
theorem ruecktritt_580_gdw (w : Wertung) :
    (ruecktrittVorAntritt w = .ja ↔ w = .nein) ∧ (ruecktrittVorAntritt w = .nein ↔ w = .ja) := by
  cases w <;> simp [ruecktrittVorAntritt, Wertung.nicht]

/-- § 580 Abs 1: Die Fautfracht ist die Hälfte der bedungenen Fracht; bei ungeradem Betrag in Cent steht nicht fest, ob auf- oder abzurunden ist: Die Spanne reicht vom abgerundeten bis zum aufgerundeten Betrag (Offene Lesart). Das ist der Betrag nach § 580 Abs 1 allein, der für die einfache wie für die zusammengesetzte Reise gilt (die Art der Reise ändert in dieser Vorschrift nichts). Für zusammengesetzte Reisen geben §§ 583 (zwei Dritteile) und 584 (volle Fracht abzüglich höchstens der Hälfte) andere Beträge; welche Vorschrift im Einzelfall maßgeblich ist, sagt der Text nicht (siehe Spannungen), und `fautfrachtHaelfte f .zusammengesetzt` ist keine Aussage darüber.
    @key p580/abs1 -/
def fautfrachtHaelfte (bedungeneFrachtCent : Nat) (_reiseart : Reiseart) : Nat × Nat :=
  (bedungeneFrachtCent / 2, (bedungeneFrachtCent + 1) / 2)

/-- **Befund (§ 580 Abs 1):** Die Fautfracht liegt zwischen der abgerundeten und der aufgerundeten Hälfte der Fracht; bei gerader Fracht steht sie fest. -/
theorem fautfracht_haelfte_spanne (f : Nat) (r : Reiseart) :
    (fautfrachtHaelfte f r).1 ≤ (fautfrachtHaelfte f r).2 ∧ (fautfrachtHaelfte f r).2 ≤ (fautfrachtHaelfte f r).1 + 1 ∧
    (f % 2 = 0 → (fautfrachtHaelfte f r).1 = (fautfrachtHaelfte f r).2) ∧ (fautfrachtHaelfte f r).2 ≤ f := by
  unfold fautfrachtHaelfte
  simp only
  omega

/-- Entfaltet die Definition (`rfl`): § 580 Abs 1 selbst unterscheidet nicht zwischen einfacher und zusammengesetzter Reise (‚sei diese eine einfache oder eine zusammengesetzte‘). Keine Aussage über §§ 583, 584, die für zusammengesetzte Reisen andere Beträge geben. -/
theorem fautfracht_580_reiseart_unerheblich (f : Nat) :
    fautfrachtHaelfte f .einfach = fautfrachtHaelfte f .zusammengesetzt := rfl

/-! ## § 581: Wiederausladung nach Rücktritt -/

/-- § 581 Abs 1 Satz 1: Macht der Befrachter von dem im § 580 bezeichneten Rechte Gebrauch, nachdem Ladung geliefert ist, so hat er auch die Kosten der Einladung und Wiederausladung zu tragen: Der Träger ist der Befrachter, wenn der Rücktritt nach § 580 und die Lieferung von Ladung feststehen; sonst steht er nicht fest.
    @key p581/abs1/satz1 -/
def kostenEinUndWiederausladung (ruecktrittNach580 ladungGeliefert : Wertung) : Kostentraeger :=
  if Wertung.und ruecktrittNach580 ladungGeliefert = .ja then .befrachter else .offen

/-- **Befund (§ 581 Abs 1 Satz 1):** Die Kosten trägt der Befrachter genau, wenn er nach § 580 zurückgetreten ist und Ladung geliefert war; sonst steht der Träger nicht fest. -/
theorem kosten_581_gdw (r l : Wertung) :
    (kostenEinUndWiederausladung r l = .befrachter ↔ r = .ja ∧ l = .ja) ∧
    (kostenEinUndWiederausladung r l ≠ .befrachter → kostenEinUndWiederausladung r l = .offen) := by
  cases r <;> cases l <;> simp [kostenEinUndWiederausladung, Wertung.und]

/-- § 581 Abs 1 Satz 1: Der Befrachter hat für die Zeit der Wiederausladung, soweit sie nicht in die Ladezeit fällt, Liegegeld (§ 572) zu zahlen: die Tage der Wiederausladung außerhalb der Ladezeit. Fällt die Wiederausladung ganz in die Ladezeit, sind es null Tage.
    @key p581/abs1/satz1 -/
def liegegeldTageWiederausladung (tageWiederausladung tageInLadezeit : Nat) : Nat := tageWiederausladung - tageInLadezeit

/-- Das Liegegeld für die Wiederausladung in Cent: Tage mal Tagessatz; ist der Tagessatz nicht angegeben (`none`), so ist es der Betrag auch nicht (Annahme: Tagessatz). -/
def liegegeldWiederausladung (tageWiederausladung tageInLadezeit : Nat) (tagessatzCent : Option Nat) : Option Nat :=
  tagessatzCent.map fun s => liegegeldTageWiederausladung tageWiederausladung tageInLadezeit * s

/-- **Befund (§ 581 Abs 1 Satz 1):** Das Liegegeld für die Wiederausladung bemisst sich nach den Tagen außerhalb der Ladezeit; liegt alles in der Ladezeit, gebührt keines; ohne angegebenen Tagessatz steht der Betrag nicht fest. -/
theorem liegegeld_wiederausladung_tage (w l : Nat) (s : Option Nat) :
    liegegeldTageWiederausladung w l = w - l ∧ (w ≤ l → liegegeldWiederausladung w l s = s.map fun _ => 0) ∧
    liegegeldWiederausladung w l none = none := by
  refine ⟨rfl, ?_, rfl⟩
  intro h
  cases s <;> simp [liegegeldWiederausladung, liegegeldTageWiederausladung, Nat.sub_eq_zero_of_le h]

/-- § 581 Abs 1 Satz 2: Die Wiederausladung ist mit möglichster Beschleunigung zu bewirken: Die Pflicht besteht bei feststehender Wiederausladung (`ja`); sonst `offen`.
    @key p581/abs1/satz2 -/
def beschleunigungGeboten (wiederausladung : Wertung) : Wertung := nurJa wiederausladung

/-- § 581 Abs 2 Satz 1: Der Verfrachter ist verpflichtet, den Aufenthalt, den die Wiederausladung verursacht, selbst dann sich gefallen zu lassen, wenn dadurch die Wartezeit überschritten wird: Die Duldungspflicht besteht bei feststehender Wiederausladung (`ja`), ob die Wartezeit überschritten wird oder nicht; sonst `offen`.
    @key p581/abs2/satz1 -/
def duldungspflicht (wiederausladung : Wertung) (_wartezeitUeberschritten : Wertung) : Wertung := nurJa wiederausladung

/-- **Befund (§ 581 Abs 1 Satz 2, Abs 2 Satz 1):** Beschleunigung und Duldung bestehen genau bei feststehender Wiederausladung, sonst `offen`; ob die Wartezeit überschritten wird, ändert an der Duldung nichts. -/
theorem duldung_581_gdw (w u : Wertung) :
    (duldungspflicht w u = .ja ↔ w = .ja) ∧ duldungspflicht w .ja = duldungspflicht w .nein ∧
    (beschleunigungGeboten w = .ja ↔ w = .ja) ∧ duldungspflicht w u ≠ .nein ∧ beschleunigungGeboten w ≠ .nein := by
  cases w <;> simp [duldungspflicht, beschleunigungGeboten, nurJa]

/-- § 581 Abs 2 Satz 2: Für die Zeit nach dem Ablauf der Wartezeit hat der Verfrachter Anspruch auf Liegegeld und auf Ersatz des durch die Überschreitung der Wartezeit entstandenen Schadens, soweit der letztere den Betrag dieses Liegegeldes übersteigt: Liegegeld plus der Mehrbetrag des Schadens.
    @key p581/abs2/satz2 -/
def anspruchNachWartezeit (liegegeldCent schadenCent : Nat) : Nat := liegegeldCent + (schadenCent - liegegeldCent)

/-- **Befund (§ 581 Abs 2 Satz 2):** Der Anspruch ist der größere von Liegegeld und Schaden; er ist mindestens das Liegegeld. -/
theorem anspruch_nach_wartezeit_max (l s : Nat) :
    anspruchNachWartezeit l s = max l s ∧ l ≤ anspruchNachWartezeit l s ∧ (s ≤ l → anspruchNachWartezeit l s = l) := by
  unfold anspruchNachWartezeit
  omega

/-! ## § 582: Rücktritt nach dem Antritt der Reise -/

/-- § 582 Abs 1: Nachdem die Reise im Sinne des § 580 angetreten ist, kann der Befrachter nur gegen Berichtigung der vollen Fracht sowie aller sonstigen Forderungen des Verfrachters (§ 614) und gegen Berichtigung oder Sicherstellung der im § 615 bezeichneten Forderungen zurücktreten und die Wiederausladung fordern. Das Recht besteht (`ja`), wenn die Reise angetreten ist und die drei Leistungen erbracht sind; es besteht nicht (`nein`), wenn eine feststehend fehlt (auch wenn die Reise nicht angetreten ist: dann gilt § 580); sonst `offen`. Die §§ 614 und 615 sind nicht gelesen; ihre Erfüllung ist eine Wertung der Eingabe.
    @key p582/abs1 -/
def ruecktrittNachAntritt (reiseAngetreten volleFrachtBeglichen sonstigeForderungenBeglichen forderungen615Gesichert : Wertung) : Wertung :=
  Wertung.und reiseAngetreten
    (Wertung.und volleFrachtBeglichen (Wertung.und sonstigeForderungenBeglichen forderungen615Gesichert))

/-- **Befund (§ 582 Abs 1):** Der Rücktritt nach dem Antritt ist möglich genau, wenn die Reise angetreten ist und volle Fracht, sonstige Forderungen und die Forderungen nach § 615 erfüllt oder sichergestellt sind; er ist nicht möglich, wenn eine dieser Voraussetzungen feststehend fehlt. -/
theorem ruecktritt_582_gdw (a f s g : Wertung) :
    (ruecktrittNachAntritt a f s g = .ja ↔ a = .ja ∧ f = .ja ∧ s = .ja ∧ g = .ja) ∧
    (ruecktrittNachAntritt a f s g = .nein ↔ a = .nein ∨ f = .nein ∨ s = .nein ∨ g = .nein) := by
  cases a <;> cases f <;> cases s <;> cases g <;> simp [ruecktrittNachAntritt, Wertung.und]

/-- § 582 Abs 2: Im Falle der Wiederausladung hat der Befrachter nicht nur die hierdurch entstehenden Mehrkosten, sondern auch den Schaden zu ersetzen, welcher aus dem durch die Wiederausladung verursachten Aufenthalte dem Verfrachter entsteht: die Summe der beiden Beträge.
    @key p582/abs2 -/
def ersatzBeiWiederausladung (mehrkostenCent aufenthaltsschadenCent : Nat) : Nat := mehrkostenCent + aufenthaltsschadenCent

/-- **Befund (§ 582 Abs 2):** Zu ersetzen sind die Mehrkosten und der Aufenthaltsschaden zusammen; keines der beiden ersetzt das andere. -/
theorem ersatz_582_summe (m s : Nat) :
    ersatzBeiWiederausladung m s = m + s ∧ m ≤ ersatzBeiWiederausladung m s ∧ s ≤ ersatzBeiWiederausladung m s := by
  unfold ersatzBeiWiederausladung
  omega

/-- § 582 Abs 3: Zum Zwecke der Wiederausladung der Güter die Reise zu ändern oder einen Hafen anzulaufen, ist der Verfrachter nicht verpflichtet: Bei feststehendem Zweck der Wiederausladung besteht keine Pflicht (`nein`); sonst `offen`.
    @key p582/abs3 -/
def pflichtReiseaenderung (zweckWiederausladung : Wertung) : Wertung :=
  match zweckWiederausladung with
  | .ja => .nein
  | _ => .offen

/-- **Befund (§ 582 Abs 3):** Die Pflicht zur Reiseänderung oder zum Anlaufen eines Hafens fehlt genau bei feststehendem Zweck der Wiederausladung; sonst `offen`, nie `ja`. -/
theorem reiseaenderung_582_gdw (w : Wertung) :
    (pflichtReiseaenderung w = .nein ↔ w = .ja) ∧ pflichtReiseaenderung w ≠ .ja := by
  cases w <;> simp [pflichtReiseaenderung]

/-- **Beispiele (§§ 577 bis 582):** Bei einem Dritten, der ausbleibt, ohne entgegengesetzte Anweisung wartet der Verfrachter nicht in der Überliegezeit; mit Anweisung gilt die Vereinbarung; Hälften von 15 und 14 Tagen; Fautfracht bei 100001 Cent; ein Antritt ohne volle Ladung mit 10000 Cent Fracht, 500 Cent Liegegeld, 200 Cent Mehrkosten; Anspruch nach Wartezeit bei 300 Cent Liegegeld und 500 Cent Schaden. -/
theorem teilladung_beispiele :
    fall577 true true .ja = .ja ∧ fall577 true false .ja = .nein ∧ fall577 true true .offen = .offen ∧
    wartetInUeberliegezeit .ja .nein .ja = .nein ∧ wartetInUeberliegezeit .ja .ja .ja = .ja ∧
    wartetInUeberliegezeit .offen .nein .ja = .offen ∧
    ladezeitAusUngeteilterFrist 15 = (7, 8) ∧ ladezeitAusUngeteilterFrist 14 = (7, 7) ∧
    antrittspflicht .ja = .ja ∧ antrittspflicht .offen = .offen ∧
    summe { volleFracht := 10000, liegegeld := 500, mehrkosten := 200 } = 10700 ∧
    anderweitigeSicherheitFordern .ja = .ja ∧ anderweitigeSicherheitFordern .nein = .offen ∧
    befugnisAntritt579 .nein .nein .nein = .ja ∧ befugnisAntritt579 .nein .ja .nein = .nein ∧
    befugnisAntritt579 .nein .nein .ja = .nein ∧ befugnisAntritt579 .ja .nein .nein = .nein ∧
    ruecktrittVorAntritt .nein = .ja ∧ ruecktrittVorAntritt .ja = .nein ∧
    fautfrachtHaelfte 100001 .einfach = (50000, 50001) ∧
    reiseAlsAngetreten .nein .ja .nein .nein = .ja ∧ reiseAlsAngetreten .nein .nein .ja .ja = .ja ∧
    reiseAlsAngetreten .nein .nein .ja .nein = .nein ∧ reiseAlsAngetreten .nein .nein .nein .offen = .nein ∧
    reiseAlsAngetreten .nein .nein .ja .offen = .offen ∧
    kostenEinUndWiederausladung .ja .ja = .befrachter ∧ kostenEinUndWiederausladung .ja .offen = .offen ∧
    liegegeldTageWiederausladung 5 2 = 3 ∧ liegegeldWiederausladung 5 2 (some 100) = some 300 ∧
    liegegeldWiederausladung 5 2 none = none ∧
    beschleunigungGeboten .ja = .ja ∧ duldungspflicht .ja .ja = .ja ∧
    anspruchNachWartezeit 300 500 = 500 ∧ anspruchNachWartezeit 500 300 = 500 ∧
    ruecktrittNachAntritt .ja .ja .ja .ja = .ja ∧ ruecktrittNachAntritt .ja .nein .ja .ja = .nein ∧
    ruecktrittNachAntritt .ja .ja .ja .offen = .offen ∧
    ersatzBeiWiederausladung 700 300 = 1000 ∧ pflichtReiseaenderung .ja = .nein ∧ pflichtReiseaenderung .nein = .offen := by
  decide +kernel

end AustrianLawLean.UGB.WartezeitRuecktrittFautfracht

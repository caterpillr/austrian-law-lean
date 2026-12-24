import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.SchifferEntlassungHeuer
import AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz

/-!
# Seehandel: Umladung, Verdeckladung, Ladezeit und Überliegezeit (§§ 565 bis 570 UGB)

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 565 (`NOR12022099`), § 566 (`NOR12022100`), § 567 (`NOR12022101`), § 568 (`NOR12022102`), § 569 (`NOR12022103`), § 570 (`NOR12022104`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘, im Anschluss an die Pflichten bei Angaben und gefährlichen Gütern (§§ 562 bis 564c); Inkrafttreten laut RIS: 1. 3. 1939. **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung (RIS, 17. 12. 2026):** Der RIS-Text der §§ 565 bis 570 trägt keinen Aufhebungsvermerk; **§ 566 Abs 2 trägt den Vermerk ‚derogiert, zur Gesetzgebung ist nur der Bundesgesetzgeber zuständig (Art. 10 Abs. 1 Z 6 und 9 B-VG)‘** (RIS-Anmerkung ‚Beachte‘). Zur Geltung des Fünften Buches insgesamt gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10, §§ 474 bis 480) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen), kein authentischer Text. Das Modell rechnet nach dem RIS-Text, auch bei § 566 Abs 2 (dort mit dem Vermerk). Modelliert ist, wann der Verfrachter nicht umladen darf und wofür er bei Verstoß verantwortlich ist (§ 565), wann Güter nicht auf das Verdeck oder an die Schiffsseiten verladen werden dürfen (§ 566), die Anzeige der Ladebereitschaft, der Beginn der Ladezeit, die Überliegezeit und das Liegegeld (§ 567), woher die Dauer der Ladezeit und der Überliegezeit kommt (§ 568), wann die Überliegezeit beginnt (§ 569) und wie lange der Verfrachter warten muss (§ 570). Wo der Text schweigt, ist das Ergebnis `offen` oder `none`, nie `nein`; ‚nein‘ steht nur, wo der Text es bestimmt oder eine notwendige Bedingung feststehend fehlt.

Zitate:
* **§ 565 UGB:**
  * § 565 Abs 1 Satz 1: „Der Verfrachter ist nicht befugt, ohne Erlaubnis des Befrachters die Güter in ein anderes Schiff zu verladen.“
  * § 565 Abs 1 Satz 2: „Handelt er dieser Vorschrift zuwider, so ist er für jeden daraus entstehenden Schaden verantwortlich, es sei denn, daß der Schaden auch dann entstanden und dem Befrachter zur Last gefallen sein würde, wenn die Güter nicht in ein anderes Schiff verladen worden wären.“
  * § 565 Abs 2: „Auf Umladungen in ein anderes Schiff, die in Fällen der Not nach dem Antritte der Reise erfolgen, finden die Vorschriften des Abs. 1 keine Anwendung.“
* **§ 566 UGB:**
  * § 566 Abs 1: „Ohne Zustimmung des Abladers dürfen dessen Güter weder auf das Verdeck verladen noch an die Seiten des Schiffes gehängt werden.“
  * § 566 Abs 2: „Die Landesgesetze können bestimmen, daß diese Vorschrift, soweit sie die Beladung des Verdecks betrifft, auf die Küstenschiffahrt keine Anwendung findet.“
* **§ 567 UGB:**
  * § 567 Abs 1: „Bei der Verfrachtung eines Schiffes im ganzen hat der Schiffer, sobald er zur Einnahme der Ladung fertig und bereit ist, dies dem Befrachter anzuzeigen.“
  * § 567 Abs 2: „Mit dem auf die Anzeige folgenden Tage beginnt die Ladezeit.“
  * § 567 Abs 3: „Über die Ladezeit hinaus hat der Verfrachter auf die Abladung noch länger zu warten, wenn es vereinbart ist (Überliegezeit).“
  * § 567 Abs 4 Satz 1: „Für die Ladezeit kann, sofern nicht das Gegenteil bedungen ist, keine besondere Vergütung verlangt werden.“
  * § 567 Abs 4 Satz 2: „Dagegen hat der Befrachter dem Verfrachter für die Überliegezeit eine Vergütung (Liegegeld) zu gewähren.“
* **§ 568 UGB:**
  * § 568 Abs 1 Satz 1: „Ist die Dauer der Ladezeit durch Vertrag nicht festgesetzt, so wird sie durch die örtlichen Verordnungen des Abladungshafens und in deren Ermangelung durch den daselbst bestehenden Ortsgebrauch bestimmt.“
  * § 568 Abs 1 Satz 2: „Besteht auch ein solcher Ortsgebrauch nicht, so gilt als Ladezeit eine den Umständen des Falles angemessene Frist.“
  * § 568 Abs 2: „Ist eine Überliegezeit, nicht aber deren Dauer, durch Vertrag bestimmt, so beträgt die Überliegezeit vierzehn Tage.“
  * § 568 Abs 3: „Enthält der Vertrag nur die Festsetzung eines Liegegeldes, so ist anzunehmen, daß eine Überliegezeit ohne Bestimmung der Dauer vereinbart ist.“
* **§ 569 UGB:**
  * § 569 Abs 1: „Ist die Dauer der Ladezeit oder der Tag, mit welchem die Ladezeit enden soll, durch Vertrag bestimmt, so beginnt die Überliegezeit ohne weiteres mit dem Ablaufe der Ladezeit.“
  * § 569 Abs 2 Satz 1: „In Ermangelung einer solchen vertragsmäßigen Bestimmung beginnt die Überliegezeit erst, nachdem der Verfrachter dem Befrachter erklärt hat, daß die Ladezeit abgelaufen sei.“
  * § 569 Abs 2 Satz 2: „Der Verfrachter kann schon innerhalb der Ladezeit dem Befrachter erklären, an welchem Tage er die Ladezeit für abgelaufen halte.“
  * § 569 Abs 2 Satz 3: „In diesem Falle ist zum Ablaufe der Ladezeit und zum Beginne der Überliegezeit eine neue Erklärung des Verfrachters nicht erforderlich.“
* **§ 570 UGB:**
  * § 570 Abs 1 Satz 1: „Nach dem Ablaufe der Ladezeit oder, wenn eine Überliegezeit vereinbart ist, nach dem Ablaufe der Überliegezeit ist der Verfrachter nicht verpflichtet, auf die Abladung noch länger zu warten.“
  * § 570 Abs 1 Satz 2: „Er muß jedoch seinen Willen, nicht länger zu warten, spätestens drei Tage vor dem Ablaufe der Ladezeit oder der Überliegezeit dem Befrachter erklären.“
  * § 570 Abs 2: „Ist dies nicht geschehen, so läuft die Ladezeit oder Überliegezeit nicht eher ab, als bis die Erklärung nachgeholt ist und seit dem Tage der Abgabe der Erklärung drei Tage verstrichen sind.“
  * § 570 Abs 3: „Die in den Abs. 1, 2 erwähnten drei Tage werden in allen Fällen als ununterbrochen fortlaufende Tage nach dem Kalender gezählt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 565, § 566, § 567, § 568, § 569 und § 570 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §565“ bis „UGB §570“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 565 Abs 1 Satz 2 sagt ‚es sei denn, daß der Schaden auch dann entstanden und dem Befrachter zur Last gefallen sein würde‘: Das Modell fasst beide Teile zu einer einzigen Wertung zusammen (der Schaden wäre auch ohne Umladung entstanden und dem Befrachter zur Last gefallen). Wer das beweisen muss, sagt der Text nicht; das Modell nimmt die Wertung als Eingabe.
* § 565 Abs 2 spricht von ‚Fällen der Not nach dem Antritte der Reise‘. Ob die Not auch unterhalb der Schwelle einer Gefahr für Schiff oder Ladung vorliegen kann, sagt der Text nicht; die Not ist eine Wertung der Eingabe.
* § 566 Abs 2 ist nach dem RIS-Vermerk derogiert. Das Modell führt die Möglichkeit der Landesgesetze (Nichtanwendung auf das Verdeck bei der Küstenschifffahrt) als Eingabe (Küstenausnahme von `verbotNach566`) mit der Voreinstellung ‚offen‘; ob es ein solches Landesgesetz gibt, sagt der Text nicht und ist nicht abgefragt. **Folge der Voreinstellung:** Ohne Angabe zur Küstenausnahme bleibt das Verdeckverbot `offen`, auch bei feststehend fehlender Zustimmung, obwohl Abs 1 es ausspricht und Abs 2 laut RIS-Vermerk derogiert ist; wer Abs 1 allein anwenden will (keine Küstenausnahme), übergibt `.nein` (Beispiel in `zeit_beispiele`). Das Modell nimmt die Derogation nicht vorweg, es rechnet nach dem RIS-Text.
* § 567 Abs 2 sagt ‚mit dem auf die Anzeige folgenden Tage beginnt die Ladezeit‘. **Lesart des Modells:** Der Folgetag ist der erste Tag der Ladezeit und zählt mit (Ende = Beginntag + Dauer − 1; `ladezeitEnde`); sechs Tage ab Anzeige am 14. 12. 2026 enden also am 20. 12. (Beispiel `zeit_beispiele`, dort auch ein Tag Dauer: Ende am Beginntag selbst). Eine zweite Zählweise, bei der der Beginntag nicht mitzählt (Ende = Beginntag + Dauer), hat im Wortlaut keine Stütze, denn der Text lässt die Ladezeit mit dem Folgetag selbst beginnen, nicht erst mit dem Tag danach; sie führt das Modell deshalb nicht. Literatur oder Handelsbrauch zu einer abweichenden Zählung sind nicht gelesen. Wer sie für richtig hält, erhöht die Dauer um einen Tag.
* Ob das Ende der Ladezeit oder Überliegezeit, wenn es auf einen Samstag, Sonntag oder Feiertag fällt, auf den nächsten Werktag rückt, sagen die §§ 567 bis 570 nicht; für das Zivilrecht kommt Art 5 EuFrÜb in Betracht (Voreinstellung `Regel.zivilrecht`, mit offener Wertung zum Karfreitag). **Offene Lesart:** Das Modell rechnet ohne Verschiebung (frühestes Ende) und mit ihr (spätestes Ende) und gibt dazwischen `offen` (`anspruchBisAblauf`). Dafür, dass ein Ende ohne Verschiebung auf einen freien Tag fallen kann, spricht § 573 Abs 1 UGB (Modul zum Liegegeld und zur Berechnung der Ladezeit): ‚Bei der Berechnung der Lade- und Überliegezeit werden die Tage in ununterbrochen fortlaufender Reihenfolge gezählt; insbesondere kommen in Ansatz die Sonntage und die Feiertage‘. Der Text regelt aber das Zählen der Tage, nicht das Ende der Frist, und sagt nicht, dass eine Verschiebung nach Art 5 EuFrÜb ausgeschlossen ist; auch § 570 Abs 3 (‚in allen Fällen als ununterbrochen fortlaufende Tage nach dem Kalender‘) betrifft nur die drei Tage der Erklärung. Ob § 573 Abs 1 die Verschiebung ausschließt, ist Auslegung; das Modell entscheidet sie nicht und bleibt bei `offen`.
* § 569 Abs 2 sagt ‚nachdem der Verfrachter dem Befrachter erklärt hat‘ und ‚an welchem Tage er die Ladezeit für abgelaufen halte‘. Ob die Überliegezeit noch am Tag der Erklärung (bzw. am erklärten Tag) oder erst am Tag danach beginnt, sagt der Text nicht: Das Modell gibt am maßgeblichen Tag selbst `offen`, davor `nein`, danach (bei abgelaufener Ladezeit) `ja`. Der maßgebliche Tag ist bei Satz 1 der Tag der Erklärung und bei Satz 2 der erklärte Tag.
* § 570 Abs 1 Satz 2 und Abs 2 rechnen drei Tage ‚vor dem Ablaufe‘ (rückwärts) und ‚seit dem Tage der Abgabe‘ (vorwärts); Abs 3 sagt, es seien ununterbrochen fortlaufende Kalendertage. Die Rückwärtsrechnung ist eine zurückberechnete Frist: Art 5 EuFrÜb gilt nicht (Art 1 Abs 1 letzter Satz), und für rückzurechnende materiellrechtliche Fristen gelten die §§ 902 bis 904 ABGB. Fällt der letzte Tag der Erklärung (drei Tage vor dem rechnerischen Ende) auf einen Sonntag oder Feiertag, ist offen (10 ObS 90/20p), ob der freie Tag nichts ändert oder der **vorangehende** Werktag gilt (auf einen Samstag fallend bleibt er, beide Lesarten stimmen dort überein, `Grundlagen.Fristende` Annahme 8); der **nächste** Werktag ist keine Lesart (eine später zugehende Erklärung wäre jedenfalls zu spät). Das Modell rechnet beide Enden (`Fristfunktion.rueckwaerts`) und gibt dazwischen `offen` (`erklaerungRechtzeitig`); das Ende der Wartezeit selbst wird dabei nicht verschoben. Ob der Tag der Abgabe bei der Vorwärtsrechnung nicht mitzählt, sagt der Text nicht; das Modell zählt den Tag der Abgabe nicht mit (drei volle Tage danach). Dass für rückzurechnende materiellrechtliche Fristen des Privatrechts die §§ 902 bis 904 ABGB gelten, sagt RS0116194.

## Befunde

* **Umladung und Verdeck (`umladung_gdw`, `verantwortlich_565_gdw`, `verbot_566_seiten_gdw`, `verbot_566_verdeck_gdw`):** Umladen ohne Erlaubnis ist verboten, sofern keine Not nach Antritt der Reise vorliegt; wer verbotswidrig umlädt, ist für jeden Schaden verantwortlich, außer der Schaden wäre auch sonst entstanden und dem Befrachter zur Last gefallen. Verdeck- und Seitenladung sind ohne Zustimmung des Abladers verboten; bei der Küstenschifffahrt kann ein Landesgesetz das Verdeck ausnehmen.
* **Ladezeit und Überliegezeit (`anzeigepflicht_gdw`, `ladezeitbeginn_tag`, `ladezeitquelle_vorrang`, `ueberliegezeit_vereinbart_gdw`, `ueberliegezeit_tage_gdw`, `verguetung_ladezeit_gdw`, `liegegeld_gdw`):** Anzeige bei Verfrachtung des ganzen Schiffes, Ladezeit ab dem Tag nach der Anzeige, Dauer nach Vertrag vor Verordnung vor Ortsgebrauch vor angemessener Frist, Überliegezeit vierzehn Tage, wenn vereinbart ohne Dauer, auch wenn der Vertrag nur ein Liegegeld festsetzt.
* **Beginn der Überliegezeit und Wartepflicht (`wartepflicht_rechtzeitig`, `wartepflicht_verspaetet`, `erklaerung_rechtzeitig_ja`, `erklaerung_rechtzeitig_nein`):** Bei vertraglich bestimmter Ladezeit beginnt die Überliegezeit mit dem Ablauf, sonst erst nach der Erklärung (ohne jede Erklärung hat sie nicht begonnen); ohne rechtzeitige Erklärung drei Tage vor dem Ablauf läuft die Wartezeit nicht vor dem dritten Tag nach der Erklärung ab, ohne jede Erklärung gar nicht.

**Annahmen:**
* Tatsachen (Vertragsinhalt, Verordnung, Ortsgebrauch, Daten von Anzeige und Erklärung) sind Pflichteingaben ohne Voreinstellung. Unbestimmte Rechtsbegriffe und ungewisse Tatsachen (Erlaubnis, Zustimmung, Not nach Antritt der Reise, Landesgesetz) sind Wertungen; eine Voreinstellung (`.offen`) hat nur die Eingabe zur Küstenausnahme in `verbotNach566`, alle anderen Wertungen sind Pflichteingaben, bei denen der Aufrufer `.offen` übergibt, wo nichts feststeht.
* Daten rechnen nur ab dem 1. 1. 2000 (`Grundlagen.Datum`). Die Dauer von Ladezeit und Überliegezeit ist in Tagen angegeben; eine Dauer von null Tagen gibt kein Ende.
* § 568 Abs 3 ist eine Vermutung (‚ist anzunehmen‘): Das Modell nimmt sie an, solange kein Gegenteil dargetan ist (Eingabe), und gibt sonst `offen`.
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; zur Geltung des Fünften Buches und zum Vermerk bei § 566 Abs 2 siehe den Absatz ‚Geltung‘ im Kopf.

## Nicht modelliert

* Die Höhe der Vergütung für die Überliegezeit (Liegegeld) und die Zählweise einzelner Tage nach den §§ 572 bis 576 UGB (Modul zum Liegegeld und zur Berechnung der Ladezeit, Paket 12), die Form der Erklärungen nach den §§ 569 und 570 (§ 571 UGB, dasselbe Modul), die Rechte nach Ablauf der Wartezeit (Rücktritt, Fautfracht: §§ 577 bis 585 UGB, Module des Pakets 12) und die Rechtsfolgen einer Verletzung der Anzeigepflicht nach § 567 Abs 1 (kein Rechtssatz im Text; Schadenersatz nach allgemeinen Regeln, nicht modelliert).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 565 bis 570 UGB (Seehandel, Frachtgeschäft: Umladung, Verdeckladung, Anzeige der Ladebereitschaft, Ladezeit und Überliegezeit, Wartepflicht des Verfrachters) | `umladung_gdw`, `verantwortlich_565_gdw`, `verbot_566_seiten_gdw`, `verbot_566_verdeck_gdw`, `anzeigepflicht_gdw`, `ladezeitbeginn_tag`, `ladezeitquelle_vorrang`, `ueberliegezeit_vereinbart_gdw`, `ueberliegezeit_tage_gdw`, `verguetung_ladezeit_gdw`, `liegegeld_gdw`, `wartepflicht_rechtzeitig`, `wartepflicht_verspaetet`

namespace AustrianLawLean.UGB.UmladungVerdeckLadezeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion Ende argKalender)
open AustrianLawLean.UGB.Schiffer (nurJa)
open AustrianLawLean.UGB.SchifferEntlassungHeuer (anspruchBisAblauf rechtNachAblauf)
open AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz (Vertragsgegenstand)

/-! ## § 565: Umladung -/

/-- § 565 Abs 1 Satz 1 und Abs 2: Der Verfrachter darf ohne Erlaubnis des Befrachters nicht in ein anderes Schiff umladen, außer bei einer Umladung in Fällen der Not nach dem Antritt der Reise (dann gilt Abs 1 nicht). Das Verbot besteht (`ja`), wenn die Erlaubnis feststehend fehlt und die Not nach Antritt der Reise feststehend fehlt; es besteht nicht (`nein`) bei Erlaubnis oder bei feststehender Not; sonst `offen`.
    @key p565/abs1/satz1, p565/abs2 -/
def umladungVerboten (erlaubnis notNachAntritt : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht erlaubnis) (Wertung.nicht notNachAntritt)

/-- § 565 Abs 1 Satz 2: Wer dem Verbot zuwiderhandelt, ist für jeden daraus entstehenden Schaden verantwortlich, es sei denn, der Schaden wäre auch ohne Umladung entstanden und dem Befrachter zur Last gefallen. Verantwortlich ist er nach dieser Vorschrift (`ja`), wenn das Verbot feststeht und die Ausnahme feststehend fehlt; nicht (`nein`), wenn das Verbot feststeht und die Ausnahme vorliegt; sonst `offen` (auch ohne Verbot, denn dann gilt Satz 2 nicht, und der Text sagt nichts zu anderen Haftungsgründen).
    @key p565/abs1/satz2 -/
def verantwortlichNach565 (erlaubnis notNachAntritt schadenAuchOhneUmladung : Wertung) : Wertung :=
  if umladungVerboten erlaubnis notNachAntritt = .ja then Wertung.nicht schadenAuchOhneUmladung else .offen

/-- **Befund (§ 565 Abs 1 Satz 1, Abs 2):** Das Umladeverbot besteht genau, wenn die Erlaubnis und die Not nach Antritt der Reise feststehend fehlen; es besteht nicht genau, wenn die Erlaubnis oder die Not feststeht. -/
theorem umladung_gdw (e n : Wertung) :
    (umladungVerboten e n = .ja ↔ e = .nein ∧ n = .nein) ∧
    (umladungVerboten e n = .nein ↔ e = .ja ∨ n = .ja) := by
  cases e <;> cases n <;> simp [umladungVerboten, Wertung.und, Wertung.nicht]

/-- **Befund (§ 565 Abs 1 Satz 2):** Verantwortlich ist der Verfrachter genau, wenn das Verbot besteht und die Ausnahme feststehend fehlt; nicht verantwortlich, wenn das Verbot besteht und die Ausnahme feststeht; ohne feststehendes Verbot `offen`, nie `nein`. -/
theorem verantwortlich_565_gdw (e n a : Wertung) :
    (verantwortlichNach565 e n a = .ja ↔ umladungVerboten e n = .ja ∧ a = .nein) ∧
    (verantwortlichNach565 e n a = .nein ↔ umladungVerboten e n = .ja ∧ a = .ja) ∧
    (umladungVerboten e n ≠ .ja → verantwortlichNach565 e n a = .offen) := by
  unfold verantwortlichNach565
  by_cases h : umladungVerboten e n = .ja
  · cases a <;> simp [h, Wertung.nicht]
  · simp [h]

/-! ## § 566: Verdeck und Schiffsseiten -/

/-- Wo Güter verladen werden (§ 566 Abs 1). -/
inductive Ladeort where
  /-- Im Schiff (nicht auf das Verdeck, nicht an die Seiten): § 566 sagt dazu nichts. -/
  | imSchiff
  /-- Auf dem Verdeck. -/
  | verdeck
  /-- An die Seiten des Schiffes gehängt. -/
  | anDenSeiten
  deriving DecidableEq, Repr

/-- § 566: Ohne Zustimmung des Abladers dürfen dessen Güter weder auf das Verdeck verladen noch an die Seiten des Schiffes gehängt werden; die Landesgesetze können die Beladung des Verdecks bei der Küstenschifffahrt ausnehmen. Das Verbot besteht (`ja`), wenn die Zustimmung feststehend fehlt und (beim Verdeck) die Ausnahme der Küstenschifffahrt feststehend nicht eingreift; es besteht nicht (`nein`) beim Verdeck, wenn die Ausnahme eingreift; sonst, auch für die Verladung im Schiff, `offen`. Der Parameter `ausnahmeKueste` ist die Wertung, dass ein Landesgesetz die Verdeckladung bei der Küstenschifffahrt ausnimmt und der Fall darunter fällt; er wirkt nur beim Verdeck (`verbot_566_seiten_gdw`). **Voreinstellung `.offen`:** Ohne Eingabe zur Küstenausnahme bleibt das Verdeckverbot `offen`, auch bei feststehend fehlender Zustimmung, obwohl § 566 Abs 2 laut RIS-Vermerk derogiert ist; wer Abs 1 allein anwenden will, übergibt `.nein` (`verbotNach566 .verdeck .nein .nein = .ja`). Der RIS-Vermerk zu Abs 2 (‚derogiert‘) steht im Kopf.
    @key p566/abs1, p566/abs2 -/
def verbotNach566 (ort : Ladeort) (zustimmung : Wertung) (ausnahmeKueste : Wertung := .offen) : Wertung :=
  match ort with
  | .imSchiff => .offen
  | .anDenSeiten => nurJa (Wertung.nicht zustimmung)
  | .verdeck =>
    if ausnahmeKueste = .ja then .nein
    else nurJa (Wertung.und (Wertung.nicht zustimmung) (Wertung.nicht ausnahmeKueste))

/-- **Befund (§ 566 Abs 1):** An den Schiffsseiten besteht das Verbot genau bei feststehend fehlender Zustimmung; die Ausnahme der Küstenschifffahrt ändert daran nichts. -/
theorem verbot_566_seiten_gdw (z k : Wertung) :
    (verbotNach566 .anDenSeiten z k = .ja ↔ z = .nein) ∧
    verbotNach566 .anDenSeiten z .ja = verbotNach566 .anDenSeiten z .nein ∧ verbotNach566 .anDenSeiten z k ≠ .nein := by
  cases z <;> cases k <;> simp [verbotNach566, nurJa, Wertung.nicht]

/-- **Befund (§ 566 Abs 1, Abs 2):** Auf dem Verdeck besteht das Verbot genau bei fehlender Zustimmung und feststehend fehlender Ausnahme; greift die Ausnahme der Küstenschifffahrt ein, besteht es nicht. -/
theorem verbot_566_verdeck_gdw (z k : Wertung) :
    (verbotNach566 .verdeck z k = .ja ↔ z = .nein ∧ k = .nein) ∧
    (verbotNach566 .verdeck z k = .nein ↔ k = .ja) := by
  cases z <;> cases k <;> simp [verbotNach566, nurJa, Wertung.und, Wertung.nicht]

/-- Entfaltet die Definition (`rfl`): Für die Verladung im Schiff sagt § 566 nichts, das Ergebnis ist `offen`, unabhängig von Zustimmung und Ausnahme. -/
theorem verbot_566_im_schiff_offen (z k : Wertung) : verbotNach566 .imSchiff z k = .offen := rfl

/-! ## § 567: Anzeige, Ladezeit, Überliegezeit, Vergütung -/

/-- § 567 Abs 1: Bei der Verfrachtung eines Schiffes im ganzen hat der Schiffer, sobald er zur Einnahme der Ladung fertig und bereit ist, dies dem Befrachter anzuzeigen: Die Pflicht besteht bei der Verfrachtung des Schiffes im ganzen (`ja`); bei Teil, Raum und Stückgütern sagt der Text nichts (`offen`).
    @key p567/abs1 -/
def anzeigepflicht (g : Vertragsgegenstand) : Wertung :=
  match g with
  | .schiffImGanzen => .ja
  | _ => .offen

/-- **Befund (§ 567 Abs 1):** Die Anzeigepflicht besteht genau bei der Verfrachtung des Schiffes im ganzen; sonst `offen`, nie `nein`. -/
theorem anzeigepflicht_gdw (g : Vertragsgegenstand) :
    (anzeigepflicht g = .ja ↔ g = .schiffImGanzen) ∧ anzeigepflicht g ≠ .nein := by
  cases g <;> simp [anzeigepflicht]

/-- § 567 Abs 2: Mit dem auf die Anzeige folgenden Tage beginnt die Ladezeit.
    @key p567/abs2 -/
def ladezeitBeginn (anzeige : Datum) : Datum := anzeige.folgetag

/-- **Befund (§ 567 Abs 2):** Die Ladezeit beginnt am Tag nach der Anzeige (für gültige Daten ab 2000, auch über Monats- und Jahreswechsel). -/
theorem ladezeitbeginn_tag (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    (ladezeitBeginn d).toTag = d.toTag + 1 :=
  Datum.toTag_folgetag d hd h2000

/-- Wie die Überliegezeit vereinbart ist (§ 567 Abs 3, § 568 Abs 2, 3). -/
inductive Ueberliegezeit where
  /-- Keine Überliegezeit und kein Liegegeld im Vertrag. -/
  | nichtVereinbart
  /-- Eine Überliegezeit mit bestimmter Dauer in Tagen. -/
  | mitDauer (tage : Nat)
  /-- Eine Überliegezeit ohne Bestimmung der Dauer. -/
  | ohneDauer
  /-- Der Vertrag enthält nur die Festsetzung eines Liegegeldes; `gegenteilDargetan` sagt, ob dargetan ist, dass keine Überliegezeit gewollt war. -/
  | nurLiegegeld (gegenteilDargetan : Bool)
  deriving DecidableEq, Repr

/-- § 567 Abs 3 und § 568 Abs 3: Über die Ladezeit hinaus hat der Verfrachter noch länger zu warten, wenn es vereinbart ist (Überliegezeit). Vereinbart ist sie bei Dauer oder ohne Dauer (`ja`) und, als Vermutung, wenn der Vertrag nur ein Liegegeld festsetzt, solange kein Gegenteil dargetan ist (`ja`; sonst `offen`); nicht vereinbart ist sie, wenn der Vertrag weder Überliegezeit noch Liegegeld enthält (`nein`, denn ohne Vereinbarung gibt es nach § 570 Abs 1 Satz 1 keine Pflicht zu längerem Warten).
    @key p567/abs3, p568/abs3 -/
def ueberliegezeitVereinbart (u : Ueberliegezeit) : Wertung :=
  match u with
  | .nichtVereinbart => .nein
  | .mitDauer _ => .ja
  | .ohneDauer => .ja
  | .nurLiegegeld gegenteil => if gegenteil then .offen else .ja

/-- **Befund (§ 567 Abs 3, § 568 Abs 3):** Vereinbart ist die Überliegezeit genau, wenn der Vertrag sie nennt oder nur ein Liegegeld festsetzt, ohne dass das Gegenteil dargetan ist; nicht vereinbart genau, wenn der Vertrag nichts dazu enthält. -/
theorem ueberliegezeit_vereinbart_gdw (u : Ueberliegezeit) :
    (ueberliegezeitVereinbart u = .ja ↔ u ≠ .nichtVereinbart ∧ u ≠ .nurLiegegeld true) ∧
    (ueberliegezeitVereinbart u = .nein ↔ u = .nichtVereinbart) := by
  cases u with
  | nichtVereinbart => simp [ueberliegezeitVereinbart]
  | mitDauer t => simp [ueberliegezeitVereinbart]
  | ohneDauer => simp [ueberliegezeitVereinbart]
  | nurLiegegeld g => cases g <;> simp [ueberliegezeitVereinbart]

/-- § 567 Abs 4 Satz 1: Für die Ladezeit kann, sofern nicht das Gegenteil bedungen ist, keine besondere Vergütung verlangt werden. Ist das Gegenteil feststehend nicht bedungen, so kann keine verlangt werden (`nein`); ist es bedungen, richtet sich der Anspruch nach dem Vertrag (`offen`).
    @key p567/abs4/satz1 -/
def verguetungFuerLadezeit (gegenteilBedungen : Wertung) : Wertung :=
  match gegenteilBedungen with
  | .nein => .nein
  | _ => .offen

/-- **Befund (§ 567 Abs 4 Satz 1):** Eine besondere Vergütung für die Ladezeit ist ausgeschlossen genau, wenn das Gegenteil feststehend nicht bedungen ist; sonst `offen`, nie `ja`. -/
theorem verguetung_ladezeit_gdw (w : Wertung) :
    (verguetungFuerLadezeit w = .nein ↔ w = .nein) ∧ verguetungFuerLadezeit w ≠ .ja := by
  cases w <;> simp [verguetungFuerLadezeit]

/-- § 567 Abs 4 Satz 2: Für die Überliegezeit hat der Befrachter dem Verfrachter eine Vergütung (Liegegeld) zu gewähren: Der Anspruch besteht (`ja`), wenn die Überliegezeit vereinbart ist und die Zeit in die Überliegezeit fällt; sonst `offen` (die Höhe regeln die §§ 568, 572 UGB, nicht dieses Modul).
    @key p567/abs4/satz2 -/
def liegegeldAnspruch (u : Ueberliegezeit) (inUeberliegezeit : Wertung) : Wertung :=
  nurJa (Wertung.und (ueberliegezeitVereinbart u) inUeberliegezeit)

/-- **Befund (§ 567 Abs 4 Satz 2):** Liegegeld gebührt genau, wenn die Überliegezeit vereinbart ist und die Zeit in der Überliegezeit liegt; sonst `offen`, nie `nein`. -/
theorem liegegeld_gdw (u : Ueberliegezeit) (w : Wertung) :
    (liegegeldAnspruch u w = .ja ↔ ueberliegezeitVereinbart u = .ja ∧ w = .ja) ∧ liegegeldAnspruch u w ≠ .nein := by
  cases h : ueberliegezeitVereinbart u <;> cases w <;> simp [liegegeldAnspruch, nurJa, Wertung.und, h]

/-! ## § 568: Dauer von Ladezeit und Überliegezeit -/

/-- Woraus sich die Dauer der Ladezeit ergibt (§ 568 Abs 1), in der Rangfolge des Textes. -/
inductive Ladezeitquelle where
  | vertrag
  | verordnung
  | ortsgebrauch
  | angemesseneFrist
  deriving DecidableEq, Repr

/-- § 568 Abs 1: Ist die Dauer der Ladezeit durch Vertrag nicht festgesetzt, so bestimmen sie die örtlichen Verordnungen des Abladungshafens, in deren Ermangelung der dortige Ortsgebrauch, sonst gilt eine den Umständen angemessene Frist. Die Eingaben sind Tatsachen (Vertrag setzt die Dauer fest, Verordnung besteht, Ortsgebrauch besteht).
    @key p568/abs1/satz1, p568/abs1/satz2 -/
def ladezeitquelle (vertragSetztDauerFest verordnungBesteht ortsgebrauchBesteht : Bool) : Ladezeitquelle :=
  if vertragSetztDauerFest then .vertrag
  else if verordnungBesteht then .verordnung
  else if ortsgebrauchBesteht then .ortsgebrauch
  else .angemesseneFrist

/-- **Befund (§ 568 Abs 1):** Der Vertrag geht der Verordnung vor, diese dem Ortsgebrauch und dieser der angemessenen Frist. -/
theorem ladezeitquelle_vorrang (v o g : Bool) :
    (ladezeitquelle v o g = .vertrag ↔ v = true) ∧
    (ladezeitquelle v o g = .verordnung ↔ v = false ∧ o = true) ∧
    (ladezeitquelle v o g = .ortsgebrauch ↔ v = false ∧ o = false ∧ g = true) ∧
    (ladezeitquelle v o g = .angemesseneFrist ↔ v = false ∧ o = false ∧ g = false) := by
  cases v <;> cases o <;> cases g <;> simp [ladezeitquelle]

/-- § 568 Abs 2 und 3: Ist eine Überliegezeit, nicht aber deren Dauer, durch Vertrag bestimmt, so beträgt sie vierzehn Tage; das gilt auch, wenn der Vertrag nur ein Liegegeld festsetzt (und kein Gegenteil dargetan ist). `some 0` heißt keine Überliegezeit; `none` heißt nicht angegeben (Gegenteil dargetan: Dauer offen).
    @key p568/abs2, p568/abs3 -/
def ueberliegezeitTage (u : Ueberliegezeit) : Option Nat :=
  match u with
  | .nichtVereinbart => some 0
  | .mitDauer t => some t
  | .ohneDauer => some 14
  | .nurLiegegeld gegenteil => if gegenteil then none else some 14

/-- **Befund (§ 568 Abs 2, 3):** Ohne bestimmte Dauer beträgt die Überliegezeit vierzehn Tage, auch beim bloßen Liegegeld; eine bestimmte Dauer geht vor; ohne Überliegezeit sind es null Tage; beim dargetanen Gegenteil ist die Dauer nicht angegeben. -/
theorem ueberliegezeit_tage_gdw (u : Ueberliegezeit) :
    (ueberliegezeitTage u = some 14 ↔ u = .ohneDauer ∨ u = .mitDauer 14 ∨ u = .nurLiegegeld false) ∧
    (∀ t, ueberliegezeitTage (.mitDauer t) = some t) ∧ ueberliegezeitTage .nichtVereinbart = some 0 ∧
    (ueberliegezeitTage u = none ↔ u = .nurLiegegeld true) := by
  refine ⟨?_, fun t => rfl, rfl, ?_⟩
  · cases u with
    | nichtVereinbart => simp [ueberliegezeitTage]
    | mitDauer t => simp [ueberliegezeitTage]
    | ohneDauer => simp [ueberliegezeitTage]
    | nurLiegegeld g => cases g <;> simp [ueberliegezeitTage]
  · cases u with
    | nichtVereinbart => simp [ueberliegezeitTage]
    | mitDauer t => simp [ueberliegezeitTage]
    | ohneDauer => simp [ueberliegezeitTage]
    | nurLiegegeld g => cases g <;> simp [ueberliegezeitTage]

/-! ## Zeitrechnung: Ladezeit, Überliegezeit, Wartezeit (§§ 567, 569, 570) -/

/-- § 567 Abs 2: Der letzte Tag der Ladezeit bei `tage` Tagen, rechnerisch ohne Verschiebung auf einen Werktag: Die Ladezeit beginnt mit dem auf die Anzeige folgenden Tag, der als erster Tag mitzählt (Ende = Beginntag + Dauer − 1). Das ist die Lesart des Modells (Spannungen); `zeit_beispiele` zeigt sie an sechs Tagen und an einem Tag. Bei null Tagen gibt es kein Ende. -/
def ladezeitEnde (anzeige : Datum) (tage : Nat) : Option Datum :=
  if tage = 0 then none
  else some ((ladezeitBeginn anzeige).plusTage (tage - 1))

/-- Ist die Ladezeit (Dauer `tage` ab der Anzeige) am Tag `tag` abgelaufen? Beide Lesarten zur Verschiebung eines Endes auf einem freien Tag (`rechtNachAblauf`: Ende ohne und mit Verschiebung) werden gerechnet; stimmen sie nicht überein, ist es `offen`. Bei null Tagen sagt der Text nichts (`offen`).
    @key p567/abs2 -/
def nachAblaufLadezeit (anzeige : Datum) (tage : Nat) (tag : Datum) : Wertung :=
  match ladezeitEnde anzeige tage with
  | none => .offen
  | some e => rechtNachAblauf e tag

/-- Läuft die Ladezeit am Tag `tag`? `nein` vor ihrem Beginn (dem Tag nach der Anzeige), sonst das Gegenteil des Ablaufs. -/
def ladezeitLaeuft (anzeige : Datum) (tage : Nat) (tag : Datum) : Wertung :=
  if tag.toTag < (ladezeitBeginn anzeige).toTag then .nein else Wertung.nicht (nachAblaufLadezeit anzeige tage tag)

/-- Der letzte Tag der Überliegezeit: `tage` Tage nach dem letzten Tag der Ladezeit (die Überliegezeit beginnt am Tag nach dem Ablauf). -/
def ueberliegezeitEnde (ladezeitEnde : Datum) (tage : Nat) : Datum := ladezeitEnde.plusTage tage

/-- § 569: Hat die Überliegezeit am Tag `tag` begonnen? Bei vertraglicher Bestimmung der Ladezeit (Dauer oder Endtag) beginnt sie ohne weiteres mit dem Ablauf der Ladezeit (`nachLadezeit`, Abs 1). Sonst beginnt sie erst nach der Erklärung des Verfrachters (Abs 2 Satz 1): ohne Erklärung nicht (`nein`); mit dem maßgeblichen Tag `t` der Erklärung (Satz 1: Tag der Erklärung; Satz 2: erklärter Tag, ohne neue Erklärung nach Satz 3) davor `nein`, an `t` selbst `offen`, danach, wenn die Ladezeit abgelaufen ist (`nachLadezeit`), `ja`.
    @key p569/abs1, p569/abs2/satz1, p569/abs2/satz2, p569/abs2/satz3 -/
def ueberliegezeitBegonnen (vertraglich : Bool) (nachLadezeit : Wertung) (massgeblicherTag : Option Datum) (tag : Datum) : Wertung :=
  if vertraglich then nachLadezeit
  else match massgeblicherTag with
    | none => .nein
    | some t =>
      if tag.toTag < t.toTag then .nein
      else if tag.toTag = t.toTag then .offen
      else nachLadezeit

/-- Entfaltet die Definition (`rfl`): Bei vertraglicher Bestimmung beginnt die Überliegezeit ohne weiteres mit dem Ablauf der Ladezeit (§ 569 Abs 1); eine Erklärung ändert daran nichts. -/
theorem ueberliegezeit_beginn_vertraglich (n : Wertung) (t : Option Datum) (tag : Datum) :
    ueberliegezeitBegonnen true n t tag = n := rfl

/-- Entfaltet die Definition (`rfl`): Ohne vertragliche Bestimmung und ohne Erklärung hat die Überliegezeit nicht begonnen (`nein`), auch wenn die Ladezeit abgelaufen ist (§ 569 Abs 2 Satz 1). -/
theorem ueberliegezeit_beginn_ohne_erklaerung (n : Wertung) (tag : Datum) :
    ueberliegezeitBegonnen false n none tag = .nein := rfl

/-- § 570 Abs 1 Satz 2: Das Ende der Frist für die Erklärung des Verfrachters, nicht länger zu warten: drei Tage vor dem Ablauf, **zurückberechnet** (`Fristfunktion.rueckwaerts`, Art 1 Abs 1 letzter Satz EuFrÜb:
    keine Verschiebung nach Art 5). Der letzte Tag ist der rechnerische Tag drei Kalendertage vor dem Ende (Abs 3); fällt er auf einen freien Tag, ist das Ende offen zwischen dem rechnerischen Tag und dem
    vorangehenden Werktag (10 ObS 90/20p), nie der nächste Werktag. -/
def erklaerungEnde (ende : Datum) : Ende :=
  Fristfunktion.rueckwaerts.ende (argKalender .offen) (ende.toTag - 3)

/-- § 570 Abs 1 Satz 2: Der Verfrachter muss seinen Willen, nicht länger zu warten, spätestens drei Tage vor dem Ablauf erklären. Die Erklärung ist rechtzeitig (`ja`), wenn sie spätestens am vorangehenden Werktag
    vor dem letzten rechnerischen Tag (drei Kalendertage vor dem Ende) abgegeben ist, verspätet (`nein`), wenn sie nach diesem Tag abgegeben ist, dazwischen `offen`. Die drei Tage sind Kalendertage (Abs 3).
    @key p570/abs1/satz2, p570/abs3 -/
def erklaerungRechtzeitig (ende erklaerung : Datum) : Wertung :=
  (erklaerungEnde ende).rechtzeitig erklaerung.toTag

/-- **Befund (§ 570 Abs 1 Satz 2):** Eine Erklärung spätestens am vorangehenden Werktag vor dem letzten rechnerischen Tag ist rechtzeitig. -/
theorem erklaerung_rechtzeitig_ja (ende erkl : Datum)
    (h : erkl.toTag ≤ AustrianLawLean.Grundlagen.Fristende.vorangehenderWerktag (argKalender .offen) (ende.toTag - 3)) :
    erklaerungRechtzeitig ende erkl = .ja :=
  AustrianLawLean.Grundlagen.Fristende.rueckwaerts_bis_vorangehendem_werktag _ _ _ h

/-- **Befund (§ 570 Abs 1 Satz 2):** Eine Erklärung nach dem letzten rechnerischen Tag (drei Kalendertage vor dem rechnerischen Ende) ist verspätet; der nächste Werktag nach einem freien Tag rettet sie nicht. -/
theorem erklaerung_rechtzeitig_nein (ende erkl : Datum) (h : ende.toTag - 3 < erkl.toTag) :
    erklaerungRechtzeitig ende erkl = .nein :=
  AustrianLawLean.Grundlagen.Fristende.rueckwaerts_nach_rechnerisch_verspaetet _ _ _ h

/-- § 570 Abs 1 Satz 1 und Abs 2: Nach dem Ablauf der Ladezeit oder (bei vereinbarter Überliegezeit) der Überliegezeit ist der Verfrachter nicht mehr zum Warten verpflichtet; ist die Erklärung nach Satz 2 nicht rechtzeitig abgegeben, so läuft die Zeit nicht eher ab, als bis die Erklärung nachgeholt ist und seit dem Tag der Abgabe drei Tage verstrichen sind. Die Pflicht zu warten besteht am Tag `tag` (`ja`) bis zum Ablauf, ohne jede Erklärung immer, nach dem Ablauf besteht sie nicht mehr (`nein`); wo das Ende offen ist (Verschiebung), `offen`. Ist die Erklärung feststehend verspätet, so liegt das rechnerische Ende vor dem Tag, der drei Tage nach der Abgabe liegt (`erklaerung_verspaetet_ende_vor`), und das spätere Ende ist dieser Tag. Ist die Rechtzeitigkeit der Erklärung offen, so liegt das spätere Ende (drei Tage nach der Abgabe) nicht nach dem rechnerischen Ende (die Abgabe liegt höchstens am letzten rechnerischen Tag, drei Kalendertage davor): Die Lesart ‚verspätet‘ ändert dann nichts Neues, und es gilt das Ergebnis für das rechnerische Ende allein. `ende` ist das rechnerische Ende der letzten Wartezeit (Ladezeit oder Überliegezeit).
    @key p570/abs1/satz1, p570/abs2 -/
def wartepflicht (ende : Datum) (erklaerung : Option Datum) (tag : Datum) : Wertung :=
  match erklaerung with
  | none => .ja
  | some e =>
    match erklaerungRechtzeitig ende e with
    | .ja => anspruchBisAblauf ende tag
    | .nein => anspruchBisAblauf (e.plusTage 3) tag
    | .offen => anspruchBisAblauf ende tag

/-- Entfaltet die Definition (`rfl`): Ohne Erklärung des Verfrachters läuft die Wartezeit nicht ab (§ 570 Abs 2): Die Pflicht zu warten besteht (`ja`), an jedem Tag. -/
theorem wartepflicht_ohne_erklaerung (ende tag : Datum) : wartepflicht ende none tag = .ja := rfl

/-- **Befund (§ 570 Abs 1):** Bei rechtzeitiger Erklärung endet die Wartepflicht mit dem Ablauf der Zeit (bis zum rechnerischen Ende `ja`, später je nach Verschiebung `offen` oder `nein`). -/
theorem wartepflicht_rechtzeitig (ende e tag : Datum) (h : erklaerungRechtzeitig ende e = .ja) :
    wartepflicht ende (some e) tag = anspruchBisAblauf ende tag := by
  simp [wartepflicht, h]

/-- Hilfssatz: Ist die Erklärung feststehend verspätet, so liegt das rechnerische Ende vor dem Tag, der drei Tage nach der Abgabe liegt (die Abgabe liegt nach dem letzten rechnerischen Tag). -/
theorem erklaerung_verspaetet_ende_vor (ende e : Datum) (h : erklaerungRechtzeitig ende e = .nein) :
    ende.toTag < e.toTag + 3 := by
  have h1 := AustrianLawLean.Grundlagen.Fristende.spaet_lt_of_rechtzeitig_nein _ _ h
  rw [erklaerungEnde, AustrianLawLean.Grundlagen.Fristende.rueckwaerts_spaet] at h1
  have h2 : ende.toTag - 3 < e.toTag := h1
  omega

/-- **Befund (§ 570 Abs 2):** Bei verspäteter Erklärung besteht die Wartepflicht jedenfalls noch bis drei Tage nach dem Tag der Abgabe der Erklärung. -/
theorem wartepflicht_verspaetet (ende e tag : Datum) (h : erklaerungRechtzeitig ende e = .nein) (hb : tag.toTag ≤ ende.toTag ∨ tag.toTag ≤ e.toTag + 3) :
    wartepflicht ende (some e) tag = .ja := by
  have h3 : (e.plusTage 3).toTag = e.toTag + 3 := Datum.toTag_plusTage e 3
  have h4 := erklaerung_verspaetet_ende_vor ende e h
  have h5 : tag.toTag ≤ (e.plusTage 3).toTag := by omega
  simp [wartepflicht, h, anspruchBisAblauf, h5]

/-- **Beispiele (§§ 567 bis 570):** Anzeige am Montag, 14. 12. 2026, Ladezeit von sechs Tagen: Mit dem Beginntag (15. 12.) als erstem Tag endet sie rechnerisch am Sonntag, 20. 12.; deshalb läuft sie am 19. 12. (`ja`), ist am 21. 12. in der Schwebe (`offen`: das Ende auf dem Sonntag rückt vielleicht auf Montag, den 21. 12.) und am 22. 12. abgelaufen; vor dem Beginn läuft sie nicht. Bei zwei Tagen endet sie am Mittwoch, 16. 12. (ein Werktag, keine Verschiebung), sodass sie am 17. 12. feststehend nicht mehr läuft (`nein`); bei einem Tag endet sie am Beginntag selbst. Das letzte Ende der Überliegezeit liegt `tage` Tage nach dem Ende der Ladezeit. Der Befund zeigt auch die Erklärung bei Ende am 23. 12. (letzter rechnerischer Tag Sonntag, 20. 12.: bis zum Samstag, 19. 12., `ja`, am 20. `offen`) und am 22. 12. (letzter Tag Samstag, 19. 12.: bleibt der Samstag), die Wartepflicht bei Erklärung am 17. 12. (rechtzeitig) und am 21. 12. bzw. 18. 12. (verspätet) und die Überliegezeit bei fehlender Erklärung. -/
theorem zeit_beispiele :
    ladezeitBeginn ⟨2026, 12, 14⟩ = ⟨2026, 12, 15⟩ ∧
    ladezeitEnde ⟨2026, 12, 14⟩ 6 = some ⟨2026, 12, 20⟩ ∧ ladezeitEnde ⟨2026, 12, 14⟩ 1 = some ⟨2026, 12, 15⟩ ∧
    ladezeitEnde ⟨2026, 12, 14⟩ 0 = none ∧
    ladezeitLaeuft ⟨2026, 12, 14⟩ 6 ⟨2026, 12, 14⟩ = .nein ∧
    ladezeitLaeuft ⟨2026, 12, 14⟩ 6 ⟨2026, 12, 19⟩ = .ja ∧
    ladezeitLaeuft ⟨2026, 12, 14⟩ 6 ⟨2026, 12, 21⟩ = .offen ∧
    ladezeitLaeuft ⟨2026, 12, 14⟩ 6 ⟨2026, 12, 22⟩ = .nein ∧
    ladezeitLaeuft ⟨2026, 12, 14⟩ 0 ⟨2026, 12, 16⟩ = .offen ∧
    ladezeitLaeuft ⟨2026, 12, 14⟩ 2 ⟨2026, 12, 15⟩ = .ja ∧ ladezeitLaeuft ⟨2026, 12, 14⟩ 2 ⟨2026, 12, 16⟩ = .ja ∧
    ladezeitLaeuft ⟨2026, 12, 14⟩ 2 ⟨2026, 12, 17⟩ = .nein ∧ ladezeitLaeuft ⟨2026, 12, 14⟩ 2 ⟨2026, 12, 18⟩ = .nein ∧
    verbotNach566 .verdeck .nein = .offen ∧ verbotNach566 .verdeck .nein .nein = .ja ∧ verbotNach566 .verdeck .nein .ja = .nein ∧
    verbotNach566 .anDenSeiten .nein = .ja ∧ verbotNach566 .anDenSeiten .ja = .offen ∧
    ueberliegezeitEnde ⟨2026, 12, 20⟩ 14 = ⟨2027, 1, 3⟩ ∧
    ueberliegezeitBegonnen false .ja none ⟨2026, 12, 30⟩ = .nein ∧
    ueberliegezeitBegonnen false .ja (some ⟨2026, 12, 20⟩) ⟨2026, 12, 19⟩ = .nein ∧
    ueberliegezeitBegonnen false .ja (some ⟨2026, 12, 20⟩) ⟨2026, 12, 20⟩ = .offen ∧
    ueberliegezeitBegonnen false .ja (some ⟨2026, 12, 20⟩) ⟨2026, 12, 22⟩ = .ja ∧
    ueberliegezeitBegonnen false .nein (some ⟨2026, 12, 20⟩) ⟨2026, 12, 22⟩ = .nein ∧
    ueberliegezeitBegonnen true .nein none ⟨2026, 12, 30⟩ = .nein ∧
    -- Ende Mittwoch, 23. 12.: letzter rechnerischer Tag Sonntag, 20. 12.; vorangehender Werktag Samstag, 19. 12. (der Samstag zählt rückwärts als Werktag)
    erklaerungRechtzeitig ⟨2026, 12, 23⟩ ⟨2026, 12, 17⟩ = .ja ∧
    erklaerungRechtzeitig ⟨2026, 12, 23⟩ ⟨2026, 12, 18⟩ = .ja ∧
    erklaerungRechtzeitig ⟨2026, 12, 23⟩ ⟨2026, 12, 19⟩ = .ja ∧
    -- Ende Dienstag, 22. 12. 2026: letzter rechnerischer Tag Samstag, 19. 12.: beide Lesarten lassen ihn auf dem Samstag
    erklaerungRechtzeitig ⟨2026, 12, 22⟩ ⟨2026, 12, 19⟩ = .ja ∧
    erklaerungRechtzeitig ⟨2026, 12, 22⟩ ⟨2026, 12, 20⟩ = .nein ∧
    erklaerungRechtzeitig ⟨2026, 12, 23⟩ ⟨2026, 12, 20⟩ = .offen ∧
    erklaerungRechtzeitig ⟨2026, 12, 23⟩ ⟨2026, 12, 21⟩ = .nein ∧
    -- Ende Sonntag, 20. 12.: letzter rechnerischer Tag Donnerstag, 17. 12. (Werktag): kein Spielraum
    erklaerungRechtzeitig ⟨2026, 12, 20⟩ ⟨2026, 12, 17⟩ = .ja ∧
    erklaerungRechtzeitig ⟨2026, 12, 20⟩ ⟨2026, 12, 18⟩ = .nein ∧
    wartepflicht ⟨2026, 12, 23⟩ (some ⟨2026, 12, 17⟩) ⟨2026, 12, 23⟩ = .ja ∧
    wartepflicht ⟨2026, 12, 23⟩ (some ⟨2026, 12, 17⟩) ⟨2026, 12, 24⟩ = .nein ∧
    wartepflicht ⟨2026, 12, 23⟩ (some ⟨2026, 12, 21⟩) ⟨2026, 12, 24⟩ = .ja ∧
    wartepflicht ⟨2026, 12, 23⟩ (some ⟨2026, 12, 21⟩) ⟨2026, 12, 25⟩ = .nein ∧
    wartepflicht ⟨2026, 12, 20⟩ (some ⟨2026, 12, 17⟩) ⟨2026, 12, 21⟩ = .offen ∧
    wartepflicht ⟨2026, 12, 20⟩ (some ⟨2026, 12, 17⟩) ⟨2026, 12, 22⟩ = .nein ∧
    wartepflicht ⟨2026, 12, 20⟩ (some ⟨2026, 12, 17⟩) ⟨2026, 12, 20⟩ = .ja ∧
    -- verspätete Erklärung am 18. 12.: die Wartezeit läuft bis drei Tage nach der Abgabe (Montag, 21. 12.)
    wartepflicht ⟨2026, 12, 20⟩ (some ⟨2026, 12, 18⟩) ⟨2026, 12, 21⟩ = .ja ∧
    wartepflicht ⟨2026, 12, 20⟩ (some ⟨2026, 12, 18⟩) ⟨2026, 12, 22⟩ = .nein := by
  decide +kernel

end AustrianLawLean.UGB.UmladungVerdeckLadezeit

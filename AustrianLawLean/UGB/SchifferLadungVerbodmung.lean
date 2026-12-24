import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.SchifferKreditVerkauf
import AustrianLawLean.UGB.SchifferPflichtenReeder

/-!
# Seehandel: Der Schiffer und die Ladung, Verbodmung und Verkauf von Ladungsteilen, Änderung der Reise (§§ 535 bis 542 UGB)

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 535 (`NOR12022066`), § 536 (`NOR12022067`), § 537 (`NOR12022068`), § 538 (`NOR12022069`), § 539 (`NOR12022070`), § 540 (`NOR12022071`), § 541 (`NOR12022072`), § 542 (`NOR12022073`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Schiffer‘ (Inkrafttreten laut RIS: 1. 3. 1939; § 541 am 1. 1. 1940). **Geltung (RIS, 17. 12. 2026):** Der RIS-Text der §§ 535 bis 542 trägt keinen Aufhebungs- und keinen Derogationsvermerk; die Konsolidierung nennt keine spätere Änderung. Die §§ 536, 540 und 541 verweisen auf §§ 632, 680 und 658 (im Fünften Buch, Paket 12 und folgende), § 541 auf § 754 Nr 6; diese Vorschriften sind hier nicht modelliert und nur im Text genannt. Zur Geltung des Fünften Buches insgesamt gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10, §§ 474 bis 480) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w, kein authentischer Text, Vermerke ‚aufgehoben‘ nur bei § 474 und ‚derogiert‘ bei § 521 und § 566 Abs 2. Das Modell rechnet nach dem RIS-Text. Modelliert ist, wie der Schiffer die Interessen der Ladungsbeteiligten wahrzunehmen hat und was er zur Abwendung eines Verlustes tun darf (§ 535), wie er die Reise bei einem Zufall ändern darf (§ 536), unter welchen Voraussetzungen er auf den persönlichen Kredit der Ladungsbeteiligten abschließen, die Ladung verbodmen oder über Ladungsteile verfügen darf (§§ 537 bis 540), wie solche Geschäfte dem Reeder zugerechnet werden und was der Reeder zu ersetzen hat (§ 541) und wann ihre Gültigkeit von Umständen abhängt (§ 542). Wo der Text schweigt, ist das Ergebnis `offen`, nie `nein`; ‚nein‘ steht nur, wo der Text es bestimmt oder eine notwendige Bedingung feststehend fehlt.

Zitate:
* **§ 535 UGB:**
  * § 535 Abs 1: „Im Interesse der Ladungsbeteiligten hat der Schiffer während der Reise zugleich für das Beste der Ladung nach Möglichkeit Sorge zu tragen.“
  * § 535 Abs 2: „Werden zur Abwendung oder Verringerung eines Verlustes besondere Maßregeln erforderlich, so liegt ihm ob, das Interesse der Ladungsbeteiligten als deren Vertreter wahrzunehmen, wenn tunlich ihre Anweisungen einzuholen und, soweit es den Verhältnissen entspricht, zu befolgen, sonst aber nach eigenem Ermessen zu verfahren und überhaupt tunlichst dafür zu sorgen, daß die Ladungsbeteiligten von solchen Vorfällen und den dadurch veranlaßten Maßregeln schleunigst in Kenntnis gesetzt werden.“
  * § 535 Abs 3: „Er ist in solchen Fällen namentlich auch berechtigt, die Ladung ganz oder zu einem Teile zu löschen, äußerstenfalls, wenn ein erheblicher Verlust wegen drohenden Verderbs oder aus sonstigen Gründen anders nicht abzuwenden ist, zu verkaufen oder behufs der Beschaffung der Mittel zu ihrer Erhaltung und Weiterbeförderung zu verbodmen sowie im Falle der Anhaltung oder Aufbringung zu reklamieren oder, wenn sie auf andere Weise seiner Verfügung entzogen ist, ihre Wiedererlangung außergerichtlich und gerichtlich zu betreiben.“
* **§ 536 UGB:**
  * § 536 Abs 1: „Wird die Fortsetzung der Reise in der ursprünglichen Richtung durch einen Zufall verhindert, so ist der Schiffer befugt, die Reise in einer anderen Richtung fortzusetzen oder sie auf kürzere oder längere Zeit einzustellen oder nach dem Abgangshafen zurückzukehren, je nachdem es den Verhältnissen und den möglichst zu berücksichtigenden Anweisungen entspricht.“
  * § 536 Abs 2: „Im Falle der Auflösung des Frachtvertrags hat er nach den Vorschriften des § 632 zu verfahren.“
* **§ 537 UGB:**
  * § 537: „Auf den persönlichen Kredit der Ladungsbeteiligten Geschäfte abzuschließen, ist der Schiffer auch in den Fällen des § 535 nur auf Grund einer ihn hierzu ermächtigenden Vollmacht befugt.“
* **§ 538 UGB:**
  * § 538: „Außer den Fällen des § 535 ist der Schiffer zur Verbodmung der Ladung oder zur Verfügung über Ladungsteile durch Verkauf oder Verwendung nur befugt, soweit es zum Zwecke der Fortsetzung der Reise notwendig ist.“
* **§ 539 UGB:**
  * § 539: „Gründet sich das Bedürfnis auf eine große Haverei und kann der Schiffer ihm durch verschiedene Maßregeln abhelfen, so hat er diejenige Maßregel zu ergreifen, welche für die Beteiligten mit dem geringsten Nachteile verbunden ist.“
* **§ 540 UGB:**
  * § 540 Abs 1: „Liegt der Fall einer großen Haverei nicht vor, so ist der Schiffer zur Verbodmung der Ladung oder zur Verfügung über Ladungsteile durch Verkauf oder Verwendung nur befugt, wenn er dem Bedürfnis auf anderem Wege nicht abhelfen kann oder wenn die Wahl eines anderen Mittels einen unverhältnismäßigen Schaden für den Reeder zur Folge haben würde.“
  * § 540 Abs 2: „Auch in diesen Fällen kann er die Ladung nur zusammen mit dem Schiffe und der Fracht verbodmen (§ 680, Abs. 2).“
  * § 540 Abs 3: „Er hat die Verbodmung vor dem Verkaufe zu wählen, es sei denn, daß die Verbodmung einen unverhältnismäßigen Schaden für den Reeder zur Folge haben würde.“
* **§ 541 UGB:**
  * § 541 Abs 1: „Die Verbodmung der Ladung oder die Verfügung über Ladungsteile durch Verkauf oder Verwendung wird in den Fällen des § 540 als ein für Rechnung des Reeders abgeschlossenes Kreditgeschäft (§ 528, § 754, Nr. 6) angesehen.“
  * § 541 Abs 2 Satz 1: „Auf den Ersatz, den der Reeder zu leisten hat, findet § 658 Anwendung.“
  * § 541 Abs 2 Satz 2: „Übersteigt im Fall der Verfügung über die Güter durch Verkauf der Reinerlös den im § 658 bezeichneten Wert, so tritt an dessen Stelle der Reinerlös.“
* **§ 542 UGB:**
  * § 542: „In Bezug auf die Gültigkeit der in den Fällen der §§ 535, 538 bis 540 von dem Schiffer abgeschlossenen Rechtsgeschäfte finden die Vorschriften des § 528, Abs. 2, Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 535, § 536, § 537, § 538, § 539, § 540, § 541 und § 542 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §535“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 535 Abs 1 sagt ‚nach Möglichkeit‘: Die Pflicht besteht, soweit sie möglich ist; was möglich ist, sagt der Text nicht (Wertung). Der Text sagt auch nicht, ob die Pflicht vor oder nach Abs 2 gilt.
* § 535 Abs 2 ordnet die Vorgehensweise: ‚wenn tunlich ihre Anweisungen einzuholen und, soweit es den Verhältnissen entspricht, zu befolgen, sonst aber nach eigenem Ermessen zu verfahren‘. Ob sich ‚sonst‘ nur auf den Fall bezieht, dass das Einholen nicht tunlich ist, oder auch auf den Fall, dass eine eingeholte Anweisung den Verhältnissen nicht entspricht, sagt der Wortlaut nicht ausdrücklich. Das Modell liest ‚sonst‘ als Gegenstück zu beiden Bedingungen (Lesart); der Satz ‚Vorgehen: beide Lesarten‘ zeigt an Beispielen, wo die Lesart das Ergebnis bestimmt. Wo die Voraussetzungen nicht feststehen, ist das Ergebnis offen. Ob ‚soweit‘ eine teilweise Befolgung bedeutet, sagt der Text nicht und ist nicht modelliert. ‚Tunlichst‘ und ‚schleunigst‘ nennen keine Zahl und keine Frist.
* § 535 Abs 3 nennt Befugnisse ‚namentlich auch‘ in ‚solchen Fällen‘ (den Fällen des Abs 2). Die Befugnis zum Verkauf und zur Verbodmung steht unter der Bedingung ‚äußerstenfalls, wenn ein erheblicher Verlust … anders nicht abzuwenden ist‘: Ist das feststehend nicht der Fall, fehlt die Befugnis (nein); sonst offen. Ob ‚namentlich‘ weitere, ungenannte Befugnisse einschließt, sagt der Text nicht; für andere Maßnahmen ist das Ergebnis offen.
* § 536 Abs 1 sagt ‚je nachdem es den Verhältnissen und den möglichst zu berücksichtigenden Anweisungen entspricht‘; das Modell liest das als notwendige Bedingung der jeweiligen Wahl (entspricht sie feststehend nicht, ist der Schiffer zu ihr nicht befugt). ‚Möglichst zu berücksichtigenden Anweisungen‘ nennt kein Gewicht der Anweisungen gegenüber den Verhältnissen. § 536 Abs 2 verweist auf § 632; dessen Inhalt ist nicht gelesen und hier nicht modelliert: Das Modell zeigt nur, wann der Verweis greift (`verweisAuf632Greift`), nicht, wie nach § 632 zu verfahren ist.
* § 537 sagt, der Schiffer sei auf den persönlichen Kredit der Ladungsbeteiligten ‚nur auf Grund einer … Vollmacht befugt‘; dasselbe gilt nach dem Wortlaut außerhalb des § 535 nicht ausdrücklich (offen).
* § 538 sagt ‚nur befugt, soweit es zum Zwecke der Fortsetzung der Reise notwendig ist‘: Die Befugnis reicht höchstens so weit, wie es notwendig ist; das Modell vergleicht Beträge in Cent als Obergrenze. Der Wortlaut sagt nicht, nach welchem Maß der Umfang gemessen wird (Wert, Menge, Zahl der Ladungsteile): Die Zahl in Cent ist eine Eingabe.
* § 539 spricht von dem geringsten Nachteil ‚für die Beteiligten‘, § 540 Abs 1 und Abs 3 vom Schaden ‚für den Reeder‘, § 534 Abs 4 von dem Nachteil ‚für den Reeder‘. Wer die ‚Beteiligten‘ sind und wie die Nachteile mehrerer Beteiligter zusammenzurechnen sind, sagt der Text nicht: Das Modell vergleicht eine Zahl je Maßregel (Eingabe).
* § 540 Abs 1 sagt ‚nur befugt, wenn‘ (notwendige Bedingung) mit zwei Alternativen. § 540 Abs 2 sagt ‚in diesen Fällen‘ (Fälle des Abs 1); Abs 2 nennt für die Verbodmung der Ladung das ‚nur zusammen mit dem Schiffe und der Fracht‘; eine solche Verbodmung allein der Ladung ist damit feststehend nicht befugt. Abs 3: Die Verbodmung ist vor dem Verkauf zu wählen, ‚es sei denn‘, sie hätte unverhältnismäßigen Schaden zur Folge.
* § 541 Abs 1 sagt, die Verbodmung und die Verfügung ‚werden … als ein für Rechnung des Reeders abgeschlossenes Kreditgeschäft angesehen‘ (Fiktion); der Verweis auf § 754 Nr 6 ist nicht gelesen. § 541 Abs 2 verweist auf § 658, dessen Wert hier eine Eingabe ist (Inhalt von § 658 nicht gelesen).
* § 542 verweist auf § 528 Abs 2; die dort genannten Umstände (wirkliche Verwendung, Zweckmäßigkeit der Wahl, Geld zur Verfügung) werden für die Fälle der §§ 535, 538 bis 540 übernommen; ‚Zweckmäßigkeit der unter mehreren Kreditgeschäften getroffenen Wahl‘ passt dort auf die Wahl zwischen Verbodmung und Verkauf; wie die Wahl bei den Fällen des § 538 zu lesen ist, sagt der Text nicht.

## Befunde

* **Sorge für die Ladung (`sorge_gdw`, `vorgehen_lesart_beispiele`, `benachrichtigung_gdw`):** Während der Reise besteht die Sorge für die Ladung nach Möglichkeit; bei besonderen Maßregeln folgt der Schiffer einer vorhandenen, den Verhältnissen entsprechenden Anweisung, sonst eigenem Ermessen; die Benachrichtigung ist tunlichst und schleunigst vorzunehmen.
* **Befugnisse bei Verlust (`berechtigt_gdw`, `berechtigt_beispiele`):** Löschen darf der Schiffer in den Fällen des Abs 2, Verkaufen und Verbodmen nur äußerstenfalls (feststehend nicht, wenn der Verlust anders abzuwenden ist), Reklamieren nur bei Anhaltung oder Aufbringung, Wiedererlangung nur bei Entziehung.
* **Reise ändern (`weg_gdw`, `weg_beispiele`):** Bei einem Zufall ist jede der drei Wahlen befugt, wenn sie den Verhältnissen und Anweisungen entspricht, sonst nicht.
* **Kredit der Ladungsbeteiligten und Befugnis außerhalb des § 535 (`kredit_ladung_gdw`, `ausserhalb_gdw`):** Ohne ermächtigende Vollmacht keine Befugnis; außerhalb des § 535 nur, soweit zur Fortsetzung der Reise notwendig, und höchstens im notwendigen Umfang.
* **Maßregel und Verbodmung (`haverei_massregel_gdw`, `verbodmung_gdw`, `verbodmung_mit_schiff_gdw`, `vorrang_gdw`):** Bei großer Haverei die Maßregel mit dem feststehend geringsten Nachteil; sonst nur, wenn kein anderer Weg offensteht oder ein anderes Mittel unverhältnismäßigen Schaden bedeutet; die Ladung nur zusammen mit Schiff und Fracht; die Verbodmung vor dem Verkauf, außer bei unverhältnismäßigem Schaden.
* **Zurechnung und Ersatz (`kreditgeschaeft_gdw`, `ersatzwert_gdw`, `ersatzwert_beispiele`, `gueltigkeit_542_beispiele`):** In den Fällen des § 540 gilt das Geschäft als Kreditgeschäft für Rechnung des Reeders; der Ersatz richtet sich nach dem Wert (§ 658), bei Verkauf tritt ein höherer Reinerlös an dessen Stelle; die Gültigkeit hängt in den Fällen der §§ 535, 538 bis 540 von den Umständen des § 528 Abs 2 nicht ab, wenn der Dritte gutgläubig ist.

**Annahmen:**
* Beträge in ganzen Cent; Nachteile als Zahl eingegeben. Tatsachen (Fälle, Anhaltung, Entziehung, Verfügung durch Verkauf) sind Pflichteingaben; unbestimmte Rechtsbegriffe (tunlich, Möglichkeit, erheblich, Verhältnisse, Zufall, unverhältnismäßig, Vollmacht) sind Wertungen mit Voreinstellung ‚offen‘.
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; zur Geltung des Fünften Buches siehe den Absatz ‚Geltung‘ im Kopf (formell geltend, selten angewendet).

## Nicht modelliert

* Der Inhalt des § 632 (Auflösung des Frachtvertrags; § 536 Abs 2 ist nur als Verweis erfasst), des § 658 (Wert und Ersatz) und des § 680 Abs 2 (Verbodmung), die Rechtsfolgen der Verbodmung, die Begriffe der großen Haverei und der Ladungsbeteiligten im Einzelnen und die Haftung des Schiffers bei Überschreiten seiner Befugnisse (siehe das Modul zur Sorgfalt und Haftung des Schiffers, Paket 10).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 535 bis 542 UGB (Seehandel: Sorge für die Ladung, Vorgehen bei besonderen Maßregeln, Löschen, Verkaufen, Verbodmen und Reklamieren, Änderung der Reise, Verbodmung außerhalb des § 535, geringster Nachteil, Kreditgeschäft für Rechnung des Reeders, Ersatzwert) | `sorge_gdw`, `vorgehen_lesart_beispiele`, `berechtigt_gdw`, `weg_gdw`, `kredit_ladung_gdw`, `ausserhalb_gdw`, `haverei_massregel_gdw`, `verbodmung_gdw`, `verbodmung_mit_schiff_gdw`, `vorrang_gdw`, `kreditgeschaeft_gdw`, `ersatzwert_gdw`

namespace AustrianLawLean.UGB.SchifferLadungVerbodmung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Schiffer (nurJa)
open AustrianLawLean.UGB.SchifferKreditVerkauf (Umstand befugtImUmfang gueltigkeitHaengtAb)
open AustrianLawLean.UGB.SchifferPflichtenReeder (massregelMitGeringstemNachteil)

/-! ## § 535 Abs 1: Sorge für die Ladung -/

/-- § 535 Abs 1: Im Interesse der Ladungsbeteiligten hat der Schiffer während der Reise zugleich für das Beste der Ladung nach Möglichkeit Sorge zu tragen: Während der Reise besteht die Pflicht, soweit sie möglich ist (`ja`); ist es feststehend nicht möglich, entfällt sie (`nein`); außerhalb der Reise sagt Abs 1 nichts (`offen`).
    @key p535/abs1 -/
def sorgeFuerLadungGeboten (waehrendDerReise : Bool) (nachMoeglichkeit : Wertung := .offen) : Wertung :=
  if waehrendDerReise then nachMoeglichkeit else .offen

/-- **Befund (§ 535 Abs 1):** Die Sorge ist während der Reise geboten genau dann, wenn sie möglich ist; sie entfällt genau dann, wenn sie feststehend nicht möglich ist. -/
theorem sorge_gdw (r : Bool) (m : Wertung) :
    (sorgeFuerLadungGeboten r m = .ja ↔ r = true ∧ m = .ja) ∧ (sorgeFuerLadungGeboten r m = .nein ↔ r = true ∧ m = .nein) := by
  cases r <;> cases m <;> simp [sorgeFuerLadungGeboten]

/-! ## § 535 Abs 2: Vorgehen bei besonderen Maßregeln -/

/-- Wie der Schiffer bei besonderen Maßregeln vorgeht. -/
inductive Vorgehen where
  /-- Die Anweisung der Ladungsbeteiligten befolgen. -/
  | anweisungBefolgen
  /-- Nach eigenem Ermessen verfahren. -/
  | eigenesErmessen
  /-- Der Text bestimmt das Vorgehen nicht oder die Voraussetzungen stehen nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- § 535 Abs 2 (Vorgehen): Sind zur Abwendung oder Verringerung eines Verlustes besondere Maßregeln erforderlich, hat der Schiffer, wenn tunlich, Anweisungen einzuholen und, soweit es den Verhältnissen entspricht, zu befolgen, sonst nach eigenem Ermessen zu verfahren. Lesart: ‚sonst‘ gilt für beide Fälle (Einholen nicht tunlich; vorhandene Anweisung entspricht den Verhältnissen nicht). Steht eine Voraussetzung nicht fest, oder ist keine Anweisung vorhanden, obwohl das Einholen tunlich ist, ist das Vorgehen `offen`.
    @key p535/abs2 -/
def vorgehen (besondereMassregelErforderlich : Bool) (einholenTunlich : Wertung) (anweisungVorhanden : Bool)
    (entsprichtDenVerhaeltnissen : Wertung := .offen) : Vorgehen :=
  if besondereMassregelErforderlich then
    match einholenTunlich with
    | .nein => .eigenesErmessen
    | .offen => .offen
    | .ja =>
      if anweisungVorhanden then
        match entsprichtDenVerhaeltnissen with
        | .ja => .anweisungBefolgen
        | .nein => .eigenesErmessen
        | .offen => .offen
      else .offen
  else .offen

/-- **Befund (§ 535 Abs 2):** Befolgt wird die Anweisung genau dann, wenn besondere Maßregeln erforderlich sind, das Einholen tunlich war, eine Anweisung vorliegt und sie den Verhältnissen entspricht; eigenes Ermessen genau dann, wenn das Einholen nicht tunlich ist oder die vorhandene Anweisung den Verhältnissen nicht entspricht. -/
theorem vorgehen_gdw (e : Bool) (t : Wertung) (a : Bool) (v : Wertung) :
    (vorgehen e t a v = .anweisungBefolgen ↔ e = true ∧ t = .ja ∧ a = true ∧ v = .ja) ∧
    (vorgehen e t a v = .eigenesErmessen ↔ e = true ∧ (t = .nein ∨ (t = .ja ∧ a = true ∧ v = .nein))) := by
  cases e <;> cases t <;> cases a <;> cases v <;> simp [vorgehen]

/-- Beispiele zur Lesart: Entspricht die Anweisung den Verhältnissen nicht (zweite Lesart des ‚sonst‘), verfährt der Schiffer nach Ermessen; wäre ‚sonst‘ nur auf das nicht tunliche Einholen bezogen (erste Lesart), wäre dieser Fall offen. Das Modell nimmt die zweite; die beiden Lesarten unterscheiden sich allein in diesem Fall. -/
theorem vorgehen_lesart_beispiele :
    vorgehen true .nein false = .eigenesErmessen ∧ vorgehen true .nein true .ja = .eigenesErmessen ∧
    vorgehen true .ja true .ja = .anweisungBefolgen ∧ vorgehen true .ja true .nein = .eigenesErmessen ∧
    vorgehen true .ja false .ja = .offen ∧ vorgehen true .ja true = .offen ∧ vorgehen true .offen true .ja = .offen ∧
    vorgehen false .nein false = .offen ∧ vorgehen false .ja true .ja = .offen := by decide

/-- § 535 Abs 2 (Benachrichtigung): Der Schiffer hat überhaupt tunlichst dafür zu sorgen, dass die Ladungsbeteiligten von solchen Vorfällen und den dadurch veranlassten Maßregeln schleunigst in Kenntnis gesetzt werden: Sind besondere Maßregeln erforderlich, besteht die Pflicht, soweit tunlich (`ja`); ist es feststehend nicht tunlich, entfällt sie (`nein`); sonst `offen`.
    @key p535/abs2 -/
def benachrichtigungGeboten (besondereMassregelErforderlich : Bool) (tunlich : Wertung := .offen) : Wertung :=
  if besondereMassregelErforderlich then tunlich else .offen

/-- **Befund (§ 535 Abs 2):** Die Benachrichtigung ist geboten genau dann, wenn besondere Maßregeln erforderlich sind und sie tunlich ist. -/
theorem benachrichtigung_gdw (e : Bool) (t : Wertung) :
    (benachrichtigungGeboten e t = .ja ↔ e = true ∧ t = .ja) ∧ (benachrichtigungGeboten e t = .nein ↔ e = true ∧ t = .nein) := by
  cases e <;> cases t <;> simp [benachrichtigungGeboten]

/-! ## § 535 Abs 3: Befugnisse zur Abwendung eines Verlustes -/

/-- Eine Maßnahme des Schiffers an der Ladung. -/
inductive Massnahme where
  /-- Die Ladung ganz oder zu einem Teile löschen. -/
  | loeschen
  /-- Die Ladung verkaufen. -/
  | verkaufen
  /-- Die Ladung verbodmen, um Mittel zu ihrer Erhaltung und Weiterbeförderung zu beschaffen. -/
  | verbodmen
  /-- Im Falle der Anhaltung oder Aufbringung reklamieren. -/
  | reklamieren
  /-- Die Wiedererlangung außergerichtlich und gerichtlich betreiben. -/
  | wiedererlangungBetreiben
  /-- Jede andere Maßnahme: § 535 Abs 3 nennt sie nicht. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Lage, in der der Schiffer nach § 535 Abs 3 handelt. -/
structure Notlage where
  /-- Sind zur Abwendung oder Verringerung eines Verlustes besondere Maßregeln erforderlich (die ‚solchen Fälle‘ des Abs 2)? -/
  besondereMassregelErforderlich : Bool
  /-- Wurde die Ladung angehalten oder aufgebracht? -/
  angehaltenOderAufgebracht : Bool
  /-- Ist die Ladung auf andere Weise der Verfügung des Schiffers entzogen? -/
  derVerfuegungEntzogen : Bool
  /-- Ist ein erheblicher Verlust wegen drohenden Verderbs oder aus sonstigen Gründen anders nicht abzuwenden (Wertung)? -/
  erheblicherVerlustAndersNichtAbzuwenden : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 535 Abs 3: In den Fällen des Abs 2 ist der Schiffer namentlich auch berechtigt, die Ladung zu löschen (`ja`), äußerstenfalls, wenn ein erheblicher Verlust anders nicht abzuwenden ist, zu verkaufen oder zu verbodmen (`ja`, wenn der Verlust anders nicht abzuwenden ist; `nein`, wenn feststehend abzuwenden ist; sonst `offen`), im Falle der Anhaltung oder Aufbringung zu reklamieren (`ja`) und, wenn die Ladung seiner Verfügung entzogen ist, ihre Wiedererlangung zu betreiben (`ja`); sonst und für andere Maßnahmen `offen`.
    @key p535/abs3 -/
def berechtigtNach535 (m : Massnahme) (l : Notlage) : Wertung :=
  if l.besondereMassregelErforderlich then
    match m with
    | .loeschen => .ja
    | .verkaufen | .verbodmen => l.erheblicherVerlustAndersNichtAbzuwenden
    | .reklamieren => if l.angehaltenOderAufgebracht then .ja else .offen
    | .wiedererlangungBetreiben => if l.derVerfuegungEntzogen then .ja else .offen
    | .andere => .offen
  else .offen

/-- **Befund (§ 535 Abs 3):** Berechtigt feststehend genau dann, wenn besondere Maßregeln erforderlich sind und: für das Löschen ohne weiteres, für Verkauf und Verbodmung nur äußerstenfalls, für das Reklamieren bei Anhaltung oder Aufbringung, für die Wiedererlangung bei Entziehung; nicht berechtigt (`nein`) nur für Verkauf und Verbodmung, wenn der Verlust feststehend anders abzuwenden ist. -/
theorem berechtigt_gdw (m : Massnahme) (l : Notlage) :
    (berechtigtNach535 m l = .ja ↔
      l.besondereMassregelErforderlich = true ∧
        (m = .loeschen ∨ ((m = .verkaufen ∨ m = .verbodmen) ∧ l.erheblicherVerlustAndersNichtAbzuwenden = .ja) ∨
          (m = .reklamieren ∧ l.angehaltenOderAufgebracht = true) ∨ (m = .wiedererlangungBetreiben ∧ l.derVerfuegungEntzogen = true))) ∧
    (berechtigtNach535 m l = .nein ↔
      l.besondereMassregelErforderlich = true ∧ (m = .verkaufen ∨ m = .verbodmen) ∧ l.erheblicherVerlustAndersNichtAbzuwenden = .nein) := by
  obtain ⟨a, b, c, d⟩ := l
  cases m <;> cases a <;> cases b <;> cases c <;> cases d <;> simp [berechtigtNach535]

/-- Beispiel: Verderb droht; die Ladung wurde nicht angehalten und ist nicht entzogen. -/
def beispielNotlage : Notlage :=
  { besondereMassregelErforderlich := true, angehaltenOderAufgebracht := false, derVerfuegungEntzogen := false,
    erheblicherVerlustAndersNichtAbzuwenden := .ja }

theorem berechtigt_beispiele :
    berechtigtNach535 .loeschen beispielNotlage = .ja ∧ berechtigtNach535 .verkaufen beispielNotlage = .ja ∧
    berechtigtNach535 .verbodmen beispielNotlage = .ja ∧
    berechtigtNach535 .verkaufen { beispielNotlage with erheblicherVerlustAndersNichtAbzuwenden := .nein } = .nein ∧
    berechtigtNach535 .verbodmen { beispielNotlage with erheblicherVerlustAndersNichtAbzuwenden := .offen } = .offen ∧
    berechtigtNach535 .loeschen { beispielNotlage with erheblicherVerlustAndersNichtAbzuwenden := .nein } = .ja ∧
    berechtigtNach535 .reklamieren beispielNotlage = .offen ∧ berechtigtNach535 .reklamieren { beispielNotlage with angehaltenOderAufgebracht := true } = .ja ∧
    berechtigtNach535 .wiedererlangungBetreiben beispielNotlage = .offen ∧
    berechtigtNach535 .wiedererlangungBetreiben { beispielNotlage with derVerfuegungEntzogen := true } = .ja ∧
    berechtigtNach535 .andere beispielNotlage = .offen ∧
    berechtigtNach535 .loeschen { beispielNotlage with besondereMassregelErforderlich := false } = .offen ∧
    berechtigtNach535 .reklamieren { beispielNotlage with besondereMassregelErforderlich := false, angehaltenOderAufgebracht := true } = .offen := by decide

/-! ## § 536: Änderung der Reise bei einem Zufall -/

/-- Die Wahl des Schiffers, wenn die Reise nicht fortgesetzt werden kann. -/
inductive Weg where
  | andereRichtungFortsetzen
  | aufZeitEinstellen
  | zumAbgangshafenZurueckkehren
  /-- Jede andere Wahl: § 536 Abs 1 nennt sie nicht. -/
  | andere
  deriving DecidableEq, Repr

/-- § 536 Abs 1: Wird die Fortsetzung der Reise in der ursprünglichen Richtung durch einen Zufall verhindert, so ist der Schiffer befugt, die Reise in anderer Richtung fortzusetzen, sie auf kürzere oder längere Zeit einzustellen oder nach dem Abgangshafen zurückzukehren, je nachdem es den Verhältnissen und den möglichst zu berücksichtigenden Anweisungen entspricht (Lesart: eine notwendige Bedingung der jeweiligen Wahl): Bei Zufall und entsprechender Wahl `ja`; bei feststehend nicht entsprechender Wahl `nein`; sonst und für andere Wahlen `offen`.
    @key p536/abs1 -/
def wegBefugt (w : Weg) (fortsetzungDurchZufallVerhindert : Bool) (entsprichtVerhaeltnissenUndAnweisungen : Wertung := .offen) : Wertung :=
  match w with
  | .andere => .offen
  | _ => if fortsetzungDurchZufallVerhindert then entsprichtVerhaeltnissenUndAnweisungen else .offen

/-- **Befund (§ 536 Abs 1):** Befugt feststehend genau dann, wenn eine der drei Wahlen bei verhindertem Zufall den Verhältnissen und Anweisungen entspricht; nicht befugt genau dann, wenn sie ihnen feststehend nicht entspricht. -/
theorem weg_gdw (w : Weg) (z : Bool) (e : Wertung) :
    (wegBefugt w z e = .ja ↔ w ≠ .andere ∧ z = true ∧ e = .ja) ∧ (wegBefugt w z e = .nein ↔ w ≠ .andere ∧ z = true ∧ e = .nein) := by
  cases w <;> cases z <;> cases e <;> simp [wegBefugt]

/-- § 536 Abs 2 (reine Verweisnorm): Im Falle der Auflösung des Frachtvertrags hat der Schiffer nach den Vorschriften des § 632 zu verfahren. Das Ergebnis sagt nur, **ob der Verweis greift** (`ja`: der Frachtvertrag ist aufgelöst, § 632 ist anzuwenden); es sagt nichts über das Verfahren selbst. Die Voraussetzungen und Rechtsfolgen des § 632 sind nicht gelesen und hier nicht modelliert (Folgepaket); ohne Auflösung sagt Abs 2 nichts (`offen`).
    @key p536/abs2 -/
def verweisAuf632Greift (frachtvertragAufgeloest : Bool) : Wertung := if frachtvertragAufgeloest then .ja else .offen

theorem weg_beispiele :
    wegBefugt .andereRichtungFortsetzen true .ja = .ja ∧ wegBefugt .aufZeitEinstellen true .ja = .ja ∧
    wegBefugt .zumAbgangshafenZurueckkehren true .ja = .ja ∧ wegBefugt .aufZeitEinstellen true .nein = .nein ∧
    wegBefugt .aufZeitEinstellen true .offen = .offen ∧ wegBefugt .aufZeitEinstellen false .ja = .offen ∧
    wegBefugt .andere true .ja = .offen ∧ wegBefugt .aufZeitEinstellen true = .offen ∧
    verweisAuf632Greift true = .ja ∧ verweisAuf632Greift false = .offen := by decide

/-! ## §§ 537 und 538: Kredit der Ladungsbeteiligten, Befugnis außerhalb des § 535 -/

/-- § 537: Auf den persönlichen Kredit der Ladungsbeteiligten Geschäfte abzuschließen, ist der Schiffer auch in den Fällen des § 535 nur auf Grund einer ermächtigenden Vollmacht befugt: Geht es um den persönlichen Kredit der Ladungsbeteiligten und fehlt die Vollmacht feststehend, ist er nicht befugt (`nein`), auch in den Fällen des § 535; sonst `offen`. Außerhalb der Fälle des § 535 und für andere Geschäfte sagt § 537 nichts (`offen`).
    @key p537/t1 -/
def persoenlicherKreditBefugt (aufPersoenlichenKreditDerLadungsbeteiligten : Bool) (inDenFaellenDes535 : Bool) (ermaechtigendeVollmacht : Wertung := .offen) : Wertung :=
  if aufPersoenlichenKreditDerLadungsbeteiligten && inDenFaellenDes535 then (if ermaechtigendeVollmacht = .nein then .nein else .offen) else .offen

/-- **Befund (§ 537):** In den Fällen des § 535 ist der Schiffer auf den persönlichen Kredit der Ladungsbeteiligten feststehend nicht befugt genau dann, wenn die ermächtigende Vollmacht feststehend fehlt; ‚ja‘ ergibt sich nie. -/
theorem kredit_ladung_gdw (k f : Bool) (v : Wertung) :
    (persoenlicherKreditBefugt k f v = .nein ↔ k = true ∧ f = true ∧ v = .nein) ∧ persoenlicherKreditBefugt k f v ≠ .ja := by
  cases k <;> cases f <;> cases v <;> simp [persoenlicherKreditBefugt]

/-- § 538: Außer den Fällen des § 535 ist der Schiffer zur Verbodmung der Ladung oder zur Verfügung über Ladungsteile durch Verkauf oder Verwendung nur befugt, soweit es zum Zwecke der Fortsetzung der Reise notwendig ist: Außerhalb des § 535 ist er nicht befugt (`nein`), wenn die Fortsetzung der Reise die Maßnahme feststehend nicht verlangt oder der Betrag den notwendigen übersteigt; sonst `offen`; in den Fällen des § 535 sagt § 538 nichts (`offen`).
    @key p538/t1 -/
def ausserhalb535Befugt (inDenFaellenDes535 : Bool) (zurFortsetzungDerReiseNotwendig : Wertung) (verfuegtBetragCent notwendigerBetragCent : Nat) : Wertung :=
  if inDenFaellenDes535 then .offen
  else Wertung.und (if zurFortsetzungDerReiseNotwendig = .nein then .nein else .offen) (befugtImUmfang verfuegtBetragCent notwendigerBetragCent)

/-- **Befund (§ 538):** Außerhalb des § 535 ist der Schiffer feststehend nicht befugt genau dann, wenn die Notwendigkeit feststehend fehlt oder der Betrag den notwendigen übersteigt; ‚ja‘ ergibt sich nie. -/
theorem ausserhalb_gdw (n : Wertung) (v b : Nat) :
    (ausserhalb535Befugt false n v b = .nein ↔ n = .nein ∨ b < v) ∧ ausserhalb535Befugt false n v b ≠ .ja := by
  unfold ausserhalb535Befugt befugtImUmfang
  by_cases h : b < v
  · cases n <;> simp [Wertung.und, h]
  · cases n <;> simp [Wertung.und, h]

theorem ausserhalb_beispiele :
    ausserhalb535Befugt false .ja 1000 1000 = .offen ∧ ausserhalb535Befugt false .ja 1001 1000 = .nein ∧
    ausserhalb535Befugt false .nein 1 1000 = .nein ∧ ausserhalb535Befugt false .offen 1000 1000 = .offen ∧
    ausserhalb535Befugt true .nein 5000 1000 = .offen ∧
    persoenlicherKreditBefugt true true .nein = .nein ∧ persoenlicherKreditBefugt true true .ja = .offen ∧
    persoenlicherKreditBefugt true true = .offen ∧ persoenlicherKreditBefugt true false .nein = .offen ∧
    persoenlicherKreditBefugt false true .nein = .offen := by decide

/-! ## §§ 539 und 540: Maßregel, Voraussetzungen, Verbodmung vor Verkauf -/

/-- § 539: Gründet sich das Bedürfnis auf eine große Haverei und kann der Schiffer ihm durch verschiedene Maßregeln abhelfen, so hat er die Maßregel zu ergreifen, die für die Beteiligten mit dem geringsten Nachteil verbunden ist: Bei großer Haverei ist die Maßregel geboten (`ja`), wenn jede andere einen höheren Nachteil hat; nicht geboten (`nein`), wenn eine andere einen geringeren hat; bei Gleichstand `offen`; ohne große Haverei sagt § 539 nichts (`offen`). § 539 setzt voraus, dass dem Bedürfnis durch verschiedene Maßregeln abgeholfen werden kann: ohne andere Maßregel (`andere = []`) gibt es nichts zu vergleichen, das Ergebnis ist `offen` (nicht `ja` für die einzige).
    @key p539/t1 -/
def massregelBeiGrosserHaverei (grosseHaverei : Bool) (nachteilCent : Nat) (andere : List Nat) : Wertung :=
  if grosseHaverei then massregelMitGeringstemNachteil nachteilCent andere else .offen

/-- **Befund (§ 539):** Bei großer Haverei ist die Maßregel geboten genau dann, wenn es eine andere Maßregel gibt und jede andere einen höheren Nachteil hat; ohne andere Maßregel ist das Ergebnis offen. -/
theorem haverei_massregel_gdw (g : Bool) (n : Nat) (andere : List Nat) :
    (massregelBeiGrosserHaverei g n andere = .ja ↔ g = true ∧ andere ≠ [] ∧ ∀ a ∈ andere, n < a) := by
  cases g
  · simp [massregelBeiGrosserHaverei]
  · simp only [massregelBeiGrosserHaverei, ite_true]
    exact (SchifferPflichtenReeder.massregel_gdw n andere).1.trans ⟨fun h => ⟨trivial, h⟩, fun h => h.2⟩

/-- § 540 Abs 1: Liegt der Fall einer großen Haverei nicht vor, so ist der Schiffer zur Verbodmung der Ladung oder zur Verfügung über Ladungsteile durch Verkauf oder Verwendung nur befugt, wenn er dem Bedürfnis auf anderem Wege nicht abhelfen kann oder die Wahl eines anderen Mittels einen unverhältnismäßigen Schaden für den Reeder zur Folge haben würde: Fehlen beide Voraussetzungen feststehend, ist er nicht befugt (`nein`); sonst `offen`; bei großer Haverei sagt Abs 1 nichts (`offen`).
    @key p540/abs1 -/
def verbodmungOderVerfuegungBefugt (grosseHaverei : Bool) (kannAufAnderemWegeAbhelfen andereMittelUnverhaeltnismaessigerSchaden : Wertung := .offen) : Wertung :=
  if grosseHaverei then .offen
  else if Wertung.oder (Wertung.nicht kannAufAnderemWegeAbhelfen) andereMittelUnverhaeltnismaessigerSchaden = .nein then .nein else .offen

/-- **Befund (§ 540 Abs 1):** Ohne große Haverei ist der Schiffer feststehend nicht befugt genau dann, wenn er auf anderem Wege feststehend abhelfen kann und ein anderes Mittel feststehend keinen unverhältnismäßigen Schaden bedeutet; ‚ja‘ ergibt sich nie. -/
theorem verbodmung_gdw (a s : Wertung) :
    (verbodmungOderVerfuegungBefugt false a s = .nein ↔ a = .ja ∧ s = .nein) ∧ verbodmungOderVerfuegungBefugt false a s ≠ .ja := by
  cases a <;> cases s <;> simp [verbodmungOderVerfuegungBefugt, Wertung.oder, Wertung.nicht]

/-- § 540 Abs 2: Auch in diesen Fällen kann der Schiffer die Ladung nur zusammen mit dem Schiffe und der Fracht verbodmen: In den Fällen des Abs 1 ist die Verbodmung der Ladung ohne das Schiff oder ohne die Fracht nicht befugt (`nein`); sonst `offen` (die Verbodmung mit allen dreien ist damit nicht schon befugt).
    @key p540/abs2 -/
def verbodmungMitSchiffUndFracht (fallDesAbs1 : Bool) (ladungVerbodmet mitSchiff mitFracht : Bool) : Wertung :=
  if fallDesAbs1 && ladungVerbodmet && !(mitSchiff && mitFracht) then .nein else .offen

/-- **Befund (§ 540 Abs 2):** Nicht befugt feststehend genau dann, wenn im Fall des Abs 1 die Ladung verbodmet wird, ohne dass Schiff und Fracht beide einbezogen sind. -/
theorem verbodmung_mit_schiff_gdw (f l s r : Bool) :
    (verbodmungMitSchiffUndFracht f l s r = .nein ↔ f = true ∧ l = true ∧ (s = false ∨ r = false)) ∧ verbodmungMitSchiffUndFracht f l s r ≠ .ja := by
  cases f <;> cases l <;> cases s <;> cases r <;> simp [verbodmungMitSchiffUndFracht]

/-- § 540 Abs 3: Der Schiffer hat die Verbodmung vor dem Verkaufe zu wählen, es sei denn, dass die Verbodmung einen unverhältnismäßigen Schaden für den Reeder zur Folge haben würde: Im Fall des Abs 1 besteht der Vorrang der Verbodmung (`ja`), wenn sie feststehend keinen unverhältnismäßigen Schaden bedeutet; bedeutet sie ihn, entfällt der Vorrang (`nein`); sonst `offen`; außerhalb des Falles des Abs 1 sagt Abs 3 nichts (`offen`).
    @key p540/abs3 -/
def verbodmungHatVorrang (fallDesAbs1 : Bool) (verbodmungUnverhaeltnismaessigerSchaden : Wertung) : Wertung :=
  if fallDesAbs1 then Wertung.nicht verbodmungUnverhaeltnismaessigerSchaden else .offen

/-- **Befund (§ 540 Abs 3):** Der Vorrang besteht genau dann, wenn die Verbodmung feststehend keinen unverhältnismäßigen Schaden bedeutet; er entfällt genau dann, wenn sie ihn feststehend bedeutet. -/
theorem vorrang_gdw (f : Bool) (w : Wertung) :
    (verbodmungHatVorrang f w = .ja ↔ f = true ∧ w = .nein) ∧ (verbodmungHatVorrang f w = .nein ↔ f = true ∧ w = .ja) := by
  cases f <;> cases w <;> simp [verbodmungHatVorrang, Wertung.nicht]

theorem verbodmung_beispiele :
    massregelBeiGrosserHaverei true 100 [101] = .ja ∧ massregelBeiGrosserHaverei true 100 [100] = .offen ∧
    massregelBeiGrosserHaverei true 100 [99] = .nein ∧ massregelBeiGrosserHaverei false 100 [101] = .offen ∧
    massregelBeiGrosserHaverei true 100 [] = .offen ∧ massregelBeiGrosserHaverei false 100 [] = .offen ∧
    verbodmungOderVerfuegungBefugt false .ja .nein = .nein ∧ verbodmungOderVerfuegungBefugt false .nein .nein = .offen ∧
    verbodmungOderVerfuegungBefugt false .ja .ja = .offen ∧ verbodmungOderVerfuegungBefugt false .offen .nein = .offen ∧
    verbodmungOderVerfuegungBefugt true .ja .nein = .offen ∧ verbodmungOderVerfuegungBefugt false = .offen ∧
    verbodmungMitSchiffUndFracht true true false true = .nein ∧ verbodmungMitSchiffUndFracht true true true false = .nein ∧
    verbodmungMitSchiffUndFracht true true true true = .offen ∧ verbodmungMitSchiffUndFracht false true false false = .offen ∧
    verbodmungMitSchiffUndFracht true false false false = .offen ∧
    verbodmungHatVorrang true .nein = .ja ∧ verbodmungHatVorrang true .ja = .nein ∧ verbodmungHatVorrang true .offen = .offen ∧
    verbodmungHatVorrang false .nein = .offen := by decide

/-! ## § 541: Kreditgeschäft für Rechnung des Reeders, Ersatz -/

/-- § 541 Abs 1: Die Verbodmung der Ladung oder die Verfügung über Ladungsteile durch Verkauf oder Verwendung wird in den Fällen des § 540 als ein für Rechnung des Reeders abgeschlossenes Kreditgeschäft angesehen (`ja`: Fiktion); sonst sagt Abs 1 nichts (`offen`).
    @key p541/abs1 -/
def giltAlsKreditgeschaeftDesReeders (fallDes540 : Bool) : Wertung := if fallDes540 then .ja else .offen

/-- **Befund (§ 541 Abs 1):** Die Fiktion gilt genau in den Fällen des § 540; sonst offen, nie ‚nein‘. -/
theorem kreditgeschaeft_gdw (f : Bool) : (giltAlsKreditgeschaeftDesReeders f = .ja ↔ f = true) ∧ giltAlsKreditgeschaeftDesReeders f ≠ .nein := by
  cases f <;> simp [giltAlsKreditgeschaeftDesReeders]

/-- § 541 Abs 2: Auf den Ersatz, den der Reeder zu leisten hat, findet § 658 Anwendung (der Wert nach § 658 ist hier eine Eingabe); übersteigt im Fall der Verfügung durch Verkauf der Reinerlös den in § 658 bezeichneten Wert, so tritt an dessen Stelle der Reinerlös. Ist der Wert nicht angegeben oder liegt kein Fall des § 540 vor, ist der Betrag nicht bestimmt (`none`, nicht null).
    @key p541/abs2/satz1, p541/abs2/satz2 -/
def ersatzwert (fallDes540 : Bool) (wertNach658Cent : Option Nat) (verfuegungDurchVerkauf : Bool) (reinerloesCent : Nat) : Option Nat :=
  if fallDes540 then
    match wertNach658Cent with
    | none => none
    | some w => if verfuegungDurchVerkauf && w < reinerloesCent then some reinerloesCent else some w
  else none

/-- **Befund (§ 541 Abs 2):** Der Ersatzwert ist der Wert nach § 658, bei Verfügung durch Verkauf der Reinerlös, wenn er den Wert übersteigt; liegt der Reinerlös beim Wert oder darunter, bleibt es beim Wert; ohne Fall des § 540 oder ohne Wert ist er nicht bestimmt. -/
theorem ersatzwert_gdw (w r : Nat) (v : Bool) :
    ersatzwert true (some w) v r = some (if v = true ∧ w < r then r else w) ∧ ersatzwert true none v r = none ∧ ersatzwert false (some w) v r = none := by
  cases v <;> simp [ersatzwert] <;> split <;> simp_all

theorem ersatzwert_beispiele :
    ersatzwert true (some 1000) true 1001 = some 1001 ∧ ersatzwert true (some 1000) true 1000 = some 1000 ∧
    ersatzwert true (some 1000) true 999 = some 1000 ∧ ersatzwert true (some 1000) false 5000 = some 1000 ∧
    ersatzwert true none true 5000 = none ∧ ersatzwert false (some 1000) true 5000 = none := by decide

/-! ## § 542: Gültigkeit der Geschäfte -/

/-- In welchem Fall der Schiffer das Rechtsgeschäft abgeschlossen hat. -/
inductive Fall where
  | fallDes535
  | fallDes538
  | fallDes539
  | fallDes540
  /-- Jeder andere Fall: § 542 sagt nichts. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 542: In Bezug auf die Gültigkeit der in den Fällen der §§ 535, 538 bis 540 abgeschlossenen Rechtsgeschäfte finden die Vorschriften des § 528 Abs 2 Anwendung: Die Gültigkeit hängt von der wirklichen Verwendung, der Zweckmäßigkeit der Wahl und dem Umstand, ob dem Schiffer das Geld zur Verfügung gestanden hat, nicht ab (`nein`: sie hängt nicht ab), wenn der Dritte feststehend gutgläubig ist; sonst `offen`; in jedem anderen Fall sagt § 542 nichts (`offen`).
    @key p542/t1 -/
def gueltigkeitHaengtAb542 (f : Fall) (u : Umstand) (dritterInBoesemGlauben : Wertung := .offen) : Wertung :=
  match f with
  | .anderer => .offen
  | _ => gueltigkeitHaengtAb u dritterInBoesemGlauben

theorem gueltigkeit_542_beispiele :
    gueltigkeitHaengtAb542 .fallDes535 .wirklicheVerwendung .nein = .nein ∧ gueltigkeitHaengtAb542 .fallDes538 .geldZurVerfuegung .nein = .nein ∧
    gueltigkeitHaengtAb542 .fallDes539 .zweckmaessigkeitDerWahl .nein = .nein ∧ gueltigkeitHaengtAb542 .fallDes540 .wirklicheVerwendung .ja = .offen ∧
    gueltigkeitHaengtAb542 .fallDes540 .wirklicheVerwendung = .offen ∧ gueltigkeitHaengtAb542 .anderer .wirklicheVerwendung .nein = .offen ∧
    gueltigkeitHaengtAb542 .fallDes535 .anderer .nein = .offen := by decide

/-- Voreinstellungen (offen) als Gegenprobe zur Mutationsprüfung. -/
theorem voreinstellungen_offen :
    sorgeFuerLadungGeboten true = .offen ∧ benachrichtigungGeboten true = .offen ∧ wegBefugt .aufZeitEinstellen true = .offen ∧
    vorgehen true .ja true = .offen ∧ verbodmungOderVerfuegungBefugt false = .offen := by decide

end AustrianLawLean.UGB.SchifferLadungVerbodmung

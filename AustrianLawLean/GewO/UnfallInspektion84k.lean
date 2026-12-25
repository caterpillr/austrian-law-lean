import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.UnfallPflichten84d

/-!
# Gewerbeordnung: Inspektion und Behördenschritte bei Gefahr schwerer Unfälle (§§ 84k, 84l, 84n GewO 1994)

Die Behörde kontrolliert Betriebe mit größeren Mengen gefährlicher Stoffe planmäßig: Betriebe der oberen Klasse (besonders große Mengen) jährlich, die der unteren alle drei Jahre, wenn sie nichts anderes
festlegt. Nach einem bedeutenden Verstoß kommt eine zweite Kontrolle binnen sechs Monaten. Sie kann den Betrieb untersagen, wenn die Schutzmaßnahmen eindeutig unzureichend sind.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 84k (`NOR40172622`), § 84l (`NOR40194280`), § 84n (`NOR40172625`). §§ 84k und 84n seit 10. Juli 2015, § 84l seit 18. Juli 2017.
Vor diesem Beginn gibt das Modul keine Antwort.

Zitate:
* **§ 84k GewO 1994:**
  * § 84k Abs 1: „Die Behörde hat für die in ihrem örtlichen Zuständigkeitsbereich liegenden Betriebe ein System von Inspektionen oder sonstigen Kontrollmaßnahmen zu erstellen und auf der Grundlage dieses Systems die Einhaltung der Pflichten der Betriebsinhaber planmäßig und systematisch zu überwachen.“
  * § 84k Abs 2 Satz 1: „Das Inspektionssystem besteht aus einem Inspektionsplan (Abs. 3) und einem Inspektionsprogramm (Abs. 4) und muss für die Überprüfung der betriebstechnischen, organisatorischen und managementspezifischen Systeme des jeweiligen Betriebs geeignet sein, und zwar insbesondere dahingehend, ob der Betriebsinhaber im Zusammenhang mit den betriebsspezifischen Tätigkeiten die zur Verhütung schwerer Unfälle erforderlichen Maßnahmen ergriffen hat, ob der Betriebsinhaber angemessene Mittel zur Begrenzung der Folgen schwerer Unfälle vorgesehen hat, ob die im Sicherheitsbericht oder in anderen Berichten enthaltenen Angaben und Informationen die Gegebenheiten in dem Betrieb wiedergeben und ob die Öffentlichkeit im Sinne des § 14 des Umweltinformationsgesetzes, BGBl. Nr. 495/1993, in der jeweils geltenden Fassung, unterrichtet wurde.“
  * § 84k Abs 2 Satz 2: „Im Rahmen einer solchen Überprüfung im Sinne des § 338 dürfen Betriebsangehörige über ihre den angewendeten Sicherheitsmanagementsystemen dienenden Tätigkeiten als Auskunftspersonen befragt und Kontrollen des Bestandes an gefährlichen Stoffen vorgenommen werden.“
  * § 84k Abs 3 Satz 1: „Der Inspektionsplan muss folgende Einzelheiten umfassen:“
  * § 84k Abs 3 Z 1: „Eine allgemeine Beurteilung einschlägiger Sicherheitsfragen;“
  * § 84k Abs 3 Z 2: „den räumlichen Anwendungsbereich des Plans;“
  * § 84k Abs 3 Z 3: „eine Liste der vom Plan erfassten Betriebe;“
  * § 84k Abs 3 Z 4: „allfällige Angaben zu Domino-Effekten;“
  * § 84k Abs 3 Z 5: „jene Betriebe, bei denen externe Gefahrenquellen das Risiko eines schweren Unfalls erhöhen oder die Folgen des Unfalls verschlimmern können;“
  * § 84k Abs 3 Z 6: „Verfahren für routinemäßige Inspektionen;“
  * § 84k Abs 3 Z 7: „Verfahren für nicht routinemäßige Inspektionen;“
  * § 84k Abs 3 Z 8: „Bestimmungen für die Zusammenarbeit zwischen Inspektionsbehörden.“
  * § 84k Abs 4 Satz 1: „Auf der Grundlage des Inspektionsplans hat die Behörde ein Inspektionsprogramm über die zeitliche Abfolge der Inspektionen zu erstellen.“
  * § 84k Abs 4 Satz 2: „Die zeitlichen Abstände für die Vor-Ort-Überprüfung der Betriebe der oberen Klasse dürfen nicht mehr als ein Jahr betragen, für Betriebe der unteren Klasse nicht mehr als drei Jahre, es sei denn, die Behörde hat im Inspektionsprogramm auf der Grundlage einer systematischen Bewertung der Gefahren schwerer Unfälle des in Betracht kommenden Betriebs anderes festgelegt.“
  * § 84k Abs 4 Satz 3: „Bei dieser Bewertung sind folgende Kriterien in Betracht zu ziehen:“
  * § 84k Abs 4 Z 1: „Mögliche Auswirkung der betreffenden Betriebe auf die menschliche Gesundheit und auf die Umwelt;“
  * § 84k Abs 4 Z 2: „nachweisliche Einhaltung der Anforderungen dieses Abschnitts.“
  * § 84k Abs 5 Satz 1: „Zusätzlich zu den routinemäßigen Inspektionen sind nicht routinemäßige Inspektionen dann durchzuführen, wenn dies nach Einschätzung der Behörde wegen schwerwiegender Beschwerden, ernster Unfälle, Zwischenfälle, Beinahe-Unfälle oder der Nichteinhaltung von Anforderungen nach diesem Abschnitt angemessen ist.“
  * § 84k Abs 5 Satz 2: „Wurde ein bedeutender Verstoß gegen Anforderungen dieses Abschnitts bei einer Inspektion gemäß dem Inspektionsprogramm festgestellt, so hat die zusätzliche Inspektion längstens innerhalb von sechs Monaten nach der vorhergehenden Inspektion stattzufinden.“
  * § 84k Abs 6 Satz 1: „Über jede Überprüfung muss eine Niederschrift verfasst werden.“
  * § 84k Abs 6 Satz 2: „Innerhalb von vier Monaten nach jeder Inspektion muss die Behörde dem Betriebsinhaber ihre Schlussfolgerungen und alle ermittelten erforderlichen Maßnahmen mitteilen.“
  * § 84k Abs 6 Satz 3: „Der Betriebsinhaber hat diese Maßnahmen innerhalb eines angemessenen Zeitraums nach Erhalt der Schlussfolgerungen der Inspektion einzuleiten.“
  * § 84k Abs 6 Satz 4: „Innerhalb von vier Monaten nach der Vor-Ort-Überprüfung hat die Behörde im Internet bekannt zu geben, wann diese Überprüfung stattgefunden hat und wo weiterführende Informationen zu erhalten sind.“
  * § 84k Abs 6 Satz 5: „Geschäfts- und Betriebsgeheimnisse sind zu wahren.“
* **§ 84l GewO 1994:**
  * § 84l Abs 1: „Die Behörde hat die einen Betrieb betreffenden Informationen gemäß § 84d Abs. 1 Z 1, und Z 5 sowie § 84d Abs. 3 und Abs. 4 unverzüglich nach ihrem Vorliegen dem Bundesminister für Wissenschaft, Forschung und Wirtschaft weiterzuleiten.“
  * § 84l Abs 2: „In den Fällen des § 84f Abs. 2 Z 1 muss die Behörde vor Beginn der Inbetriebnahme, in den Fällen des § 84f Abs. 2 Z 2 und Z 3 sowie des § 84g Abs. 1 binnen angemessener Frist, den Sicherheitsbericht überprüfen und erforderlichenfalls die Inbetriebnahme oder die Weiterführung mit Bescheid untersagen.“
  * § 84l Abs 3 Satz 1: „Die Behörde muss festlegen, bei welchen Betrieben der Informationsaustausch gemäß § 84i stattzufinden hat.“
  * § 84l Abs 3 Satz 2: „Dafür muss sie erforderlichenfalls zusätzliche Angaben vom Betriebsinhaber einholen und die anlässlich einer Inspektion erlangten Informationen verwenden.“
  * § 84l Abs 3 Satz 3: „Der Betriebsinhaber hat die diesbezüglichen Informationen zur Verfügung zu stellen, sofern sie für die Erfüllung dieser Bestimmung erforderlich sind.“
  * § 84l Abs 3 Satz 4: „Wenn die Behörde über weitere Informationen verfügt, die für die Erfüllung dieser Bestimmung durch den Betriebsinhaber erforderlich sind, so muss sie diese dem Inhaber zur Verfügung stellen.“
  * § 84l Abs 4 Satz 1: „Unbeschadet des Abs. 2 hat die Behörde die Inbetriebnahme oder das Weiterführen des Betriebs mit Bescheid ganz oder teilweise zu untersagen, wenn die vom Betriebsinhaber getroffenen Maßnahmen zur Verhütung schwerer Unfälle oder zur Begrenzung von Unfallfolgen nach dem Stand der Technik (§ 71a) eindeutig unzureichend sind oder wenn der Betriebsinhaber Maßnahmen im Sinne des § 84k Abs. 6 nicht oder nicht vollständig setzt.“
  * § 84l Abs 4 Satz 2: „Gleiches gilt, wenn der Betriebsinhaber die nach diesem Abschnitt erforderlichen Mitteilungen, Berichte oder sonstigen Informationen nicht fristgerecht übermittelt und deshalb eine Beurteilung des Betriebs nach dem Stand der Technik nicht gewährleistet ist.“
  * § 84l Abs 4 Satz 3: „Die Untersagung ist aufzuheben, wenn die Voraussetzungen nicht mehr vorliegen.“
  * § 84l Abs 5: „Die Behörde hat zur Sicherstellung der Wahrnehmung der Aufgaben im Bereich der Flächenausweisung und Flächennutzung die Mitteilung nach § 84d Abs. 1 sowie Änderungen der Mitteilung im Sinne des § 84d Abs. 3 und 4 an die für die örtliche Raumplanung zuständigen Behörden weiterzuleiten.“
  * § 84l Abs 6: „Nach Einlangen einer Meldung über den Eintritt eines schweren Unfalls oder der Aktualisierung einer solchen Meldung (§ 84d Abs. 5) hat die Behörde die Meldung oder ihre Aktualisierung auf Vollständigkeit zu überprüfen, den Betriebsinhaber erforderlichenfalls zur Vervollständigung der Informationen aufzufordern und die vollständigen Unterlagen an den Bundesminister für Wissenschaft, Forschung und Wirtschaft weiterzuleiten.“
  * § 84l Abs 7 Satz 1: „Nach einem schweren Unfall hat die Behörde jedenfalls eine Inspektion gemäß § 84k Abs. 5 zur vollständigen Analyse der Unfallursachen vorzunehmen.“
  * § 84l Abs 7 Satz 2: „Dabei sind die technischen, organisatorischen und managementspezifischen Gesichtspunkte des Unfalls festzustellen.“
  * § 84l Abs 7 Satz 3: „Weiters ist zu überprüfen, ob der Betriebsinhaber alle erforderlichen Abhilfemaßnahmen zur Begrenzung der Unfallfolgen getroffen hat, und es sind dem Betriebsinhaber Empfehlungen über künftige Verhütungsmaßnahmen in Zusammenhang mit dem eingetretenen schweren Unfall bekannt zu geben.“
  * § 84l Abs 7 Satz 4: „Die Behörde hat das Ergebnis der Analyse der Unfallursachen zusammenzufassen und diese Zusammenfassung dem Bundesminister für Wissenschaft, Forschung und Wirtschaft mitzuteilen.“
  * § 84l Abs 8: „Der Bundesminister für Wissenschaft, Forschung und Wirtschaft hat die ihm von der Behörde gemäß Abs. 1, Abs. 6 und Abs. 7 zur Verfügung gestellten Informationen der Erfüllung der Berichtspflichten der Richtlinie 2012/18/EU zur Beherrschung der Gefahren schwerer Unfälle mit gefährlichen Stoffen, zur Änderung und anschließenden Aufhebung der Richtlinie 96/82/EG, ABl. Nr. L 197 vom 24.07.2012 S. 1, zugrunde zu legen.“
* **§ 84n GewO 1994:**
  * § 84n Satz 1: „Die Bundeswarnzentrale beim Bundesministerium für Inneres unterrichtet andere EU-Mitgliedstaaten oder Vertragsstaaten der … Helsinki-Konvention … (des UN-ECE-Übereinkommens über die grenzüberschreitenden Auswirkungen von Industrieunfällen, BGBl. III Nr. 119/2000) über im Bundesgebiet eingetretene schwere Unfälle mit möglicherweise grenzüberschreitenden Folgen und hat die Entgegennahme oder Weiterleitung von Ersuchen für internationale Hilfeleistung wahrzunehmen.“
  * § 84n Satz 2: „Die Behörde hat die Bundeswarnzentrale unverzüglich über eingetretene schwere Unfälle in Kenntnis zu setzen und die Möglichkeit und das Ausmaß grenzüberschreitender Auswirkungen abzuschätzen.“
  * § 84n Satz 3: „Die Bundeswarnzentrale hat unbeschadet bilateraler Abkommen einzelner Bundesländer eine Benachrichtigung der Rettungs- und Notfalldienste möglicherweise betroffener Staaten in die Wege zu leiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu den §§ 84k, 84l und 84n ist im RIS nichts abgefragt.

## Befunde

* **Ein und drei Jahre sind Höchstabstände, von denen die Behörde abweichen darf (`hoechstabstand_inspektion`).** Nur mit einer systematischen Bewertung der Gefahren, im Inspektionsprogramm festgelegt.
* **Nach einem bedeutenden Verstoß muss die zweite Inspektion binnen sechs Monaten stattfinden (`zusatzinspektion_sechs_monate`).**
* **Nach einem schweren Unfall kommt die Inspektion jedenfalls, ohne dass die Behörde sie für angemessen halten müsste (`unfall_inspektion_jedenfalls`).**
* **Bei einer Überprüfung dürfen Betriebsangehörige zum Sicherheitsmanagement befragt und gefährliche Stoffe nachgezählt werden (`befragung_und_bestandskontrolle`).**
* **Untersagen muss die Behörde bei eindeutig unzureichenden Maßnahmen, nicht umgesetzten Inspektionsmaßnahmen oder fehlenden Unterlagen, die eine Beurteilung verhindern (`untersagung_drei_wege`).**
* **§ 84l Abs 1 nennt ‚§ 84d Abs. 1 Z 1, und Z 5‘:** Das Komma ist vermutlich ein Schreibfehler; gelesen ist Z 1 und Z 5.

## Annahmen

* Die Höchstabstände zählen mit dem Tag gleicher Zahl; ob ein freier Endtag rückt, ist offen (Behördenpflicht, keine Frist der Partei).
* Die vier Monate nach einer Inspektion zählen mit dem Tag gleicher Zahl.

## Nicht modelliert

* @nicht-modelliert 10007517/p84k/abs1: Behördenpflicht ohne Folge für den Betrieb (ein System erstellen und überwachen).
* @nicht-modelliert 10007517/p84k/abs3: Inhalt des Inspektionsplans (Z 1 bis 8), Behördenpflicht ohne Folge für den Betrieb.
* @nicht-modelliert 10007517/p84k/abs4/satz3: Kriterien der behördlichen Bewertung samt Z 1 und 2; ob die Behörde anderes festgelegt hat, ist Eingabe.
* @nicht-modelliert 10007517/p84k/abs4/z1: Kriterium der behördlichen Bewertung (Auswirkung auf Gesundheit und Umwelt).
* @nicht-modelliert 10007517/p84k/abs4/z2: Kriterium der behördlichen Bewertung (Einhaltung der Anforderungen).
* @nicht-modelliert 10007517/p84k/abs6/satz1: Niederschrift, Behördenpflicht ohne Folge.
* @nicht-modelliert 10007517/p84k/abs6/satz5: Geheimhaltung, Behördenpflicht ohne Folge.
* @nicht-modelliert 10007517/p84l/abs1: Weiterleitung an den Bundesminister, Behördenpflicht.
* @nicht-modelliert 10007517/p84l/abs3/satz1: Die Behörde legt die Betriebe für den Informationsaustausch fest, Behördenpflicht.
* @nicht-modelliert 10007517/p84l/abs3/satz2: Behördenpflicht (Angaben einholen und verwenden).
* @nicht-modelliert 10007517/p84l/abs3/satz4: Behördenpflicht (Informationen an den Inhaber geben).
* @nicht-modelliert 10007517/p84l/abs5: Weiterleitung an die Raumplanung, Behördenpflicht.
* @nicht-modelliert 10007517/p84l/abs7/satz2: Inhalt der Analyse, Behördenpflicht.
* @nicht-modelliert 10007517/p84l/abs7/satz3: Überprüfung und Empfehlungen der Behörde.
* @nicht-modelliert 10007517/p84l/abs7/satz4: Zusammenfassung an den Bundesminister, Behördenpflicht.
* @nicht-modelliert 10007517/p84l/abs8: Berichtspflicht des Bundesministers nach Unionsrecht.
* @nicht-modelliert 10007517/p84n/t1/satz1: Aufgabe der Bundeswarnzentrale.
* @nicht-modelliert 10007517/p84n/t1/satz2: Unterrichtung durch die Behörde, ohne Folge für den Betrieb.
* @nicht-modelliert 10007517/p84n/t1/satz3: Aufgabe der Bundeswarnzentrale.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 84k, 84l, 84n GewO 1994 | `hoechstabstand_inspektion`, `zusatzinspektion_sechs_monate`, `untersagung_drei_wege`

namespace AustrianLawLean.GewO.UnfallInspektion84k

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Unfallbetrieb84b (Klasse84)

/-- Beginn der gelesenen Fassung des § 84k. -/
def fassung84k : Datum := ⟨2015, 7, 10⟩
/-- Beginn der gelesenen Fassung des § 84l. -/
def fassung84l : Datum := ⟨2017, 7, 18⟩

/-! ## § 84k Abs 2 und 3: Inspektionssystem und Inspektionsplan -/

/-- Wonach die Überprüfung geeignet sein muss. -/
structure Pruefthemen where
  /-- Maßnahmen zur Verhütung ergriffen. -/
  verhuetung : Bool
  /-- Angemessene Mittel zur Begrenzung der Folgen. -/
  begrenzung : Bool
  /-- Angaben in Berichten geben den Betrieb wieder. -/
  berichtStimmt : Bool
  /-- Die Öffentlichkeit ist im Sinn des § 14 Umweltinformationsgesetz unterrichtet. -/
  oeffentlichkeit : Bool
  deriving Repr

/-- **§ 84k Abs 2 Satz 1:** Das System besteht aus Plan und Programm; die Überprüfung muss die vier Punkte erfassen.
    * @key 10007517/p84k/abs2/satz1 -/
def systemVollstaendig (tag : Datum) (plan programm : Bool) (themen : Pruefthemen) : Option Bool :=
  seit fassung84k tag (plan && programm && themen.verhuetung && themen.begrenzung && themen.berichtStimmt && themen.oeffentlichkeit)

/-- Was bei einer Überprüfung nach § 338 gemacht werden soll. -/
inductive Massnahme84k where
  /-- Eine Person als Auskunftsperson befragen. -/
  | befragung (betriebsangehoerig ueberSicherheitsmanagement : Bool)
  /-- Den Bestand an gefährlichen Stoffen kontrollieren. -/
  | bestandskontrolle
  deriving DecidableEq, Repr

/-- Ob § 84k Abs 2 Satz 2 die Maßnahme erlaubt. -/
inductive Befugnis84k where
  | darf
  /-- Aus diesem Satz folgt die Befugnis nicht. -/
  | nichtAusDiesemSatz
  deriving DecidableEq, Repr

/-- **§ 84k Abs 2 Satz 2:** Im Rahmen einer Überprüfung dürfen Betriebsangehörige über ihre Tätigkeiten im Sicherheitsmanagement befragt und der Stoffbestand kontrolliert werden.
    * @key 10007517/p84k/abs2/satz2 -/
def befugnis84k (tag : Datum) (imRahmenEinerUeberpruefung : Bool) (m : Massnahme84k) : Option Befugnis84k :=
  seit fassung84k tag (
    if !imRahmenEinerUeberpruefung then .nichtAusDiesemSatz
    else match m with
      | .befragung angehoerig thema => if angehoerig && thema then .darf else .nichtAusDiesemSatz
      | .bestandskontrolle => .darf)

/-! ## § 84k Abs 4: Abstände der Vor-Ort-Überprüfung -/

/-- Der Höchstabstand in Jahren; ohne Vor-Ort-Pflicht aus dem Satz kein Wert. -/
private def hoechstabstandJahre : Klasse84 → Option Nat
  | .obere => some 1
  | .untere => some 3
  | _ => none

/-- **§ 84k Abs 4:** Ob die Vor-Ort-Überprüfung nach dem Höchstabstand überfällig ist; `andersFestgelegt`: die Behörde hat im Inspektionsprogramm auf Grund einer systematischen Bewertung anderes festgelegt (dann ist
    dazu aus diesem Satz nichts zu sagen).
    * @key 10007517/p84k/abs4/satz1
    * @key 10007517/p84k/abs4/satz2 -/
def inspektionUeberfaellig (tag letzte : Datum) (k : Klasse84) (andersFestgelegt : Bool) : Option (Aussage Wertung) :=
  seit fassung84k tag (match hoechstabstandJahre k with
  | none => .nichtGeregelt
  | some n => if andersFestgelegt then .nichtGeregelt
      else .gilt (Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzte n) tag)))

/-! ## § 84k Abs 5 und 6: zusätzliche Inspektionen und Schlussfolgerungen -/

/-- Die Anlässe des § 84k Abs 5 Satz 1. -/
structure Anlass where
  beschwerdenSchwerwiegend : Bool
  unfallOderZwischenfall : Bool
  beinaheUnfall : Bool
  nichteinhaltung : Bool
  /-- Ein schwerer Unfall ist eingetreten (§ 84l Abs 7 Satz 1). -/
  schwererUnfall : Bool
  deriving Repr

/-- **§ 84k Abs 5 Satz 1 und § 84l Abs 7 Satz 1:** Nach einem schweren Unfall ist jedenfalls zu inspizieren (Analyse der Ursachen). Sonst: nicht routinemäßige Inspektion, wenn die Behörde sie wegen eines der
    Anlässe für angemessen hält; ohne Anlass folgt aus dem Satz keine.
    * @key 10007517/p84k/abs5/satz1
    * @key 10007517/p84l/abs7/satz1 -/
def nichtRoutinemaessigeNoetig (tag : Datum) (a : Anlass) (angemessen : Wertung) : Option Wertung :=
  if a.schwererUnfall && !Datum.le fassung84l tag then none else
  seit fassung84k tag (
    if a.schwererUnfall then .ja
    else Wertung.und (.ofBool (a.beschwerdenSchwerwiegend || a.unfallOderZwischenfall || a.beinaheUnfall || a.nichteinhaltung)) angemessen)

/-- **§ 84k Abs 5 Satz 2:** Nach einem bedeutenden Verstoß bei einer Programm-Inspektion die zusätzliche längstens sechs Monate später; der späteste Tag.
    * @key 10007517/p84k/abs5/satz2 -/
def zusatzinspektionBis (tag vorige : Datum) (bedeutenderVerstoss : Bool) : Option (Aussage Datum) :=
  seit fassung84k tag (if bedeutenderVerstoss then .gilt (Datum.plusMonate vorige 6) else .nichtGeregelt)

/-- **§ 84k Abs 6 Satz 2 und 4:** Schlussfolgerungen an den Inhaber und Bekanntgabe im Internet, je längstens vier Monate nach der Inspektion; der späteste Tag.
    * @key 10007517/p84k/abs6/satz2
    * @key 10007517/p84k/abs6/satz4 -/
def behoerdeBis (tag inspektion : Datum) : Option Datum :=
  seit fassung84k tag (Datum.plusMonate inspektion 4)

/-- **§ 84k Abs 6 Satz 3:** Der Inhaber leitet die Maßnahmen innerhalb angemessener Zeit nach Erhalt ein.
    * @key 10007517/p84k/abs6/satz3 -/
def massnahmenEingeleitet (tag : Datum) (schlussfolgerungenErhalten eingeleitet : Bool) (inAngemessenerZeit : Wertung) : Option (Aussage Wertung) :=
  seit fassung84k tag (if !schlussfolgerungenErhalten then .nichtGeregelt else .gilt (Wertung.und (.ofBool eingeleitet) inAngemessenerZeit))

/-! ## § 84l Abs 6: Meldung eines schweren Unfalls -/

/-- **§ 84l Abs 6:** Nach Einlangen der Unfallmeldung (oder ihrer Aktualisierung) prüft die Behörde die Vollständigkeit und fordert den Betriebsinhaber erforderlichenfalls zur Vervollständigung auf:
    `true` heißt, er ist aufzufordern.
    * @key 10007517/p84l/abs6 -/
def aufforderungZurVervollstaendigung (tag : Datum) (meldungEingelangt vollstaendig : Bool) : Option (Aussage Bool) :=
  seit fassung84l tag (if meldungEingelangt then .gilt (!vollstaendig) else .nichtGeregelt)

/-! ## § 84l Abs 2 bis 4: Überprüfung des Berichts und Untersagung -/

/-- Wann die Behörde den Sicherheitsbericht überprüfen muss. -/
inductive Pruefzeitpunkt where
  /-- § 84f Abs 2 Z 1: vor Beginn der Inbetriebnahme. -/
  | vorInbetriebnahme
  /-- § 84f Abs 2 Z 2, Z 3 und § 84g Abs 1: binnen angemessener Frist. -/
  | angemesseneFrist
  deriving DecidableEq, Repr

/-- Die Fälle, die § 84l Abs 2 nennt. -/
inductive Berichtsfall where
  /-- § 84f Abs 2 Z 1: neue Betriebe und Verzeichnisänderungen. -/
  | neu
  /-- § 84f Abs 2 Z 2 und 3: bestehende und sonstige Betriebe. -/
  | bestehendOderSonstig
  /-- § 84g Abs 1: Überprüfung und Aktualisierung. -/
  | aktualisiert
  deriving DecidableEq, Repr

/-- **§ 84l Abs 2:** Vor der Inbetriebnahme bei neuen Betrieben, sonst binnen angemessener Frist (mit diesem Prüfungsergebnis untersagt die Behörde erforderlichenfalls).
    * @key 10007517/p84l/abs2 -/
def pruefzeitpunkt (tag : Datum) (f : Berichtsfall) : Option Pruefzeitpunkt :=
  seit fassung84l tag (match f with
    | .neu => .vorInbetriebnahme
    | _ => .angemesseneFrist)

/-- Die Gründe des § 84l Abs 4. -/
structure Untersagungsgruende where
  /-- Die Maßnahmen zur Verhütung oder Begrenzung sind nach dem Stand der Technik eindeutig unzureichend. -/
  eindeutigUnzureichend : Wertung
  /-- Maßnahmen im Sinn des § 84k Abs 6 werden nicht oder nicht vollständig gesetzt. -/
  inspektionsmassnahmenFehlen : Bool
  /-- Mitteilungen, Berichte oder Informationen werden nicht fristgerecht übermittelt. -/
  nichtFristgerecht : Bool
  /-- Deshalb ist eine Beurteilung nach dem Stand der Technik nicht gewährleistet. -/
  beurteilungNichtGewaehrleistet : Wertung
  deriving Repr

/-- **§ 84l Abs 4 Satz 1 und 2:** Ganz oder teilweise zu untersagen bei eindeutig unzureichenden Maßnahmen, bei fehlenden Maßnahmen aus der Inspektion oder wenn nicht fristgerecht übermittelte Unterlagen die
    Beurteilung verhindern. Abs 2 bleibt unberührt.
    * @key 10007517/p84l/abs4/satz1
    * @key 10007517/p84l/abs4/satz2 -/
def zuUntersagen (tag : Datum) (g : Untersagungsgruende) : Option Wertung :=
  seit fassung84l tag (
    Wertung.oder g.eindeutigUnzureichend
      (Wertung.oder (.ofBool g.inspektionsmassnahmenFehlen) (Wertung.und (.ofBool g.nichtFristgerecht) g.beurteilungNichtGewaehrleistet)))

/-- **§ 84l Abs 4 Satz 3:** Aufzuheben, wenn die Voraussetzungen nicht mehr vorliegen.
    * @key 10007517/p84l/abs4/satz3 -/
def aufzuheben (tag : Datum) (untersagt : Bool) (voraussetzungenLiegenVor : Wertung) : Option Wertung :=
  seit fassung84l tag (Wertung.und (.ofBool untersagt) (Wertung.nicht voraussetzungenLiegenVor))

/-- **§ 84l Abs 3 Satz 3:** Der Inhaber muss die Informationen zum Informationsaustausch bereitstellen, soweit sie erforderlich sind.
    * @key 10007517/p84l/abs3/satz3 -/
def informationFuerAustausch (tag : Datum) (verlangt : Bool) (erforderlich : Wertung) : Option Wertung :=
  seit fassung84l tag (Wertung.und (.ofBool verlangt) erforderlich)

/-! ## Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩

/-- **§ 84k Abs 4:** Ein Jahr oben, drei unten; bei abweichender Festlegung keine Antwort. -/
theorem hoechstabstand_inspektion :
    inspektionUeberfaellig heute ⟨2025, 12, 17⟩ .obere false = some (.gilt .ja) ∧ inspektionUeberfaellig heute ⟨2026, 1, 7⟩ .obere false = some (.gilt .nein) ∧
    inspektionUeberfaellig heute ⟨2025, 12, 17⟩ .untere false = some (.gilt .nein) ∧ inspektionUeberfaellig heute ⟨2023, 12, 17⟩ .untere false = some (.gilt .ja) ∧
    inspektionUeberfaellig heute ⟨2024, 1, 7⟩ .untere false = some (.gilt .nein) ∧ inspektionUeberfaellig heute ⟨2025, 1, 1⟩ .obere true = some .nichtGeregelt ∧
    inspektionUeberfaellig heute ⟨2025, 1, 1⟩ .keine false = some .nichtGeregelt ∧ inspektionUeberfaellig ⟨2015, 7, 9⟩ ⟨2014, 1, 1⟩ .obere false = none := by decide +kernel

/-- § 84l Abs 7: ab dem ersten Tag der Fassung ist nach einem schweren Unfall zu inspizieren, am Tag davor gibt es keine Antwort. -/
theorem schwerer_unfall_ab_erstem_tag :
    nichtRoutinemaessigeNoetig fassung84l ⟨false, false, false, false, true⟩ .nein = some .ja ∧
    nichtRoutinemaessigeNoetig ⟨2015, 7, 8⟩ ⟨false, false, false, false, true⟩ .nein = none := by decide +kernel

/-- **§ 84k Abs 5:** Die zusätzliche Inspektion nach bedeutendem Verstoß binnen sechs Monaten; Anlass und Angemessenheit für die nicht routinemäßige. -/
theorem zusatzinspektion_sechs_monate :
    zusatzinspektionBis heute ⟨2026, 3, 1⟩ true = some (.gilt ⟨2026, 9, 1⟩) ∧ zusatzinspektionBis heute ⟨2026, 3, 1⟩ false = some .nichtGeregelt ∧
    nichtRoutinemaessigeNoetig heute ⟨true, false, false, false, false⟩ .ja = some .ja ∧ nichtRoutinemaessigeNoetig heute ⟨false, true, false, false, false⟩ .ja = some .ja ∧
    nichtRoutinemaessigeNoetig heute ⟨false, false, true, false, false⟩ .ja = some .ja ∧ nichtRoutinemaessigeNoetig heute ⟨false, false, false, true, false⟩ .offen = some .offen ∧
    nichtRoutinemaessigeNoetig heute ⟨false, false, false, false, false⟩ .ja = some .nein ∧ behoerdeBis heute ⟨2026, 1, 10⟩ = some ⟨2026, 5, 10⟩ ∧
    massnahmenEingeleitet heute true true .ja = some (.gilt .ja) ∧ massnahmenEingeleitet heute true false .ja = some (.gilt .nein) ∧
    massnahmenEingeleitet heute true true .offen = some (.gilt .offen) ∧ massnahmenEingeleitet heute false true .ja = some .nichtGeregelt := by decide

/-- **§ 84l Abs 4:** Drei Wege zur Untersagung; die nicht fristgerechten Unterlagen nur, wenn die Beurteilung deshalb fehlt. -/
theorem untersagung_drei_wege :
    zuUntersagen heute ⟨.ja, false, false, .nein⟩ = some .ja ∧ zuUntersagen heute ⟨.nein, true, false, .nein⟩ = some .ja ∧
    zuUntersagen heute ⟨.nein, false, true, .ja⟩ = some .ja ∧ zuUntersagen heute ⟨.nein, false, true, .nein⟩ = some .nein ∧
    zuUntersagen heute ⟨.nein, false, false, .ja⟩ = some .nein ∧ zuUntersagen heute ⟨.offen, false, false, .nein⟩ = some .offen ∧
    zuUntersagen ⟨2017, 7, 17⟩ ⟨.ja, true, true, .ja⟩ = none ∧
    aufzuheben heute true .nein = some .ja ∧ aufzuheben heute true .ja = some .nein ∧ aufzuheben heute false .nein = some .nein ∧
    pruefzeitpunkt heute .neu = some .vorInbetriebnahme ∧ pruefzeitpunkt heute .bestehendOderSonstig = some .angemesseneFrist ∧
    pruefzeitpunkt heute .aktualisiert = some .angemesseneFrist ∧
    informationFuerAustausch heute true .ja = some .ja ∧ informationFuerAustausch heute false .ja = some .nein := by decide

/-- **§ 84k Abs 2 Satz 1:** Plan, Programm und alle vier Punkte. -/
theorem system_und_plan :
    systemVollstaendig heute true true ⟨true, true, true, true⟩ = some true ∧ systemVollstaendig heute false true ⟨true, true, true, true⟩ = some false ∧
    systemVollstaendig heute true false ⟨true, true, true, true⟩ = some false ∧ systemVollstaendig heute true true ⟨false, true, true, true⟩ = some false ∧
    systemVollstaendig heute true true ⟨true, false, true, true⟩ = some false ∧ systemVollstaendig heute true true ⟨true, true, false, true⟩ = some false ∧
    systemVollstaendig heute true true ⟨true, true, true, false⟩ = some false := by decide

/-- **§ 84l Abs 7 Satz 1:** Nach einem schweren Unfall ohne Rücksicht auf die Einschätzung der Behörde. -/
theorem unfall_inspektion_jedenfalls :
    nichtRoutinemaessigeNoetig heute ⟨false, false, false, false, true⟩ .nein = some .ja ∧
    nichtRoutinemaessigeNoetig ⟨2017, 7, 17⟩ ⟨false, false, false, false, true⟩ .nein = none := by decide

/-- **§ 84k Abs 2 Satz 2 und § 84l Abs 6:** Befragung nur Betriebsangehöriger zum Sicherheitsmanagement, Bestandskontrolle immer im Rahmen der Überprüfung; unvollständige Meldung führt zur Aufforderung. -/
theorem befragung_und_bestandskontrolle :
    befugnis84k heute true (.befragung true true) = some .darf ∧ befugnis84k heute true (.befragung false true) = some .nichtAusDiesemSatz ∧
    befugnis84k heute true (.befragung true false) = some .nichtAusDiesemSatz ∧ befugnis84k heute true .bestandskontrolle = some .darf ∧
    befugnis84k heute false .bestandskontrolle = some .nichtAusDiesemSatz ∧ befugnis84k ⟨2015, 7, 9⟩ true .bestandskontrolle = none ∧
    aufforderungZurVervollstaendigung heute true false = some (.gilt true) ∧ aufforderungZurVervollstaendigung heute true true = some (.gilt false) ∧
    aufforderungZurVervollstaendigung heute false false = some .nichtGeregelt ∧ aufforderungZurVervollstaendigung ⟨2017, 7, 17⟩ true false = none := by decide

/-- **Stichtage:** jede Funktion antwortet ab ihrer gelesenen Fassung. -/
theorem stichtage_unfallinspektion84k :
    (((befugnis84k ⟨2015, 7, 9⟩ true .bestandskontrolle).isNone && (befugnis84k ⟨2015, 7, 10⟩ true .bestandskontrolle).isSome) &&
    ((pruefzeitpunkt ⟨2017, 7, 17⟩ .neu).isNone && (pruefzeitpunkt ⟨2017, 7, 18⟩ .neu).isSome)) = true := by decide

/-- **§ 84k antwortet seit 10. Juli 2015, § 84l erst seit 18. Juli 2017.** -/
theorem beginn_je_funktion_84k :
    ((systemVollstaendig ⟨2016, 1, 1⟩ true true ⟨true, true, true, true⟩).isSome &&
    (inspektionUeberfaellig ⟨2016, 1, 1⟩ ⟨2016, 1, 1⟩ .obere false).isSome &&
    (befugnis84k ⟨2016, 1, 1⟩ true .bestandskontrolle).isSome &&
    (nichtRoutinemaessigeNoetig ⟨2016, 1, 1⟩ ⟨true, false, false, false, false⟩ .ja).isSome &&
    (zusatzinspektionBis ⟨2016, 1, 1⟩ ⟨2016, 1, 1⟩ true).isSome &&
    (behoerdeBis ⟨2016, 1, 1⟩ ⟨2016, 1, 1⟩).isSome &&
    (massnahmenEingeleitet ⟨2016, 1, 1⟩ true true .ja).isSome) = true := by decide +kernel

end AustrianLawLean.GewO.UnfallInspektion84k

import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
import AustrianLawLean.StPO.Nichtigkeitsgruende
import AustrianLawLean.StPO.Rechtsmittelgerichte

/-!
# Kosten des Strafverfahrens: Gebührenfreiheit, Kostenarten, Pauschalkostenbeitrag und Kostenbeitrag bei Diversion (§§ 380 bis 388 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 380 (`NOR40093445`), § 381 (`NOR40229382`), § 382 (`NOR40093448`), § 383 (`NOR12030707`), § 384 (`NOR12030708`), § 385 (`NOR12030709`), § 386 (`NOR12030710`), § 387 (`NOR12030711`), § 388 (`NOR40093486`).

Das Modul rechnet, **wann in Strafsachen keine Gebühren zu entrichten sind** (§ 380), **was zu den Kosten des Strafverfahrens zählt** (§ 381 Abs 1: neun Arten; Z 5 und Z 6 mit ihren Einschränkungen,
Abs 6 Satz 1: Übersetzungshilfe) und **wer sie vorschießt** (Abs 2), **in welchen Grenzen der Pauschalkostenbeitrag zu bemessen ist** (Abs 3: je nach Gericht, Abs 4: Deckel bei bezirksgerichtlicher
Verurteilung, Entfall bei Privatanklage ohne Hauptverhandlung; Abs 5, 5a, 7: welche Umstände zu berücksichtigen sind und welche nicht), **wie hoch die Pauschalen für Dolmetscher und Prozessbegleitung sind** (Abs 1 Z 2a: 159 Euro,
Z 9: bis 1 000 Euro) und **unter welchen Voraussetzungen ein Kostenbeitrag bei Diversion zu leisten ist** (§ 388: bis 250 Euro, tatsächlich bezahlt, mit Nachsicht bei Gefährdung des Unterhalts und der Schadensgutmachung).
Die §§ 383 bis 387 sind aufgehoben. Die Brücken führen zu `StPO.SachlicheZustaendigkeit` (der Spruchkörper bestimmt den Rahmen), `StPO.Rechtsmittelgerichte` (Beschwerde gegen Kostenentscheidungen: Einzelrichter
des Oberlandesgerichts), `StPO.Nichtigkeitsgruende` (die Verbindung von Sperren). Wer die Kosten zu tragen hat, steht in `StPO.Kostenersatzpflicht`
(§§ 389 bis 391), die Kosten der Vertretung in `StPO.KostenVertretung` (§§ 393 bis 395).

Zitate:
* **§ 380 StPO:**
  * § 380: „Sofern die besonderen Vorschriften über die Gerichtsgebühren nichts anderes bestimmen, sind in Strafsachen keine Gebühren zu entrichten.“
* **§ 381 StPO:**
  * § 381 Abs 1 Satz 1: „Die Kosten des Strafverfahrens, die von der zum Kostenersatze verpflichteten Partei zu ersetzen sind, umfassen:“
  * § 381 Abs 1 Z 1: „einen Pauschalkostenbeitrag als Anteil an den im Folgenden nicht besonders angeführten Kosten des Strafverfahrens, einschließlich der Kosten der Ermittlungen der Kriminalpolizei und der zur Durchführung von Anordnungen der Staatsanwaltschaft oder des Gerichts notwendigen Amtshandlungen;“
  * § 381 Abs 1 Z 2: „die Gebühren der Sachverständigen;“
  * § 381 Abs 1 Z 2a: „soweit nicht nach Abs. 6 vorzugehen ist, die Gebühren der Dolmetscher, im Fall einer Bestellung nach § 126 Abs. 2a einen Pauschalbeitrag von 159 Euro;“
  * § 381 Abs 1 Z 3: „eine Vergütung für Auskünfte, Befunde und Gutachten von Behörden (Ämtern, Anstalten) in der Höhe, wie sie für solche Auskünfte, Befunde und Gutachten in Privatangelegenheiten zu entrichten wäre;“
  * § 381 Abs 1 Z 4: „die Kosten der Beförderung und Bewachung des Beschuldigten im Zusammenhang mit seiner Überstellung aus einem anderen Staat sowie die Kosten aus dem Ausland geladener Zeugen;“
  * § 381 Abs 1 Z 5: „die Kosten einer Sicherstellung, einer Auskunft über Bankkonten und über Bankgeschäfte oder der Beschlagnahme von Briefen, der Auskunft über Daten einer Nachrichtenübermittlung und der Überwachung von Nachrichten gemäß §§ 111 Abs. 3, 116 Abs. 6 letzter Satz und 138 Abs. 3, soweit diese Ermittlungsmaßnahmen einen erheblichen Beitrag zur Aufklärung der Tat geleistet haben;“
  * § 381 Abs 1 Z 6: „die Kosten der Vollstreckung des Strafurteiles einschließlich der Kosten der Überstellung von Strafgefangenen in den in- oder ausländischen Strafvollzug, ausgenommen die Kosten des Vollzuges einer Freiheitsstrafe;“
  * § 381 Abs 1 Z 7: „die im Strafverfahren zu entrichtenden Gerichtsgebühren;“
  * § 381 Abs 1 Z 8: „die Kosten der Verteidiger und anderer Vertreter;“
  * § 381 Abs 1 Z 9: „einen Pauschalbetrag als Anteil an den Kosten der Prozessbegleitung (§ 66b) bis zu 1 000 Euro.“
  * § 381 Abs 2: „Diese Kosten werden, soweit sich aus besonderen gesetzlichen Vorschriften nichts anderes ergibt, mit Ausnahme der unter Abs. 1 Z. 3 und 7 bis 9 bezeichneten Kosten vom Bunde vorgeschossen, vorbehaltlich des Rückersatzes nach den Bestimmungen der §§ 389 bis 391.“
  * § 381 Abs 3 Satz 1: „Der Pauschalkostenbeitrag (Abs. 1 Z 1) ist innerhalb der folgenden Grenzen zu bemessen (Abs. 5):“
  * § 381 Abs 3 Z 1: „im Verfahren vor dem Landesgericht als Geschworenengericht von 500 Euro bis 10 000 Euro“
  * § 381 Abs 3 Z 2: „im Verfahren vor dem Landesgericht als Schöffengericht von 250 Euro bis 5 000 Euro“
  * § 381 Abs 3 Z 3: „im Verfahren vor dem Einzelrichter des Landesgerichts von 150 Euro bis 3 000 Euro“
  * § 381 Abs 3 Z 4: „im Verfahren vor dem Bezirksgericht von 50 Euro bis 1 000 Euro“
  * § 381 Abs 4 Satz 1: „Spricht ein Landesgericht lediglich eine Verurteilung wegen einer in die Zuständigkeit der Bezirksgerichte fallenden strafbaren Handlung aus, so darf der Pauschalkostenbeitrag den für das Verfahren vor den Bezirksgerichten vorgesehenen Betrag nicht übersteigen.“
  * § 381 Abs 4 Satz 2: „Im Verfahren vor den Bezirksgerichten auf Grund einer Privatanklage ist ein Pauschalkostenbeitrag nicht zu bestimmen, wenn keine Hauptverhandlung stattgefunden hat und auch keine Zeugen- oder Sachverständigengebühren aufgelaufen sind.“
  * § 381 Abs 5: „Bei Bemessung des Pauschalkostenbeitrages gemäß Abs. 3 sind die Belastung der im Strafverfahren tätigen Behörden und Dienststellen und das Ausmaß der diesen erwachsenen, nicht besonders zu vergütenden Auslagen sowie das Vermögen, das Einkommen und die anderen für die wirtschaftliche Leistungsfähigkeit des Ersatzpflichtigen maßgebenden Umstände zu berücksichtigen.“
  * § 381 Abs 5a: „Bei Bemessung des Pauschalbetrages gemäß Abs. 1 Z 9 sind die Belastung der mit der Prozessbegleitung beauftragten Einrichtung und das Ausmaß ihrer Aufwendungen sowie die im Abs. 5 bezeichneten Umstände der wirtschaftlichen Leistungsfähigkeit des Ersatzpflichtigen zu berücksichtigen.“
  * § 381 Abs 6 Satz 1: „Die Kosten für Übersetzungshilfe (§ 56) bilden keinen Teil der vom Angeklagten zu ersetzenden Kosten.“
  * § 381 Abs 6 Satz 2: „Weitergehende Rechte, die sprachlichen Minderheiten bundesgesetzlich eingeräumt sind, bleiben unberührt.“
  * § 381 Abs 7: „Die durch eine Festnahme verursachten Kosten und die Kosten der Untersuchungshaft sind bei Bemessung des Pauschalkostenbeitrages nicht zu berücksichtigen.“
* **§ 382 StPO:**
  * § 382: „Die Gebühren der Organe der Kriminalpolizei für die Anfertigung von Kopien für Zwecke der Akteneinsicht, Zustellungen, Ladungen, Bewachung oder Beförderung des Beschuldigten oder anderer Personen werden durch besondere bundesgesetzliche Bestimmungen geregelt.“
* **§ 383 StPO:**
  * § 383: „(Aufgehoben)“
* **§ 384 StPO:**
  * § 384: „(Aufgehoben)“
* **§ 385 StPO:**
  * § 385: „(Aufgehoben)“
* **§ 386 StPO:**
  * § 386: „(Aufgehoben)“
* **§ 387 StPO:**
  * § 387: „(Aufgehoben; BGBl. Nr. 145/1969, Art. II Z. 3)“
* **§ 388 StPO:**
  * § 388 Abs 1: „Der vorläufige Rücktritt von der Verfolgung und die vorläufige Einstellung des Verfahrens unter Bestimmung einer Probezeit setzen die Leistung eines Beitrages zu den nach § 381 Abs. 1 Z 1 bis 3 zu ersetzenden Kosten bis zu 250 Euro voraus.“
  * § 388 Abs 2: „Im Fall gemeinnütziger Leistungen oder eines Tatausgleichs kann die Staatsanwaltschaft von der Verfolgung erst zurücktreten oder das Gericht das Strafverfahren erst einstellen, nachdem der Beschuldigte einen Pauschalkostenbeitrag bis zu 250 Euro bezahlt hat.“
  * § 388 Abs 3 Satz 1: „Für die Bemessung der Kostenbeiträge gilt § 381 Abs. 5 sinngemäß.“
  * § 388 Abs 3 Satz 2: „Die Zahlung ist insoweit nachzusehen, als dadurch der zu einer einfachen Lebensführung notwendige Unterhalt des Beschuldigten und seiner Familie, für deren Unterhalt er zu sorgen hat, Schadensgutmachung, Tatfolgenausgleich oder die Erfüllung des Tatausgleichs gefährdet würde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph). Treffer: § 380: 1; § 381: 73 (gelesen: 10); § 382: 0; § 383: 0; § 384: 1; § 385: 0; § 386: 0; § 387: 1; § 388: 3 (alle gelesen).
Unter den Normen „StPO §382“, „StPO §383“, „StPO §385“ und „StPO §386“ verzeichnet das RIS nichts; das heißt nicht, dass es keine Rechtsprechung gibt, die diese Bestimmungen anders zitiert (nicht geprüft). **Bei § 381 sind die
weiteren 63 Treffer nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* **OGH RS0135361** (`ECLI:AT:OGH0002:2025:RS0135361`, 15Os145/24y; 2025-02-26; zu § 381): »Die Kosten einer von der Kriminalpolizei aus eigenem durchgeführten Sicherstellung sind von dieser selbst zu tragen. Sie sind Teil der "Kosten der Ermittlungen der Kriminalpolizei" nach § 381 Abs 1 Z 1 StPO und fließen in den Pauschalkostenbeitrag ein.« Gerechnet in `zifferFuerSicherstellung` (Ziffer 1 für die Sicherstellung aus eigenem).
* **OGH RS0135362** (`ECLI:AT:OGH0002:2025:RS0135362`, 15Os145/24y; 2025-02-26; zu § 381): »Von § 381 Abs 1 Z 5 StPO sind bloß solche Sicherstellungen erfasst, denen eine staatsanwaltschaftliche Anordnung oder ein gerichtlicher Auftrag zu Grunde lag.« Gerechnet in `zifferFuerSicherstellung` (Ziffer 5 nur bei Anordnung).
* **OGH RS0131741** (`ECLI:AT:OGH0002:2017:RS0131741`, 15Os124/17z; 2017-10-24; zu § 381): »Das Einschaltungsentgelt für die Urteilsveröffentlichung nach § 16 Abs 3 MedienG zählt zu den Kosten der Vollstreckung des Strafurteils (§ 381 Abs 1 Z 6 StPO), weshalb im Beschwerdeverfahren Zuständigkeit des Einzelrichters (§ 33 Abs 2 StPO) besteht.« Gerechnet in `kostenpositionZiffer` (Einschaltungsentgelt als Kosten der Vollstreckung) und in `beschwerdeBesetzung`.
* **OGH RS0142737** (`ECLI:AT:OGH0002:2025:RS0142737`, 15Os123/25i (15Os124/25m; 15Os125/25h; 15Os126/25f; 15Os127/25b); 2025-12-17; zu § 388): »Die vorläufige Einstellung des Strafverfahrens unter Bestimmung einer Probezeit kann erst dann erfolgen, wenn der Angeklagte den Beitrag zu den nach § 381 Abs 1 Z 1 bis 3 StPO zu ersetzenden Kosten tatsächlich bezahlt hat.« Gerechnet in `kostenbeitragVoraussetzung` (tatsächlich bezahlt).
* **OGH RS0127646** (`ECLI:AT:OGH0002:2012:RS0127646`, 14Os16/12b (14Os17/12z); 12Os151/12s; 2012-12-13; zu § 388): »Ein Vorgehen nach §§ 199, 203 Abs 1 StPO kann gemäß § 203 Abs 2 StPO unter den dort genannten Voraussetzungen von der Erfüllung bestimmter, als Weisungen (§ 51 StGB) zu erteilender Pflichten abhängig gemacht werden. Die Verpflichtung zur Zahlung von Sachverständigengebühren ist aber exklusiv ‑ und das auch nur hinsichtlich eines Kostenbeitrags ‑ in § 388 Abs 1 iVm § 381 Abs 1 Z 2 StPO geregelt und darf aufgrund der damit verbundenen sanktionssubstituierenden Wirkung nicht statt des Kostenausspruchs oder zusätzlich zu diesem als Weisung erteilt werden.« Gerechnet in `weisungsinhaltZulaessig`.

Gelesen und nicht übernommen:
* **§ 380:** RS0022837 (OGH, 1977; zu den Kosten einer Subsidiaranklage, die es in der heutigen StPO nicht mehr gibt, und zu einem Anspruch der Zivilgerichte auf Ersatz; Altersvermerk: die Fassung der damaligen Bestimmung ist nicht verglichen; anderer Gegenstand).
* **§ 381:** RS0101304 und RS0101475 (OGH; Entscheidung über die Kostenersatzpflicht dem Grunde nach und gesonderter Beschluss über die Höhe: gerechnet in `StPO.KostenVertretung`), RS0132442 (OGH; Vertretungskosten nur bei Schuldspruch: gerechnet in `StPO.KostenVertretung`),
  RS0131084 (OGH; Verfahrenshilfeverteidiger, § 393 Abs 4: gerechnet in `StPO.KostenVertretung`), RS0131085 (OGH; Fahrtkosten des Angeklagten beim Privatankläger: gerechnet in `StPO.Kostenersatzpflicht`), RS0022943 (OGH, zuletzt 2025; Auslagen des betrogenen
  Ehegatten für die Überwachung: Schadenersatz im Zivilrecht, anderer Gegenstand), RS0055773 (OGH, Disziplinarverfahren der Rechtsanwälte; Reisekosten des Anwaltrichters und des Armenanwalts: anderes Verfahren).
* **§ 384:** RS0101330 (OGH, 1953; Verwirkung des Anspruchs auf Sachverständigengebühren: Altersvermerk, der heutige § 384 ist aufgehoben).
* **§ 387:** RS0087344 (OGH, 1978; Anordnung des Vollzugs nach § 3 Abs 1 StVG und Untersuchungshaft: betrifft den Vollzug; gerechnet in `StPO.VollstreckungStrafurteil` bei § 397; der heutige § 387 ist aufgehoben).
* **§ 388:** RS0132442 (OGH; Vertretungskosten nur bei Schuldspruch, nicht bei Diversion: gerechnet in `StPO.KostenVertretung`).

## Spannungen

### § 388 Abs 1: ‚Leistung‘ des Beitrags (Wortlaut) gegen ‚tatsächlich bezahlt‘ (Rechtssatz)
**Art:** Ergänzung

**Wortlaut:** § 388 Abs 1: „Der vorläufige Rücktritt von der Verfolgung und die vorläufige Einstellung des Verfahrens unter Bestimmung einer Probezeit setzen die Leistung eines Beitrages zu den nach § 381 Abs. 1 Z 1 bis 3 zu ersetzenden Kosten bis zu 250 Euro voraus.“ (NOR40093486)

**Rechtsprechung:** OGH RS0142737 (`ECLI:AT:OGH0002:2025:RS0142737`): »Die vorläufige Einstellung des Strafverfahrens unter Bestimmung einer Probezeit kann erst dann erfolgen, wenn der Angeklagte den Beitrag zu den nach § 381 Abs 1 Z 1 bis 3 StPO zu ersetzenden Kosten tatsächlich bezahlt hat.«

**Modell:** Der Text verlangt die Leistung des Beitrags, der Rechtssatz stellt klar, dass die Zahlung geschehen sein muss, bevor die Maßnahme ergeht. Das Modell führt die Zahlung als Eingabe in Cent (gezahlter Betrag) und verlangt, dass sie den zu leistenden Betrag erreicht (notwendige Bedingung, Rechtssatz zu Abs 1 und 2 gleich gerechnet; der Rechtssatz nennt nur die vorläufige Einstellung, die Übertragung auf den vorläufigen Rücktritt folgt dem Wortlaut des Abs 1).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Im Fall des § 126 Abs 2a‘ (§ 381 Abs 1 Z 2a):** Ob der Pauschalbeitrag von 159 Euro an die Stelle der Gebühren der Dolmetscher tritt oder neben sie, sagt der Text nicht; das Modell rechnet nur den Betrag der Pauschale (`dolmetscherPauschalbeitrag`), nicht die Verbindung mit den Gebühren.
* **‚Darf den Betrag nicht übersteigen‘ (§ 381 Abs 4 Satz 1):** Der Satz deckelt den Höchstbetrag; ob auch die Untergrenze des Landesgerichts gegen die des Bezirksgerichts getauscht wird, sagt er nicht. Das Modell deckelt nur den Höchstbetrag (`hoechstbetragPauschalkosten`); die Untergrenzen des Abs 3 bleiben, sie liegen im Rahmen der Deckelung.
* **‚Soweit‘ (§ 381 Abs 1 Z 5) und ‚nur‘ bei der Sicherstellung (RS0135362):** Der erhebliche Beitrag zur Aufklärung der Tat ist notwendige Bedingung der Z 5: Ist er gegeben, folgt die Zugehörigkeit daraus allein nicht (nicht geregelt); fehlt er, ist Z 5 ausgeschlossen; bei offener Wertung ist das Ergebnis offen. Ebenso ist die Anordnung der Staatsanwaltschaft oder des Gerichts bei einer Sicherstellung notwendige Bedingung der Z 5 (`KostenStrafverfahren.zifferFuerSicherstellung`).
* **‚Privatanklage vor dem Bezirksgericht‘ (§ 381 Abs 4 Satz 2):** Eine Privatanklage kennt nur das Bezirksgericht; der Entfall des Pauschalkostenbeitrags gilt nur dort (Eingabe: das Gericht). Für ein anderes Gericht sagt der Satz nichts (nicht geregelt).
* **‚Insoweit‘ und die vier Fälle der Gefährdung (§ 388 Abs 3 Satz 2):** Der Text lässt offen, wie sich die Teilbeträge der vier genannten Gefährdungen zueinander verhalten; das Modell nimmt als nachzusehenden Teil den größten der vier Teilbeträge (Annahme: die Teile überschneiden sich).
* **‚Bis zu 250 Euro‘ (§ 388 Abs 1 und 2):** Abs 1 nennt einen Beitrag zu den Kosten der Z 1 bis 3, Abs 2 einen Pauschalkostenbeitrag; beide haben dieselbe Grenze, das Modell rechnet sie mit einem Betrag (Annahme).
* **‚Soweit sich aus besonderen gesetzlichen Vorschriften nichts anderes ergibt‘ (§ 381 Abs 2) und ‚sofern die besonderen Vorschriften … nichts anderes bestimmen‘ (§ 380):** Ob eine besondere Vorschrift etwas anderes bestimmt, ist Eingabe (Wertung); das Gesetz nennt sie nicht.

## Befunde

* **Gebührenfreiheit (`gebuehrenfrei_beispiele`):** Ohne abweichende Sondervorschrift sind in Strafsachen keine Gebühren zu entrichten; bestimmt eine Sondervorschrift anderes, sagt § 380 nichts (kein Umkehrschluss auf ‚Gebühren sind zu entrichten‘); ob eine Sondervorschrift anderes bestimmt, ist offen, wenn die Wertung offen ist.
* **Rahmen (`rahmen_beispiele`):** Die Grenzen des Pauschalkostenbeitrags je Gericht, beidseitig (Geschworenengericht 500 bis 10 000 Euro, Schöffengericht 250 bis 5 000 Euro, Einzelrichter 150 bis 3 000 Euro, Bezirksgericht 50 bis 1 000 Euro); bei bezirksgerichtlicher Verurteilung durch ein Landesgericht höchstens 1 000 Euro; bei Privatanklage vor dem Bezirksgericht ohne Hauptverhandlung und ohne aufgelaufene Zeugen- und Sachverständigengebühren kein Pauschalkostenbeitrag (bei einem anderen Gericht sagt der Satz nichts).
* **Kostenarten (`kostenarten_beispiele`):** Z 5 (Ermittlungsmaßnahmen) nur, soweit erheblicher Beitrag zur Aufklärung (Wertung; ‚ja‘ allein genügt nicht: nicht geregelt, ‚nein‘ schließt aus) und bei Anordnung (RS0135362); Z 6 ohne die Kosten des Vollzugs einer Freiheitsstrafe; Übersetzungshilfe nach § 56 kein Teil der vom Angeklagten zu ersetzenden Kosten; Pauschale für Dolmetscher 159 Euro, für die Prozessbegleitung bis 1 000 Euro.
* **Diversion (`kostenbeitrag_beispiele`):** Der Kostenbeitrag bis 250 Euro ist notwendige Bedingung des vorläufigen Rücktritts, der vorläufigen Einstellung, der gemeinnützigen Leistungen und des Tatausgleichs; soweit die Zahlung den Unterhalt oder die Schadensgutmachung gefährdet, ist sie nachzusehen.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Beträge sind Cent.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, Lauf nach den Änderungen aus dem Review): 76 Mutanten, 69 gültig, 69 getötet, 0 überlebt, 7 ungültig. Im ersten Lauf überlebten zwei Mutanten an den Konstanten, die `beschwerdeBesetzung` an `zaehltZuDenKosten` weitergab; die Funktion nimmt diese zwei Tatsachen jetzt als Eingaben, neue Beispiele decken sie ab. Sätze ohne brechenden Mutanten: `gebuehrenfrei_beispiele` (von Hand gebrochen: `KostenStrafverfahren.gebuehrenfrei` bei offener Wertung ‚nicht geregelt‘; der Bau scheitert an diesem Satz). Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `KostenStrafverfahren.gebuehrenfrei`, `vomBundVorgeschossen`, `KostenStrafverfahren.beruecksichtigen`, `weisungsinhaltZulaessig`.

## Nicht modelliert

* @nicht-modelliert p381/abs6/satz2: Vorbehalt zugunsten weitergehender Rechte sprachlicher Minderheiten nach anderen Bundesgesetzen; der Satz ordnet keine eigene Rechtsfolge an, ohne Rechenregel.
* @nicht-modelliert p382/t1: Verweisung auf besondere bundesgesetzliche Bestimmungen über die Gebühren der Organe der Kriminalpolizei; der Satz nennt weder Voraussetzung noch Höhe noch Frist, ohne Rechenregel.
* @nicht-modelliert p383/t1: § 383 ist aufgehoben (Anmerkung „(Aufgehoben)“ im RIS), ohne Rechtsinhalt.
* @nicht-modelliert p384/t1: § 384 ist aufgehoben (Anmerkung „(Aufgehoben)“ im RIS), ohne Rechtsinhalt.
* @nicht-modelliert p385/t1: § 385 ist aufgehoben (Anmerkung „(Aufgehoben)“ im RIS), ohne Rechtsinhalt.
* @nicht-modelliert p386/t1: § 386 ist aufgehoben (Anmerkung „(Aufgehoben)“ im RIS), ohne Rechtsinhalt.
* @nicht-modelliert p387/t1: § 387 ist aufgehoben (BGBl. Nr. 145/1969, Art. II Z. 3; Anmerkung im RIS), ohne Rechtsinhalt.

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 380 bis 388 StPO, OGH RS0135361, RS0135362, RS0131741, RS0142737, RS0127646 | `gebuehrenfrei_beispiele`, `rahmen_beispiele`, `kostenarten_beispiele`, `kostenbeitrag_beispiele`, `pauschale_nie_ueber_rahmen`

namespace AustrianLawLean.StPO.KostenStrafverfahren

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.AntragEinstellung (vonWertungVerbot)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht Aufgabenbesetzung)
open AustrianLawLean.StPO.Nichtigkeitsgruende (geltendmachungMoeglich)
open AustrianLawLean.StPO.Rechtsmittelgerichte (Rechtsmittelsache)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 380: Gebührenfreiheit -/

/-- § 380: Sofern die besonderen Vorschriften über die Gerichtsgebühren nichts anderes bestimmen, sind in Strafsachen keine Gebühren zu entrichten: Bestimmen sie nichts anderes (`nein`), `besteht` die Gebührenfreiheit; bestimmen sie anderes (`ja`), sagt § 380 nichts (`nichtGeregelt`, kein Umkehrschluss auf ‚Gebühren sind zu entrichten‘); ob sie anderes bestimmen, ist Eingabe, `offen` bleibt `offen`.
    * @key p380/t1 -/
def gebuehrenfrei (besondereVorschriftBestimmtAnderes : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.nicht besondereVorschriftBestimmtAnderes)

/-! ## § 381 Abs 1, 2 und 6: Kostenarten und Vorschuss -/

/-- Die Arten der Kosten des Strafverfahrens (§ 381 Abs 1 Z 1 bis 9). -/
inductive Kostenart where
  /-- Z 1: ein Pauschalkostenbeitrag als Anteil an den nicht besonders angeführten Kosten, einschließlich der Kosten der Ermittlungen der Kriminalpolizei. -/
  | pauschalkostenbeitrag
  /-- Z 2: die Gebühren der Sachverständigen. -/
  | sachverstaendigengebuehren
  /-- Z 2a: die Gebühren der Dolmetscher (und der Pauschalbeitrag bei einer Bestellung nach § 126 Abs 2a). -/
  | dolmetschergebuehren
  /-- Z 3: eine Vergütung für Auskünfte, Befunde und Gutachten von Behörden. -/
  | behoerdenverguetung
  /-- Z 4: die Kosten der Beförderung und Bewachung des Beschuldigten bei der Überstellung aus einem anderen Staat und die Kosten aus dem Ausland geladener Zeugen. -/
  | ueberstellungUndAuslandszeugen
  /-- Z 5: die Kosten einer Sicherstellung, einer Auskunft über Bankkonten, der Beschlagnahme von Briefen, der Auskunft über Daten einer Nachrichtenübermittlung und der Überwachung von Nachrichten. -/
  | ermittlungsmassnahmen
  /-- Z 6: die Kosten der Vollstreckung des Strafurteils. -/
  | vollstreckungDesUrteils
  /-- Z 7: die im Strafverfahren zu entrichtenden Gerichtsgebühren. -/
  | gerichtsgebuehren
  /-- Z 8: die Kosten der Verteidiger und anderer Vertreter. -/
  | kostenVerteidigerVertreter
  /-- Z 9: ein Pauschalbetrag als Anteil an den Kosten der Prozessbegleitung. -/
  | prozessbegleitungspauschale
  deriving DecidableEq, Repr

/-- § 381 Abs 1 Satz 1 und Z 1 bis 9, Abs 6 Satz 1: Die Kosten, die von der zum Kostenersatz verpflichteten Partei zu ersetzen sind, umfassen die neun Arten. Z 5 gilt nur, soweit die Ermittlungsmaßnahmen einen erheblichen Beitrag zur Aufklärung der Tat geleistet haben (Wertung; „soweit“ ist notwendige Bedingung: bei `nein` ist die Art `ausgeschlossen`, bei `ja` folgt daraus allein nichts, `nichtGeregelt`, bei `offen` bleibt es `offen`); Z 6 nimmt die Kosten des Vollzuges einer Freiheitsstrafe aus (`ausgeschlossen`, wenn die Kosten solche des Vollzugs sind; ob eine andere Ziffer sie erfasst, sagt der Text nicht).
    Die Kosten für Übersetzungshilfe (§ 56) bilden keinen Teil der vom Angeklagten zu ersetzenden Kosten (Abs 6 Satz 1): Ist der Ersatzpflichtige der Angeklagte und sind es Kosten der Übersetzungshilfe, ist jede Art `ausgeschlossen` (die Sperre schlägt die Ziffer, wenn sie feststeht); für den Privatankläger sagt der Satz nichts. Alle übrigen Arten sind umfasst (`besteht`); für Z 5 sagt die Bestimmung bei erheblichem Beitrag nur, dass die Art nicht schon deshalb ausscheidet.
    * @key p381/abs1/satz1
    * @key p381/abs1/z1
    * @key p381/abs1/z2
    * @key p381/abs1/z2a
    * @key p381/abs1/z3
    * @key p381/abs1/z4
    * @key p381/abs1/z5
    * @key p381/abs1/z6
    * @key p381/abs1/z7
    * @key p381/abs1/z8
    * @key p381/abs6/satz1 -/
def zaehltZuDenKosten (k : Kostenart) (erheblicherBeitragZurAufklaerung : Wertung) (vollzugEinerFreiheitsstrafe : Bool) (kostenDerUebersetzungshilfe ersatzpflichtigerIstAngeklagter : Bool) : Ausgang :=
  geltendmachungMoeglich
    (if kostenDerUebersetzungshilfe && ersatzpflichtigerIstAngeklagter then .ausgeschlossen else .nichtGeregelt)
    (match k with
      | .ermittlungsmassnahmen => vonWertungNotwendig erheblicherBeitragZurAufklaerung
      | .vollstreckungDesUrteils => if vollzugEinerFreiheitsstrafe then .ausgeschlossen else .besteht
      | _ => .besteht)

/-- Wie die Sicherstellung zustande kam (Rechtsprechung zu § 381 Abs 1 Z 1 und Z 5). -/
inductive Sicherstellungsanlass where
  /-- Die Kriminalpolizei hat aus eigenem sichergestellt. -/
  | ausEigenemDerKriminalpolizei
  /-- Eine Anordnung der Staatsanwaltschaft oder ein gerichtlicher Auftrag liegt zugrunde. -/
  | aufAnordnungOderAuftrag
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0135361, RS0135362) zu § 381 Abs 1 Z 1 und Z 5: Die Kosten einer von der Kriminalpolizei aus eigenem durchgeführten Sicherstellung sind von dieser selbst zu tragen; sie sind Teil der ‚Kosten der Ermittlungen der Kriminalpolizei‘ nach Z 1 und fließen in den Pauschalkostenbeitrag ein (Z 1: `besteht`). Von Z 5 sind bloß solche Sicherstellungen erfasst, denen eine staatsanwaltschaftliche Anordnung oder ein gerichtlicher Auftrag zugrunde lag (aus eigenem: Z 5 `ausgeschlossen`); bei Anordnung gilt Z 5 nach ihrem Text nur, soweit ein erheblicher Beitrag zur Aufklärung geleistet wurde (Wertung, notwendige Bedingung: `nein` ist `ausgeschlossen`, `ja` allein `nichtGeregelt`), und Z 1 sagt der Rechtssatz nichts (`nichtGeregelt`). Für jede andere Ziffer sagen die Rechtssätze nichts.
    * Rechtsprechung zu § 381. -/
def zifferFuerSicherstellung (a : Sicherstellungsanlass) (z : Kostenart) (erheblicherBeitragZurAufklaerung : Wertung) : Ausgang :=
  match z with
  | .pauschalkostenbeitrag => if a = .ausEigenemDerKriminalpolizei then .besteht else .nichtGeregelt
  | .ermittlungsmassnahmen => if a = .ausEigenemDerKriminalpolizei then .ausgeschlossen else vonWertungNotwendig erheblicherBeitragZurAufklaerung
  | _ => .nichtGeregelt

/-- Eine Kostenposition, deren Ziffer die Rechtsprechung festlegt (RS0131741). -/
inductive Kostenposition where
  /-- Das Einschaltungsentgelt für die Urteilsveröffentlichung nach § 16 Abs 3 MedienG. -/
  | einschaltungsentgeltUrteilsveroeffentlichung
  /-- Die Kosten einer Sicherstellung aus eigenem der Kriminalpolizei. -/
  | sicherstellungAusEigenem
  /-- Gebühren eines Sachverständigen. -/
  | sachverstaendigengebuehr
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0131741) zu § 381 Abs 1 Z 6: Das Einschaltungsentgelt für die Urteilsveröffentlichung nach § 16 Abs 3 MedienG zählt zu den Kosten der Vollstreckung des Strafurteils (Z 6); die Ziffern der übrigen Positionen folgen den eigenen Wortlauten (RS0135361: Sicherstellung aus eigenem: Z 1; Gebühr des Sachverständigen: Z 2).
    * Rechtsprechung zu § 381. -/
def kostenpositionZiffer : Kostenposition → Kostenart
  | .einschaltungsentgeltUrteilsveroeffentlichung => .vollstreckungDesUrteils
  | .sicherstellungAusEigenem => .pauschalkostenbeitrag
  | .sachverstaendigengebuehr => .sachverstaendigengebuehren

/-- Rechtsprechung (RS0131741) zu § 381 Abs 1 Z 6 und § 33 Abs 2: Über die Beschwerde gegen eine Kostenentscheidung zu dieser Position entscheidet der Einzelrichter des Oberlandesgerichts: Das Modell fragt `StPO.Rechtsmittelgerichte` nach der Besetzung für die Beschwerde gegen Entscheidungen über die Kosten des Strafverfahrens und nach dem Gericht (Brücke); es gibt die Besetzung zurück, wenn die Position zu den Kosten zählt (`zaehltZuDenKosten` nicht `ausgeschlossen`), sonst nichts.
    * Rechtsprechung zu § 381. -/
def beschwerdeBesetzung (p : Kostenposition) (erheblicherBeitragZurAufklaerung : Wertung) (vollzugEinerFreiheitsstrafe kostenDerUebersetzungshilfe ersatzpflichtigerIstAngeklagter : Bool) : Option Gerichtsstufe × Option Aufgabenbesetzung :=
  if zaehltZuDenKosten (kostenpositionZiffer p) erheblicherBeitragZurAufklaerung vollzugEinerFreiheitsstrafe kostenDerUebersetzungshilfe ersatzpflichtigerIstAngeklagter = .ausgeschlossen then (none, none)
  else (some (Rechtsmittelsache.gericht .beschwerdeKostenLandesgericht), Rechtsmittelsache.besetzung .beschwerdeKostenLandesgericht)

/-- § 381 Abs 2: Diese Kosten werden, soweit sich aus besonderen gesetzlichen Vorschriften nichts anderes ergibt, mit Ausnahme der unter Abs 1 Z 3 und 7 bis 9 bezeichneten Kosten vom Bund vorgeschossen, vorbehaltlich des Rückersatzes nach den §§ 389 bis 391: Für die Arten Z 1, 2, 2a, 4, 5 und 6 `besteht` der Vorschuss des Bundes, wenn keine besondere Vorschrift anderes bestimmt (`nein`; Wertung, hinreichend); für die Arten Z 3 und Z 7 bis 9 ordnet Abs 2 ihn nicht an (`nichtGeregelt`); `offen` bleibt `offen`.
    * @key p381/abs2 -/
def vomBundVorgeschossen (k : Kostenart) (besondereVorschriftBestimmtAnderes : Wertung) : Ausgang :=
  match k with
  | .behoerdenverguetung | .gerichtsgebuehren | .kostenVerteidigerVertreter | .prozessbegleitungspauschale => .nichtGeregelt
  | _ => vonWertungHinreichend (Wertung.nicht besondereVorschriftBestimmtAnderes)

/-- § 381 Abs 1 Z 2a (zweiter Teil): Im Fall einer Bestellung nach § 126 Abs 2a ein Pauschalbeitrag von 159 Euro (15 900 Cent); ohne eine solche Bestellung nennt die Ziffer keinen Pauschalbeitrag (`none`, nicht null Cent).
    * @key p381/abs1/z2a -/
def dolmetscherPauschalbeitrag (bestellungNach126Abs2a : Bool) : Option Nat := if bestellungNach126Abs2a then some 15900 else none

/-- § 381 Abs 1 Z 9: Ein Pauschalbetrag als Anteil an den Kosten der Prozessbegleitung bis zu 1 000 Euro (100 000 Cent): Der bemessene Betrag (Eingabe; Abs 5a: Belastung der Einrichtung und Aufwendungen, wirtschaftliche Leistungsfähigkeit) ist höchstens der Höchstbetrag.
    * @key p381/abs1/z9 -/
def prozessbegleitungsPauschale (bemessen : Nat) : Nat := min bemessen 100000

/-! ## § 381 Abs 3, 4 und 7: Rahmen des Pauschalkostenbeitrags -/

/-- § 381 Abs 3 Satz 1 und Z 1 bis 4: Der Pauschalkostenbeitrag ist innerhalb folgender Grenzen zu bemessen (Cent, Untergrenze und Obergrenze): Geschworenengericht 500 bis 10 000 Euro, Schöffengericht 250 bis 5 000 Euro, Einzelrichter des Landesgerichts 150 bis 3 000 Euro, Bezirksgericht 50 bis 1 000 Euro.
    * @key p381/abs3/satz1
    * @key p381/abs3/z1
    * @key p381/abs3/z2
    * @key p381/abs3/z3
    * @key p381/abs3/z4 -/
def pauschalrahmenCent : Hauptverfahrensgericht → Nat × Nat
  | .geschworenengericht => (50000, 1000000)
  | .schoeffengericht => (25000, 500000)
  | .landesgerichtEinzelrichter => (15000, 300000)
  | .bezirksgericht => (5000, 100000)

/-- § 381 Abs 4 Satz 1: Spricht ein Landesgericht lediglich eine Verurteilung wegen einer in die Zuständigkeit der Bezirksgerichte fallenden strafbaren Handlung aus, so darf der Pauschalkostenbeitrag den für das Verfahren vor den Bezirksgerichten vorgesehenen Betrag nicht übersteigen: Der Höchstbetrag eines Landesgerichts sinkt auf den des Bezirksgerichts; für das Bezirksgericht ändert der Satz nichts (Wortlautfrage: die Untergrenze bleibt, siehe Kopf).
    * @key p381/abs4/satz1 -/
def hoechstbetragPauschalkosten (g : Hauptverfahrensgericht) (lediglichBezirksgerichtlicheVerurteilung : Bool) : Nat :=
  if g ≠ .bezirksgericht && lediglichBezirksgerichtlicheVerurteilung then (pauschalrahmenCent .bezirksgericht).2 else (pauschalrahmenCent g).2

/-- § 381 Abs 4 Satz 2: Im Verfahren vor den Bezirksgerichten aufgrund einer Privatanklage ist ein Pauschalkostenbeitrag nicht zu bestimmen, wenn keine Hauptverhandlung stattgefunden hat und auch keine Zeugen- oder Sachverständigengebühren aufgelaufen sind: Ist das Gericht das Bezirksgericht, liegt eine Privatanklage vor und sind die beiden anderen Umstände gegeben, ist die Bestimmung `ausgeschlossen`; fehlt einer, sagt der Satz nichts (`nichtGeregelt`, kein Umkehrschluss auf eine Pflicht zur Bestimmung). Vor einem anderen Gericht gibt es die Ausnahme nicht (der Satz nennt nur das Verfahren vor den Bezirksgerichten): Das Gericht ist Eingabe, so dass die Lage ‚Privatanklage vor dem Geschworenengericht‘ keinen eigenen Ausnahmefall ergibt.
    * @key p381/abs4/satz2 -/
def pauschalbeitragZuBestimmen (g : Hauptverfahrensgericht) (privatanklage keineHauptverhandlung keineZeugenOderSachverstaendigengebuehren : Bool) : Ausgang :=
  if g = .bezirksgericht && privatanklage && keineHauptverhandlung && keineZeugenOderSachverstaendigengebuehren then .ausgeschlossen else .nichtGeregelt

/-- § 381 Abs 3 und 4: Ein bemessener Pauschalkostenbeitrag (Cent) ist zulässig (`besteht`), wenn er in den Grenzen des Gerichts liegt (Untergrenze und Obergrenze, mit dem Deckel nach Abs 4 Satz 1) und nicht nach Abs 4 Satz 2 entfällt; liegt er außerhalb, ist er `ausgeschlossen`; entfällt er nach Abs 4 Satz 2, ist nur der Betrag null zulässig (`besteht`), jeder andere `ausgeschlossen`.
    * @key p381/abs3/satz1
    * @key p381/abs4/satz1
    * @key p381/abs4/satz2 -/
def pauschalbeitragZulaessig (g : Hauptverfahrensgericht) (lediglichBezirksgerichtlicheVerurteilung privatanklage keineHauptverhandlung keineZeugenOderSachverstaendigengebuehren : Bool) (bemessen : Nat) : Ausgang :=
  match pauschalbeitragZuBestimmen g privatanklage keineHauptverhandlung keineZeugenOderSachverstaendigengebuehren with
  | .ausgeschlossen => if bemessen = 0 then .besteht else .ausgeschlossen
  | _ => if (pauschalrahmenCent g).1 ≤ bemessen && bemessen ≤ hoechstbetragPauschalkosten g lediglichBezirksgerichtlicheVerurteilung then .besteht else .ausgeschlossen

/-- Der Gegenstand der Bemessung (§ 381 Abs 5 und 5a). -/
inductive Bemessungsgegenstand where
  /-- Der Pauschalkostenbeitrag nach Abs 1 Z 1 und Abs 3. -/
  | pauschalkostenbeitrag
  /-- Der Pauschalbetrag für die Prozessbegleitung nach Abs 1 Z 9. -/
  | prozessbegleitung
  deriving DecidableEq, Repr

/-- Die Umstände, die bei der Bemessung zur Sprache kommen (§ 381 Abs 5, 5a, 7). -/
inductive Bemessungsumstand where
  | belastungDerBehoerden
  | nichtBesondersVerguetetAuslagen
  | vermoegen
  | einkommen
  | andereUmstaendeDerLeistungsfaehigkeit
  | belastungDerProzessbegleitungseinrichtung
  | aufwendungenDerProzessbegleitungseinrichtung
  | kostenDerFestnahme
  | kostenDerUntersuchungshaft
  deriving DecidableEq, Repr

/-- § 381 Abs 5, 5a und 7: Bei Bemessung des Pauschalkostenbeitrags sind die Belastung der im Strafverfahren tätigen Behörden und Dienststellen, das Ausmaß der nicht besonders zu vergütenden Auslagen, das Vermögen, das Einkommen und die anderen für die wirtschaftliche Leistungsfähigkeit maßgebenden Umstände zu berücksichtigen (`besteht`); die durch eine Festnahme verursachten Kosten und die Kosten der Untersuchungshaft sind dabei nicht zu berücksichtigen (`ausgeschlossen`, Abs 7); für die Umstände der Prozessbegleitung sagt der Absatz nichts (`nichtGeregelt`).
    Bei Bemessung des Pauschalbetrags für die Prozessbegleitung (Abs 5a) sind die Belastung der Einrichtung, das Ausmaß ihrer Aufwendungen und die im Abs 5 bezeichneten Umstände der wirtschaftlichen Leistungsfähigkeit (Vermögen, Einkommen, andere Umstände) zu berücksichtigen (`besteht`); die Belastung der Behörden, die Auslagen und die Kosten der Festnahme und der Untersuchungshaft nennt Abs 5a nicht (`nichtGeregelt`; Abs 7 gilt nach seinem Wortlaut nur für den Pauschalkostenbeitrag).
    * @key p381/abs5
    * @key p381/abs5a
    * @key p381/abs7 -/
def beruecksichtigen (g : Bemessungsgegenstand) (u : Bemessungsumstand) : Ausgang :=
  match g, u with
  | .pauschalkostenbeitrag, .kostenDerFestnahme | .pauschalkostenbeitrag, .kostenDerUntersuchungshaft => .ausgeschlossen
  | .pauschalkostenbeitrag, .belastungDerBehoerden | .pauschalkostenbeitrag, .nichtBesondersVerguetetAuslagen | .pauschalkostenbeitrag, .vermoegen
  | .pauschalkostenbeitrag, .einkommen | .pauschalkostenbeitrag, .andereUmstaendeDerLeistungsfaehigkeit => .besteht
  | .prozessbegleitung, .belastungDerProzessbegleitungseinrichtung | .prozessbegleitung, .aufwendungenDerProzessbegleitungseinrichtung
  | .prozessbegleitung, .vermoegen | .prozessbegleitung, .einkommen | .prozessbegleitung, .andereUmstaendeDerLeistungsfaehigkeit => .besteht
  | _, _ => .nichtGeregelt

/-! ## § 388: Kostenbeitrag bei Diversion -/

/-- Die Maßnahmen, für die § 388 einen Kostenbeitrag verlangt. -/
inductive Massnahme388 where
  /-- Abs 1: der vorläufige Rücktritt von der Verfolgung (unter Bestimmung einer Probezeit). -/
  | vorlaeufigerRuecktritt
  /-- Abs 1: die vorläufige Einstellung des Verfahrens unter Bestimmung einer Probezeit. -/
  | vorlaeufigeEinstellung
  /-- Abs 2: der Rücktritt oder die Einstellung nach gemeinnützigen Leistungen. -/
  | gemeinnuetzigeLeistungen
  /-- Abs 2: der Rücktritt oder die Einstellung nach einem Tatausgleich. -/
  | tatausgleich
  /-- Eine andere Maßnahme (zum Beispiel ein Geldbetrag nach § 200). -/
  | andere
  deriving DecidableEq, Repr

/-- Die vier Fälle, in denen die Zahlung nachzusehen ist, mit dem jeweils gefährdeten Teilbetrag in Cent (§ 388 Abs 3 Satz 2). -/
structure Gefaehrdung388 where
  /-- Der Teil, dessen Zahlung den zu einer einfachen Lebensführung notwendigen Unterhalt des Beschuldigten und seiner Familie gefährden würde. -/
  unterhalt : Nat
  /-- Der Teil, dessen Zahlung die Schadensgutmachung gefährden würde. -/
  schadensgutmachung : Nat
  /-- Der Teil, dessen Zahlung den Tatfolgenausgleich gefährden würde. -/
  tatfolgenausgleich : Nat
  /-- Der Teil, dessen Zahlung die Erfüllung des Tatausgleichs gefährden würde. -/
  tatausgleich : Nat
  deriving DecidableEq, Repr

/-- § 388 Abs 3 Satz 2: Die Zahlung ist insoweit nachzusehen, als dadurch der notwendige Unterhalt, die Schadensgutmachung, der Tatfolgenausgleich oder die Erfüllung des Tatausgleichs gefährdet würde: Der nachzusehende Teil ist der größte der vier Teilbeträge (Annahme: die Teile überschneiden sich).
    * @key p388/abs3/satz2 -/
def nachzusehenderTeil (g : Gefaehrdung388) : Nat := max (max g.unterhalt g.schadensgutmachung) (max g.tatfolgenausgleich g.tatausgleich)

/-- § 388 Abs 1, 2 und Abs 3 Satz 1 und 2: Der Beitrag beträgt bis zu 250 Euro (25 000 Cent); für die Bemessung gilt § 381 Abs 5 sinngemäß (der Betrag `bemessen` ist die Eingabe aus dieser Bemessung, `beruecksichtigen` für den Pauschalkostenbeitrag); die Zahlung ist insoweit nachzusehen, als sie die genannten Güter gefährden würde. Der zu leistende Betrag ist der bemessene Betrag, höchstens 250 Euro, vermindert um den nachzusehenden Teil (nie unter null).
    * @key p388/abs1
    * @key p388/abs2
    * @key p388/abs3/satz1
    * @key p388/abs3/satz2 -/
def zuLeistenderKostenbeitrag (bemessen : Nat) (g : Gefaehrdung388) : Nat := min bemessen 25000 - nachzusehenderTeil g

/-- § 388 Abs 1 und 2 sowie Rechtsprechung (RS0142737): Der vorläufige Rücktritt und die vorläufige Einstellung setzen die Leistung eines Beitrags voraus (Abs 1), und im Fall gemeinnütziger Leistungen oder eines Tatausgleichs kann die Staatsanwaltschaft erst zurücktreten oder das Gericht das Verfahren erst einstellen, nachdem der Beschuldigte den Pauschalkostenbeitrag bezahlt hat (Abs 2): Die Zahlung des zu leistenden Betrags (`gezahlt`, tatsächlich bezahlt, nicht bloß zugesagt) ist notwendige Bedingung: Ist sie nicht erreicht, ist die Maßnahme `ausgeschlossen`; ist sie erreicht, folgt daraus allein nichts (`nichtGeregelt`: die übrigen Voraussetzungen der Diversion sagt § 388 nicht). Für andere Maßnahmen sagt § 388 nichts (`nichtGeregelt`).
    * @key p388/abs1
    * @key p388/abs2
    * Rechtsprechung zu § 388. -/
def kostenbeitragVoraussetzung (m : Massnahme388) (zuLeisten gezahlt : Nat) : Ausgang :=
  match m with
  | .andere => .nichtGeregelt
  | _ => if zuLeisten ≤ gezahlt then .nichtGeregelt else .ausgeschlossen

/-- Was als Weisung bei einem Vorgehen nach den §§ 199 und 203 erteilt werden soll (RS0127646). -/
inductive Weisungsinhalt where
  /-- Die Zahlung von Sachverständigengebühren an die Stelle des Kostenausspruchs oder zusätzlich zu ihm. -/
  | sachverstaendigengebuehrenStattOderNeben
  /-- Der Kostenbeitrag nach § 388 Abs 1 in Verbindung mit § 381 Abs 1 Z 2. -/
  | kostenbeitragNach388
  /-- Eine andere Weisung. -/
  | andere
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0127646) zu § 388 Abs 1: Die Verpflichtung zur Zahlung von Sachverständigengebühren ist exklusiv und nur hinsichtlich eines Kostenbeitrags in § 388 Abs 1 in Verbindung mit § 381 Abs 1 Z 2 geregelt und darf wegen der sanktionssubstituierenden Wirkung nicht statt des Kostenausspruchs oder zusätzlich zu diesem als Weisung erteilt werden: Die Zahlung von Sachverständigengebühren statt oder neben dem Kostenausspruch als Weisung ist `ausgeschlossen`; der Kostenbeitrag nach § 388 `besteht` als Weg; für andere Weisungen sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 388. -/
def weisungsinhaltZulaessig : Weisungsinhalt → Ausgang
  | .sachverstaendigengebuehrenStattOderNeben => .ausgeschlossen
  | .kostenbeitragNach388 => .besteht
  | .andere => .nichtGeregelt

/-! ## Sätze -/

/-- Ein zulässiger bemessener Pauschalkostenbeitrag ist null (bei Entfall nach Abs 4 Satz 2) oder liegt im Rahmen des Abs 3 für das Gericht, für jedes Gericht und jede Eingabe der Umstände (der Deckel nach Abs 4 Satz 1 senkt nur die Obergrenze). -/
theorem pauschale_nie_ueber_rahmen (g : Hauptverfahrensgericht) (a b c d : Bool) (n : Nat) (h : pauschalbeitragZulaessig g a b c d n = .besteht) :
    n = 0 ∨ ((pauschalrahmenCent g).1 ≤ n ∧ n ≤ (pauschalrahmenCent g).2) := by
  have hd : hoechstbetragPauschalkosten g a ≤ (pauschalrahmenCent g).2 := by
    cases g <;> cases a <;> decide
  unfold pauschalbeitragZulaessig at h
  split at h
  · split at h
    · left; assumption
    · cases h
  · split at h
    · rename_i hc
      right
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
      exact ⟨hc.1, Nat.le_trans hc.2 hd⟩
    · cases h

/-- Der Pauschalbetrag für die Prozessbegleitung übersteigt nie den Höchstbetrag von 1 000 Euro (100 000 Cent) und nie den bemessenen Betrag. -/
theorem prozessbegleitung_nie_ueber_hoechstbetrag (n : Nat) : prozessbegleitungsPauschale n ≤ 100000 ∧ prozessbegleitungsPauschale n ≤ n := by
  unfold prozessbegleitungsPauschale; omega

/-- Der Kostenbeitrag nach § 388 übersteigt nie 250 Euro (25 000 Cent) und nie den bemessenen Betrag. -/
theorem kostenbeitrag_nie_ueber_250 (n : Nat) (g : Gefaehrdung388) : zuLeistenderKostenbeitrag n g ≤ 25000 ∧ zuLeistenderKostenbeitrag n g ≤ n := by
  unfold zuLeistenderKostenbeitrag; omega

/-- Ist die Zahlung durch den Unterhalt in voller Höhe gefährdet, ist nichts zu leisten (der Kostenbeitrag ist ganz nachzusehen). -/
theorem kostenbeitrag_ganz_nachgesehen (n : Nat) (g : Gefaehrdung388) (h : 25000 ≤ g.unterhalt) : zuLeistenderKostenbeitrag n g = 0 := by
  unfold zuLeistenderKostenbeitrag nachzusehenderTeil
  omega

/-- Die Übersetzungshilfe ist für den Angeklagten nie Teil der zu ersetzenden Kosten, für jede Art, jede Eingabe der Wertung und jede Einschränkung der Z 6 (Abs 6 Satz 1). -/
theorem uebersetzungshilfe_nie_teil_der_kosten (k : Kostenart) (w : Wertung) (b : Bool) :
    zaehltZuDenKosten k w b true true = .ausgeschlossen := by
  cases k <;> cases w <;> cases b <;> decide

/-- Für den Privatankläger (kein Angeklagter) sagt Abs 6 Satz 1 nichts: Die Übersetzungshilfe ändert die Kostenart nicht. -/
theorem uebersetzungshilfe_privatanklaeger_unveraendert (k : Kostenart) (w : Wertung) (b : Bool) :
    zaehltZuDenKosten k w b true false = zaehltZuDenKosten k w b false false := by
  cases k <;> cases w <;> cases b <;> decide

/-- Brücke zu `StPO.Rechtsmittelgerichte`: Die Beschwerde gegen eine Kostenentscheidung geht an das Oberlandesgericht, der Einzelrichter entscheidet (für jede Position, die zu den Kosten zählt, und jede Wertung). -/
theorem beschwerde_kosten_einzelrichter_olg (p : Kostenposition) (w : Wertung) (b u a : Bool)
    (h : zaehltZuDenKosten (kostenpositionZiffer p) w b u a ≠ .ausgeschlossen) :
    beschwerdeBesetzung p w b u a = (some .oberlandesgericht, some .einzelrichter) := by
  unfold beschwerdeBesetzung
  split
  · exact absurd ‹_› h
  · rfl

/-! ## Beispiele -/

/-- Beispiele zu § 380: Bestimmt keine Sondervorschrift anderes, besteht die Gebührenfreiheit; bestimmt sie anderes, sagt § 380 nichts; offen bleibt offen. -/
theorem gebuehrenfrei_beispiele :
    gebuehrenfrei .nein = .besteht ∧ gebuehrenfrei .ja = .nichtGeregelt ∧ gebuehrenfrei .offen = .offen := by
  decide

/-- Beispiele zum Rahmen (Cent), beidseitig: Geschworenengericht 50 000 und 1 000 000, Schöffengericht 25 000 und 500 000, Einzelrichter 15 000 und 300 000, Bezirksgericht 5 000 und 100 000; je Untergrenze und Obergrenze zulässig, eins darunter oder darüber nicht; Deckel bei bezirksgerichtlicher Verurteilung (Landesgericht: 100 000 statt 300 000 beim Einzelrichter); keine Bestimmung bei Privatanklage ohne Hauptverhandlung und ohne Gebühren (null ist zulässig, jeder andere Betrag nicht). -/
theorem rahmen_beispiele :
    pauschalrahmenCent .geschworenengericht = (50000, 1000000) ∧ pauschalrahmenCent .schoeffengericht = (25000, 500000) ∧
    pauschalrahmenCent .landesgerichtEinzelrichter = (15000, 300000) ∧ pauschalrahmenCent .bezirksgericht = (5000, 100000) ∧
    pauschalbeitragZulaessig .geschworenengericht false false false false 50000 = .besteht ∧ pauschalbeitragZulaessig .geschworenengericht false false false false 49999 = .ausgeschlossen ∧
    pauschalbeitragZulaessig .geschworenengericht false false false false 1000000 = .besteht ∧ pauschalbeitragZulaessig .geschworenengericht false false false false 1000001 = .ausgeschlossen ∧
    pauschalbeitragZulaessig .schoeffengericht false false false false 25000 = .besteht ∧ pauschalbeitragZulaessig .schoeffengericht false false false false 24999 = .ausgeschlossen ∧
    pauschalbeitragZulaessig .schoeffengericht false false false false 500000 = .besteht ∧ pauschalbeitragZulaessig .schoeffengericht false false false false 500001 = .ausgeschlossen ∧
    pauschalbeitragZulaessig .landesgerichtEinzelrichter false false false false 15000 = .besteht ∧ pauschalbeitragZulaessig .landesgerichtEinzelrichter false false false false 14999 = .ausgeschlossen ∧
    pauschalbeitragZulaessig .landesgerichtEinzelrichter false false false false 300000 = .besteht ∧ pauschalbeitragZulaessig .landesgerichtEinzelrichter false false false false 300001 = .ausgeschlossen ∧
    pauschalbeitragZulaessig .bezirksgericht false false false false 5000 = .besteht ∧ pauschalbeitragZulaessig .bezirksgericht false false false false 4999 = .ausgeschlossen ∧
    pauschalbeitragZulaessig .bezirksgericht false false false false 100000 = .besteht ∧ pauschalbeitragZulaessig .bezirksgericht false false false false 100001 = .ausgeschlossen ∧
    hoechstbetragPauschalkosten .landesgerichtEinzelrichter true = 100000 ∧ hoechstbetragPauschalkosten .landesgerichtEinzelrichter false = 300000 ∧
    hoechstbetragPauschalkosten .geschworenengericht true = 100000 ∧ hoechstbetragPauschalkosten .bezirksgericht true = 100000 ∧
    pauschalbeitragZulaessig .landesgerichtEinzelrichter true false false false 100000 = .besteht ∧ pauschalbeitragZulaessig .landesgerichtEinzelrichter true false false false 100001 = .ausgeschlossen ∧
    pauschalbeitragZuBestimmen .bezirksgericht true true true = .ausgeschlossen ∧ pauschalbeitragZuBestimmen .bezirksgericht false true true = .nichtGeregelt ∧
    pauschalbeitragZuBestimmen .bezirksgericht true false true = .nichtGeregelt ∧ pauschalbeitragZuBestimmen .bezirksgericht true true false = .nichtGeregelt ∧
    pauschalbeitragZuBestimmen .geschworenengericht true true true = .nichtGeregelt ∧ pauschalbeitragZuBestimmen .schoeffengericht true true true = .nichtGeregelt ∧
    pauschalbeitragZulaessig .geschworenengericht false true true true 50000 = .besteht ∧ pauschalbeitragZulaessig .geschworenengericht false true true true 0 = .ausgeschlossen ∧
    pauschalbeitragZulaessig .bezirksgericht false true true true 0 = .besteht ∧ pauschalbeitragZulaessig .bezirksgericht false true true true 5000 = .ausgeschlossen ∧
    pauschalbeitragZulaessig .bezirksgericht false true true false 5000 = .besteht ∧
    beruecksichtigen .pauschalkostenbeitrag .vermoegen = .besteht ∧ beruecksichtigen .pauschalkostenbeitrag .belastungDerBehoerden = .besteht ∧
    beruecksichtigen .pauschalkostenbeitrag .nichtBesondersVerguetetAuslagen = .besteht ∧ beruecksichtigen .pauschalkostenbeitrag .einkommen = .besteht ∧
    beruecksichtigen .pauschalkostenbeitrag .andereUmstaendeDerLeistungsfaehigkeit = .besteht ∧
    beruecksichtigen .pauschalkostenbeitrag .kostenDerFestnahme = .ausgeschlossen ∧ beruecksichtigen .pauschalkostenbeitrag .kostenDerUntersuchungshaft = .ausgeschlossen ∧
    beruecksichtigen .pauschalkostenbeitrag .belastungDerProzessbegleitungseinrichtung = .nichtGeregelt ∧
    beruecksichtigen .prozessbegleitung .belastungDerProzessbegleitungseinrichtung = .besteht ∧ beruecksichtigen .prozessbegleitung .aufwendungenDerProzessbegleitungseinrichtung = .besteht ∧
    beruecksichtigen .prozessbegleitung .vermoegen = .besteht ∧ beruecksichtigen .prozessbegleitung .einkommen = .besteht ∧
    beruecksichtigen .prozessbegleitung .andereUmstaendeDerLeistungsfaehigkeit = .besteht ∧
    beruecksichtigen .prozessbegleitung .belastungDerBehoerden = .nichtGeregelt ∧ beruecksichtigen .prozessbegleitung .kostenDerFestnahme = .nichtGeregelt ∧
    beruecksichtigen .prozessbegleitung .nichtBesondersVerguetetAuslagen = .nichtGeregelt := by
  decide

/-- Beispiele zu den Kostenarten: Ziffer 5 nur bei erheblichem Beitrag, Ziffer 6 ohne den Vollzug einer Freiheitsstrafe, Übersetzungshilfe für den Angeklagten ausgeschlossen, für den Privatankläger nicht; der Vorschuss des Bundes mit Ausnahme der Ziffern 3 und 7 bis 9; die Pauschale für Dolmetscher (159 Euro bei Bestellung, sonst keine) und Prozessbegleitung (höchstens 1 000 Euro); die Ziffern der Sicherstellung und des Einschaltungsentgelts. -/
theorem kostenarten_beispiele :
    zaehltZuDenKosten .ermittlungsmassnahmen .ja false false false = .nichtGeregelt ∧ zaehltZuDenKosten .ermittlungsmassnahmen .nein false false false = .ausgeschlossen ∧
    zaehltZuDenKosten .ermittlungsmassnahmen .offen false false false = .offen ∧
    zaehltZuDenKosten .vollstreckungDesUrteils .nein false false false = .besteht ∧ zaehltZuDenKosten .vollstreckungDesUrteils .nein true false false = .ausgeschlossen ∧
    zaehltZuDenKosten .pauschalkostenbeitrag .nein false false false = .besteht ∧ zaehltZuDenKosten .gerichtsgebuehren .nein false false false = .besteht ∧
    zaehltZuDenKosten .dolmetschergebuehren .nein false true true = .ausgeschlossen ∧ zaehltZuDenKosten .dolmetschergebuehren .nein false true false = .besteht ∧
    zaehltZuDenKosten .ermittlungsmassnahmen .offen false true true = .ausgeschlossen ∧ zaehltZuDenKosten .ermittlungsmassnahmen .offen false false true = .offen ∧
    vomBundVorgeschossen .pauschalkostenbeitrag .nein = .besteht ∧ vomBundVorgeschossen .sachverstaendigengebuehren .nein = .besteht ∧
    vomBundVorgeschossen .dolmetschergebuehren .nein = .besteht ∧ vomBundVorgeschossen .ueberstellungUndAuslandszeugen .nein = .besteht ∧
    vomBundVorgeschossen .ermittlungsmassnahmen .nein = .besteht ∧ vomBundVorgeschossen .vollstreckungDesUrteils .nein = .besteht ∧
    vomBundVorgeschossen .pauschalkostenbeitrag .ja = .nichtGeregelt ∧ vomBundVorgeschossen .pauschalkostenbeitrag .offen = .offen ∧
    vomBundVorgeschossen .behoerdenverguetung .nein = .nichtGeregelt ∧ vomBundVorgeschossen .gerichtsgebuehren .nein = .nichtGeregelt ∧
    vomBundVorgeschossen .kostenVerteidigerVertreter .nein = .nichtGeregelt ∧ vomBundVorgeschossen .prozessbegleitungspauschale .nein = .nichtGeregelt ∧
    dolmetscherPauschalbeitrag true = some 15900 ∧ dolmetscherPauschalbeitrag false = none ∧
    prozessbegleitungsPauschale 100000 = 100000 ∧ prozessbegleitungsPauschale 100001 = 100000 ∧ prozessbegleitungsPauschale 99999 = 99999 ∧
    zifferFuerSicherstellung .ausEigenemDerKriminalpolizei .pauschalkostenbeitrag .ja = .besteht ∧ zifferFuerSicherstellung .ausEigenemDerKriminalpolizei .ermittlungsmassnahmen .ja = .ausgeschlossen ∧
    zifferFuerSicherstellung .aufAnordnungOderAuftrag .ermittlungsmassnahmen .ja = .nichtGeregelt ∧ zifferFuerSicherstellung .aufAnordnungOderAuftrag .ermittlungsmassnahmen .nein = .ausgeschlossen ∧
    zifferFuerSicherstellung .aufAnordnungOderAuftrag .ermittlungsmassnahmen .offen = .offen ∧ zifferFuerSicherstellung .aufAnordnungOderAuftrag .pauschalkostenbeitrag .ja = .nichtGeregelt ∧
    zifferFuerSicherstellung .ausEigenemDerKriminalpolizei .gerichtsgebuehren .ja = .nichtGeregelt ∧
    kostenpositionZiffer .einschaltungsentgeltUrteilsveroeffentlichung = .vollstreckungDesUrteils ∧ kostenpositionZiffer .sicherstellungAusEigenem = .pauschalkostenbeitrag ∧
    kostenpositionZiffer .sachverstaendigengebuehr = .sachverstaendigengebuehren ∧
    beschwerdeBesetzung .einschaltungsentgeltUrteilsveroeffentlichung .nein false false false = (some .oberlandesgericht, some .einzelrichter) ∧
    beschwerdeBesetzung .einschaltungsentgeltUrteilsveroeffentlichung .nein true false false = (none, none) ∧
    beschwerdeBesetzung .einschaltungsentgeltUrteilsveroeffentlichung .nein false true true = (none, none) ∧
    beschwerdeBesetzung .einschaltungsentgeltUrteilsveroeffentlichung .nein false true false = (some .oberlandesgericht, some .einzelrichter) ∧
    beschwerdeBesetzung .einschaltungsentgeltUrteilsveroeffentlichung .nein false false true = (some .oberlandesgericht, some .einzelrichter) := by
  decide

/-- Beispiele zu § 388: Die Zahlung des zu leistenden Betrags (Cent) ist notwendig, für vorläufigen Rücktritt, vorläufige Einstellung, gemeinnützige Leistungen und Tatausgleich, nicht für andere Maßnahmen; beidseitig (der volle Betrag genügt, einen Cent weniger nicht); der Betrag höchstens 250 Euro und um den nachzusehenden Teil (größter der vier Teilbeträge) gemindert; die Weisung zu Sachverständigengebühren. -/
theorem kostenbeitrag_beispiele :
    nachzusehenderTeil ⟨10000, 20000, 5000, 0⟩ = 20000 ∧ nachzusehenderTeil ⟨10000, 20000, 5000, 30000⟩ = 30000 ∧ nachzusehenderTeil ⟨10000, 0, 0, 0⟩ = 10000 ∧
    nachzusehenderTeil ⟨0, 0, 5000, 0⟩ = 5000 ∧ nachzusehenderTeil ⟨0, 0, 0, 0⟩ = 0 ∧
    zuLeistenderKostenbeitrag 30000 ⟨0, 0, 0, 0⟩ = 25000 ∧ zuLeistenderKostenbeitrag 20000 ⟨0, 0, 0, 0⟩ = 20000 ∧ zuLeistenderKostenbeitrag 20000 ⟨5000, 0, 0, 0⟩ = 15000 ∧
    zuLeistenderKostenbeitrag 30000 ⟨0, 0, 3000, 0⟩ = 22000 ∧ zuLeistenderKostenbeitrag 20000 ⟨25000, 0, 0, 0⟩ = 0 ∧
    kostenbeitragVoraussetzung .vorlaeufigerRuecktritt 25000 25000 = .nichtGeregelt ∧ kostenbeitragVoraussetzung .vorlaeufigerRuecktritt 25000 24999 = .ausgeschlossen ∧
    kostenbeitragVoraussetzung .vorlaeufigeEinstellung 25000 25000 = .nichtGeregelt ∧ kostenbeitragVoraussetzung .vorlaeufigeEinstellung 25000 24999 = .ausgeschlossen ∧
    kostenbeitragVoraussetzung .gemeinnuetzigeLeistungen 25000 25000 = .nichtGeregelt ∧ kostenbeitragVoraussetzung .gemeinnuetzigeLeistungen 25000 24999 = .ausgeschlossen ∧
    kostenbeitragVoraussetzung .tatausgleich 25000 25000 = .nichtGeregelt ∧ kostenbeitragVoraussetzung .tatausgleich 25000 24999 = .ausgeschlossen ∧
    kostenbeitragVoraussetzung .andere 25000 0 = .nichtGeregelt ∧ kostenbeitragVoraussetzung .tatausgleich 0 0 = .nichtGeregelt ∧
    weisungsinhaltZulaessig .sachverstaendigengebuehrenStattOderNeben = .ausgeschlossen ∧ weisungsinhaltZulaessig .kostenbeitragNach388 = .besteht ∧
    weisungsinhaltZulaessig .andere = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.KostenStrafverfahren

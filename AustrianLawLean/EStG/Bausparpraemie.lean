import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Bausparen: pauschale Erstattung von Einkommensteuer (Lohnsteuer) für Bausparbeiträge (§ 108 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 108 (`NOR40263378`).

Wer Beiträge an eine inländische Bausparkasse leistet, bekommt auf Antrag Einkommensteuer (Lohnsteuer) pauschal erstattet: ein jährlich festgesetzter Prozentsatz der Beiträge, höchstens aus 1 200 Euro, für Partner und Kinder zusätzlich je bis 1 200 Euro. Wird das
Guthaben zu früh zurückgezahlt, ist die Erstattung zurückzufordern. Die pensionsbezogene Parallelvorschrift (§ 108a, Prozentsatz 2,75 % zuzüglich des Satzes des § 108 Abs 1) steht in `EStG.PensionsvorsorgePraemie`.

Zitate:
* **§ 108 EStG 1988:**
  * § 108 Abs 1 Satz 1: „Leistet ein unbeschränkt Steuerpflichtiger (§ 1 Abs. 2) Beiträge an eine Bausparkasse, die ihre Geschäftsleitung oder ihren Sitz im Inland hat, so wird ihm auf Antrag Einkommensteuer (Lohnsteuer) erstattet.“
  * § 108 Abs 1 Satz 2: „Die Erstattung erfolgt mit einem Pauschbetrag, der sich nach einem Prozentsatz der im jeweiligen Kalenderjahr geleisteten Beiträge bemißt.“
  * § 108 Abs 1 Satz 3: „Dieser Prozentsatz wird in dem diesem Kalenderjahr vorangehenden Berechnungsjahr wie folgt ermittelt:“
  * § 108 Abs 1 Z 1: „Der Durchschnitt der von der Oesterreichischen Nationalbank veröffentlichten Umlaufgewichteten Durchschnittsrendite für Bundesanleihen (Periodendurchschnitte) oder einer entsprechenden Nachfolgetabelle für den Zeitraum vom 1. Oktober des Vorjahres bis zum 30. September des Berechnungsjahres wird um 25% vermindert und um 0,8 erhöht.“
  * § 108 Abs 1 Z 2 Satz 1: „Der sich nach Z 1 ergebende Prozentsatz ist zu halbieren und auf halbe Prozentpunkte auf- oder abzurunden.“
  * § 108 Abs 1 Z 2 Satz 2: „Er darf nicht weniger als 1,5 und nicht mehr als 4 betragen.“
  * § 108 Abs 1 Schlussteil Satz 1: „Der Prozentsatz ist vom Bundesminister für Finanzen bis zu jedem 30. November eines jeden Berechnungsjahres festzusetzen und im Amtsblatt zur Wiener Zeitung kundzumachen.“
  * § 108 Abs 1 Schlussteil Satz 2: „Er ist bei Ermittlung der Pauschbeträge des folgenden Kalenderjahres anzuwenden.“
  * § 108 Abs 1 Schlussteil Satz 3: „Die Erstattung steht dem Steuerpflichtigen nur für jeweils einen Bausparvertrag zu.“
  * § 108 Abs 2 Satz 1: „Die Einkommensteuer (Lohnsteuer) darf dem Steuerpflichtigen nur für die Leistung von Beiträgen bis zu 1.200 Euro jährlich erstattet werden.“
  * § 108 Abs 2 Satz 2: „Die Erstattung erhöht sich durch Anwendung des Prozentsatzes gemäß Abs. 1 auf weitere Beiträge für den unbeschränkt steuerpflichtigen (Ehe)Partner (§ 106 Abs. 3) und für jedes Kind (§ 106) bis zu einer jährlichen Beitragsleistung von jeweils 1.200 Euro pro Person, sofern diesen Personen nicht im selben Kalenderjahr auf Grund einer eigenen Abgabenerklärung (Abs. 3 erster Satz) Erstattungsbeträge zustehen oder sofern diese Personen nicht im selben Kalenderjahr in der Abgabenerklärung (Abs. 3) eines anderen Steuerpflichtigen für einen Erhöhungsbetrag zu berücksichtigen sind.“
  * § 108 Abs 2 Satz 3: „(Ehe)Partner (§ 106 Abs. 3) und Kinder, für die dem Steuerpflichtigen in einem Kalenderjahr Erhöhungsbeträge zustehen, dürfen im selben Kalenderjahr keine Einkommen(Lohn) steuererstattung geltend machen.“
  * § 108 Abs 2 Satz 4: „Sie können jedoch erklären, daß die im Rahmen des betreffenden Bausparvertrages für sie geltend gemachten Erhöhungsbeträge dem Steuerpflichtigen ab dem folgenden Kalenderjahr nicht mehr zustehen sollen.“
  * § 108 Abs 2 Satz 5: „Diese Erklärung ist auf dem amtlichen Vordruck in zweifacher Ausfertigung bis 30. November bei der Abgabenbehörde im Wege der Bausparkasse abzugeben, mit der der Steuerpflichtige den betreffenden Bausparvertrag abgeschlossen hat.“
  * § 108 Abs 2 Satz 6: „Für Personen, die eine solche Erklärung abgegeben haben, stehen dem Steuerpflichtigen Erhöhungsbeträge ab dem folgenden Kalenderjahr nicht mehr zu.“
  * § 108 Abs 2 Satz 7: „Die Bausparkasse ist verpflichtet, binnen zwei Wochen den Steuerpflichtigen durch Übermittlung der zweiten Erklärungsausfertigung vom Wegfall der Erhöhungsbeträge zu verständigen.“
  * § 108 Abs 2 Satz 8: „Eine Mitteilungspflicht im Sinne des Abs. 4 vorletzter Satz besteht nicht.“
  * § 108 Abs 2 Satz 9: „Im Kalenderjahr der Auflösung des Vertrages dürfen die in der Abgabenerklärung für die Erhöhung der Erstattung berücksichtigten Personen abweichend von den Bestimmungen des zweiten und dritten Satzes nach erfolgter Vertragsauflösung insoweit eine Einkommen(Lohn)steuererstattung geltend machen, als eine Einkommen(Lohn)steuererstattung nicht im Rahmen des aufgelösten Vertrages für sie in Anspruch genommen wurde.“
  * § 108 Abs 2 Satz 10: „Die im Jahr der Auflösung des Vertrages geltend gemachte Einkommen(Lohn) steuererstattung ist dabei gleichmäßig auf den Steuerpflichtigen und die mitberücksichtigten Personen aufzuteilen.“
  * § 108 Abs 2 Satz 11: „Im Kalenderjahr der Auflösung stehen nur so viele Zwölftel der Erstattung zu, als volle Kalendermonate bis zur Rückzahlung des Guthabens oder von Teilen desselben vergangen sind.“
  * § 108 Abs 3 Z 1 Satz 1: „Der Steuerpflichtige hat die Erstattung auf dem amtlichen Vordruck im Wege der Bausparkasse bei der Abgabenbehörde zu beantragen und dabei zu erklären, dass die in den Abs. 1 und 2 angeführten Voraussetzungen vorliegen.“
  * § 108 Abs 3 Z 1 Satz 2: „Diese Abgabenerklärung ist mit dem Antrag auf Abschluss des Bausparvertrages, auf Grund dessen die Einkommensteuer (Lohnsteuer) erstattet werden soll, abzugeben.“
  * § 108 Abs 3 Z 2 Satz 1: „In der Abgabenerklärung sind die Sozialversicherungsnummer des Antragstellers und die Versicherungsnummern jener Personen, für die Erhöhungsbeträge geltend gemacht werden, anzuführen.“
  * § 108 Abs 3 Z 2 Satz 2: „Wurde eine Sozialversicherungsnummer nicht vergeben, ist jeweils das Geburtsdatum anstelle der Sozialversicherungsnummer anzuführen.“
  * § 108 Abs 3 Z 3: „Mit dem Todestag des Steuerpflichtigen sowie mit dem Tag der Übertragung eines Bausparvertrages bei Aufteilung ehelichen Gebrauchsvermögens und ehelicher Ersparnisse anlässlich der Scheidung, Aufhebung oder Nichtigerklärung der Ehe oder der Übertragung auf einen eingetragenen Partner bei Aufteilung des partnerschaftlichen Gebrauchsvermögens und der partnerschaftlichen Ersparnisse anlässlich der Auflösung oder Nichtigerklärung der eingetragenen Partnerschaft, verliert die Abgabenerklärung ihre Wirksamkeit.“
  * § 108 Abs 3 Z 4 Satz 1: „Die Abgabenerklärung kann widerrufen werden; ebenso kann auf Erhöhungsbeträge (Abs. 2) verzichtet werden.“
  * § 108 Abs 3 Z 4 Satz 2: „Sowohl der Widerruf als auch der Verzicht sind erst mit Beginn des nächstfolgenden Kalenderjahres wirksam.“
  * § 108 Abs 4 Satz 1: „Erhöhungsbeträge (Abs. 2), die erst nach einer Antragstellung im Sinne des Abs. 3 geltend gemacht werden, sind erst ab jenem Kalenderjahr zu berücksichtigen, zu dessen Beginn die maßgeblichen Voraussetzungen gegeben waren, sofern ein entsprechender Antrag spätestens bis 31. Jänner dieses Jahres gestellt wird.“
  * § 108 Abs 4 Satz 2: „Der Steuerpflichtige hat den Wegfall der für die Erstattung bzw. für die Gewährung von Erhöhungsbeträgen maßgeblichen Voraussetzungen im Wege der Bausparkasse innerhalb eines Monats der Abgabenbehörde mitzuteilen.“
  * § 108 Abs 4 Satz 3: „Eine solche Änderung ist erst nach Ablauf des Kalenderjahres zu berücksichtigen, in dem sie eingetreten ist.“
  * § 108 Abs 5 Satz 1: „Die pauschale Erstattung erfolgt durch die Bausparkasse, bei welcher der Bausparvertrag abgeschlossen worden ist.“
  * § 108 Abs 5 Satz 2: „Diese fordert den zu erstattenden Steuerbetrag beim Finanzamt für Großbetriebe an.“
  * § 108 Abs 5 Satz 3: „Das Finanzamt überweist der Bausparkasse den Betrag zugunsten des Bausparkontos des Steuerpflichtigen.“
  * § 108 Abs 5 Satz 4: „Voraussetzung für diese Überweisung ist, daß die Bausparkasse die im Antrag und der Erklärung nach Abs. 3 angegebenen Daten im Wege des Datenträgeraustausches oder der automationsunterstützten Datenübermittlung meldet.“
  * § 108 Abs 5 Satz 5: „Der Bundesminister für Finanzen wird ermächtigt, den Inhalt der Meldung und das Verfahren des Datenträgeraustausches und der automationsunterstützten Datenübermittlung mit Verordnung festzulegen.“
  * § 108 Abs 5 Satz 6: „In der Verordnung kann vorgesehen werden, daß sich die Bausparkasse einer bestimmten geeigneten öffentlich-rechtlichen oder privatrechtlichen Übermittlungsstelle zu bedienen hat.“
  * § 108 Abs 6 Satz 1: „Zu Unrecht erstattete Einkommensteuer (Lohnsteuer) ist vom Steuerpflichtigen zurückzufordern.“
  * § 108 Abs 6 Satz 2: „Als zu Unrecht erstattet gelten auch Erstattungsbeträge, wenn vor Ablauf von sechs Jahren seit Vertragsabschluss Beiträge, die als Grundlage einer Steuererstattung geleistet wurden, und die erstattete Steuer selbst ganz oder zum Teil zurückgezahlt werden oder die Ansprüche aus dem Bausparvertrag als Sicherstellung dienen.“
  * § 108 Abs 6 Satz 3: „Die zurückzufordernden Beträge sind durch die Bausparkasse einzubehalten.“
  * § 108 Abs 6 Satz 4: „Die Bausparkasse hat die einbehaltenen Beträge gegen den zu erstattenden Steuerbetrag (Abs. 5) zu verrechnen.“
  * § 108 Abs 7 Satz 1: „Eine Rückforderung gemäß Abs. 6 hat zu unterbleiben, wenn“
  * § 108 Abs 7 Z 1: „Beiträge in den Fällen des Abs. 3 Z 3 zurückgezahlt werden,“
  * § 108 Abs 7 Z 2 Satz 1: „der Steuerpflichtige erklärt, dass die zurückgezahlten Beiträge oder die Sicherstellung für Maßnahmen im Sinne des § 1 Abs. 3 Z 1, Abs. 4 und 5 des Bausparkassengesetzes, BGBl. Nr. 532/1993, durch und für den Steuerpflichtigen verwendet werden.“
  * § 108 Abs 7 Z 2 Satz 2: „Eine Rückforderung hat auch dann zu unterbleiben, wenn die Maßnahmen im Sinne des § 1 Abs. 3 Z 1 des Bausparkassengesetzes durch oder für im Abs. 2 genannte Personen gesetzt werden.“
  * § 108 Abs 7 Z 2 Satz 3: „Dem Finanzamt ist die Höhe der zurückgezahlten Steuererstattung mitzuteilen.“
  * § 108 Abs 7 Z 2 Satz 4: „Die Mitteilung hat im Wege des Datenträgeraustausches oder der automationsunterstützten Datenübermittlung zu erfolgen.“
  * § 108 Abs 7 Z 2 Satz 5: „Der Bundesminister für Finanzen wird ermächtigt, den Inhalt der Meldung und das Verfahren des Datenträgeraustausches und der automationsunterstützten Datenübermittlung mit Verordnung festzulegen.“
  * § 108 Abs 7 Z 2 Satz 6: „In der Verordnung kann vorgesehen werden, dass sich die Bausparkasse einer bestimmten geeigneten öffentlich-rechtlichen oder privatrechtlichen Übermittlungsstelle zu bedienen hat.“
  * § 108 Abs 7 Z 3: „Beiträge gemäß § 13 Abs. 1 Einlagensicherungs- und Anlegerentschädigungsgesetz (ESAEG), BGBl. I Nr. 117/2015, zurückgezahlt werden.“
  * § 108 Abs 8: „Einkommensteuer(Lohnsteuer) erstattungen und Rückforderungsansprüche, die sich auf Grund der Abs. 1 bis 7 ergeben, gelten als Abgaben im Sinne der Bundesabgabenordnung.“
  * § 108 Abs 9 Satz 1: „Erstattungsbeträge, die keinen vollen Centbetrag ergeben, sind auf volle Cent abzurunden oder aufzurunden.“
  * § 108 Abs 9 Satz 2: „Hiebei sind Beträge unter 0,5 Cent abzurunden, Beträge ab 0,5 Cent aufzurunden.“
  * § 108 Abs 10 Satz 1: „Sobald das Guthaben aus dem Bausparvertrag ganz oder zum Teil zurückgezahlt wird oder die Ansprüche aus dem Bausparvertrag als Sicherstellung dienen, kann der Bausparvertrag nicht mehr die Grundlage für eine Steuererstattung bilden, wobei es unmaßgeblich ist, ob eine Rückforderung im Sinne der Abs. 7 bis 9 zu erfolgen hat.“
  * § 108 Abs 10 Satz 2: „Dies gilt auch, wenn dem Steuerpflichtigen nach Ablauf von sechs Jahren seit Vertragsabschluß in einem der folgenden Kalenderjahre keine Steuer mehr zu erstatten war.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 108 (0 Treffer; 0 Treffer heißt nur: unter der Norm „EStG 1988 §108“ ist im RIS (Justiz) nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (keine Rechtsprechung gelesen).

**Wortlautfragen:**
* Jahrestag (einheitliche Regel im Paket EStG 5): Weil der Text hier mit „vor Ablauf“, „mehr als“, „Frist von“ oder „nach dem Beginn“ formuliert und die Richtung am Jahrestag nicht eindeutig ist, ist der Jahrestag `offen`; Fristen mit „binnen“, „innerhalb“, „bis“ oder „mindestens“ enden dagegen am Jahrestag (Lesart nach § 108 Abs 2 BAO, nicht gelesen) und geben ein sicheres Ergebnis (siehe `ZinsenLizenzgebuehren`).
* Abs 1 Z 2 Satz 1: „Der sich nach Z 1 ergebende Prozentsatz ist zu halbieren und auf halbe Prozentpunkte auf- oder abzurunden.“ Ob ein Wert genau in der Mitte (0,25 Prozentpunkte über einem halben Prozentpunkt) auf- oder abgerundet wird, sagt der Text nicht; das Modell rundet kaufmännisch auf (`prozentsatzBp`).
* Abs 1 Z 1: Die „Umlaufgewichteten Durchschnittsrendite für Bundesanleihen“ der Oesterreichischen Nationalbank (Periodendurchschnitte, 1. Oktober des Vorjahres bis 30. September) ist Eingabe, in Hundertstel Prozent (Basispunkten). „um 25% vermindert und um 0,8 erhöht“ liest das Modell als: mal 3/4, plus 0,8 Prozentpunkte.
* Abs 2 Satz 2: „für den unbeschränkt steuerpflichtigen (Ehe)Partner (§ 106 Abs. 3) und für jedes Kind“: Das Adjektiv „unbeschränkt steuerpflichtigen“ steht vor „(Ehe)Partner“; ob es auch für die Kinder gilt, sagt der Text nicht. Das Modell verlangt es nur beim Partner (Lesart); Kinder ohne unbeschränkte Steuerpflicht
  zählen mit (`erhoehungsbasis`).
* Abs 2 Satz 2: Die Erhöhungsbeträge werden auf die Gesamtsumme der Bemessungsgrundlagen mit dem Prozentsatz berechnet und einmal auf Cent gerundet; der Text sagt nicht, ob je Person gerundet wird (`erstattung`).
* Abs 2 Satz 10: „gleichmäßig auf den Steuerpflichtigen und die mitberücksichtigten Personen aufzuteilen“; was mit einem Rest unter einem Cent je Person geschieht, sagt der Text nicht (`aufteilung` gibt den Rest gesondert aus).
* Abs 6 Satz 2: „wenn vor Ablauf von sechs Jahren seit Vertragsabschluss Beiträge, die als Grundlage einer Steuererstattung geleistet wurden, und die erstattete Steuer selbst ganz oder zum Teil zurückgezahlt werden oder die Ansprüche aus dem Bausparvertrag als Sicherstellung dienen“: Das Modell liest
  (Beiträge und Steuer zurückgezahlt) oder Sicherstellung. Ob der sechste Jahrestag noch zur Frist gehört, sagt der Text nicht; und „gelten auch“ lässt andere Gründe für zu Unrecht erstattete Beträge (Satz 1) unberührt. Das Ergebnis ist daher `ja` (Satz 2 greift) oder `offen`, nie `nein` (`unrechtErstattet`).

## Befunde

* **Der Prozentsatz liegt immer zwischen 1,5 und 4 Prozent und wächst mit der Rendite (`prozentsatz_grenzen`, `prozentsatz_monoton`).** Bei einer Rendite von 3,00 % ergibt sich 1,5 %; bei sehr niedriger Rendite greift die Untergrenze, bei sehr hoher die Obergrenze.
* **Die Erstattung ist auf 1 200 Euro Beiträge je Person gedeckelt (`erstattung_beispiele`).** Zusätzliche Erhöhungsbeträge gibt es nur für Personen, die nicht selbst erstattet bekommen und nicht bei einem anderen Steuerpflichtigen berücksichtigt sind.
* **Im Jahr der Auflösung gelten Zwölftel (`zwoelftel_beispiele`):** Pro vollem Kalendermonat bis zur Rückzahlung ein Zwölftel der Erstattung.
* **Satz 2 greift nur vor dem sechsten Jahrestag des Vertragsabschlusses (`rueckforderung_sechs_jahre`); danach ist offen, nicht nein.**

**Annahmen:**
* Beträge in Cent, Prozentsätze in Hundertstel Prozent (Basispunkten; 150 sind 1,5 %). Die Rundung auf Cent folgt Abs 9 (unter 0,5 Cent ab-, ab 0,5 Cent aufrunden), also kaufmännisch.
* Die Eigenschaft einer Person als Partner im Sinn des § 106 Abs 3 oder Kind im Sinn des § 106 ist Eingabe (siehe `EStG.Kinderzuschlag`: `istPartner`, `istKind`).

## Mutationstest

`tools/mutiere.py`, Stand 15. Dezember 2026 (nach der Korrekturrunde): 151 Mutanten, 143 gültig, 142 getötet, 1 überlebt (8 ungültig). Sätze ohne brechenden Mutanten und Definitionen ohne Killer: keine. Der eine Überlebende ändert in `erhoehungAbJahr` den Tag 31 in 32 in einem Datumsvergleich: Es gibt keinen 32. Jänner, daher kein Unterschied für gültige Daten (äquivalent).

## Kundmachung auf EVI

**Heute:** § 6 Abs 1 Satz 1 WZEVI-Gesetz (`NOR40252952`): „Die in Bundesgesetzen angeordneten Verlautbarungen in der Wiener Zeitung oder im Amtsblatt zur Wiener Zeitung haben anstelle dieses Mediums auf EVI zu erfolgen.“ (seit 1. Juli 2023, § 12 Abs 1 und 2, `NOR40269681`). EVI ist die Elektronische Verlautbarungs- und Informationsplattform des Bundes. Die Festsetzung ist heute auf EVI kundzumachen.

## Nicht modelliert

* @nicht-modelliert p108/abs3/z1/satz1: Form und Zeitpunkt der Abgabenerklärung (amtlicher Vordruck, im Wege der Bausparkasse, mit dem Antrag auf Abschluss des Bausparvertrages): Formvorschrift ohne Zahl oder Rechenregel
* @nicht-modelliert p108/abs3/z1/satz2: Form und Zeitpunkt der Abgabenerklärung (amtlicher Vordruck, im Wege der Bausparkasse, mit dem Antrag auf Abschluss des Bausparvertrages): Formvorschrift ohne Zahl oder Rechenregel
* @nicht-modelliert p108/abs5/satz1: Verfahren der Erstattung über die Bausparkasse und das Finanzamt für Großbetriebe (Organisation, Datenmeldung, Verordnungsermächtigung)
* @nicht-modelliert p108/abs5/satz2: Verfahren der Erstattung über die Bausparkasse und das Finanzamt für Großbetriebe (Organisation, Datenmeldung, Verordnungsermächtigung)
* @nicht-modelliert p108/abs5/satz3: Verfahren der Erstattung über die Bausparkasse und das Finanzamt für Großbetriebe (Organisation, Datenmeldung, Verordnungsermächtigung)
* @nicht-modelliert p108/abs5/satz4: Verfahren der Erstattung über die Bausparkasse und das Finanzamt für Großbetriebe (Organisation, Datenmeldung, Verordnungsermächtigung)
* @nicht-modelliert p108/abs5/satz5: Verfahren der Erstattung über die Bausparkasse und das Finanzamt für Großbetriebe (Organisation, Datenmeldung, Verordnungsermächtigung)
* @nicht-modelliert p108/abs5/satz6: Verfahren der Erstattung über die Bausparkasse und das Finanzamt für Großbetriebe (Organisation, Datenmeldung, Verordnungsermächtigung)
* @nicht-modelliert p108/abs6/satz3: Pflicht der Bausparkasse zum Einbehalt der zurückzufordernden Beträge (Abwicklung, keine Zahl oder Frist)
* @nicht-modelliert p108/abs6/satz4: Verrechnung der einbehaltenen Beträge mit dem zu erstattenden Steuerbetrag (Abwicklung, keine Zahl oder Frist)
* @nicht-modelliert p108/abs7/z2/satz3: Mitteilung der Höhe der zurückgezahlten Steuererstattung an das Finanzamt (Meldepflicht ohne Frist)
* @nicht-modelliert p108/abs7/z2/satz4: Form der Mitteilung (Datenträgeraustausch, automationsunterstützte Datenübermittlung)
* @nicht-modelliert p108/abs7/z2/satz5: Verordnungsermächtigung
* @nicht-modelliert p108/abs7/z2/satz6: Ermächtigung, in der Verordnung eine Übermittlungsstelle vorzuschreiben
* @nicht-modelliert p108/abs8: Gleichstellung der Erstattungen und Rückforderungsansprüche mit Abgaben im Sinne der Bundesabgabenordnung; die Folgen stehen in der BAO (nicht Teil dieses Pakets)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 108 EStG 1988 | `prozentsatz_grenzen`, `prozentsatz_monoton`, `rueckforderung_sechs_jahre`, `zwoelftel_beispiele`

namespace AustrianLawLean.EStG.Bausparpraemie

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- Die Angabe zur Person in der Abgabenerklärung (Abs 3 Z 2). -/
inductive Personenkennung where
  /-- Die Sozialversicherungsnummer (bei Erhöhungsbeträgen: die Versicherungsnummer). -/
  | versicherungsnummer
  /-- Das Geburtsdatum, wenn keine Sozialversicherungsnummer vergeben wurde. -/
  | geburtsdatum
  deriving DecidableEq, Repr

/-! ## Abs 1: der Prozentsatz -/

/-- § 108 Abs 1 Satz 3, Z 1 und Z 2: Der Prozentsatz des Berechnungsjahres. Z 1: Die Durchschnittsrendite (in Hundertstel Prozent) wird um 25 % vermindert und um 0,8 (Prozentpunkte, also 80) erhöht; Z 2: halbieren, auf halbe Prozentpunkte (50 Hundertstel) kaufmännisch runden,
    nicht weniger als 1,5 und nicht mehr als 4 Prozent (150 bis 400 Hundertstel). Rechnung: `(3 r + 320) / 8` ist der halbierte Wert, auf Vielfache von 50 gerundet: `(3 r + 520) / 400 * 50`.
    @key p108/abs1/satz3
    @key p108/abs1/z1
    @key p108/abs1/z2/satz1
    @key p108/abs1/z2/satz2 -/
def prozentsatzBp (durchschnittsrenditeBp : Nat) : Nat :=
  min 400 (max 150 ((3 * durchschnittsrenditeBp + 520) / 400 * 50))

/-- **Satz (Grenzen des Satzes):** Immer von 1,5 bis 4 Prozent; ein Anstieg der Rendite senkt den Satz nie. -/
theorem prozentsatz_grenzen (r : Nat) : 150 ≤ prozentsatzBp r ∧ prozentsatzBp r ≤ 400 := by
  unfold prozentsatzBp
  omega

/-- **Satz (monoton in der Rendite):** -/
theorem prozentsatz_monoton {r s : Nat} (h : r ≤ s) : prozentsatzBp r ≤ prozentsatzBp s := by
  unfold prozentsatzBp
  omega

/-- **Satz (Beispiele):** Rendite 3,00 %: 3,05 halbiert 1,525, auf halbe Prozentpunkte gerundet 1,5; Rendite 0,50 %: 1,175 halbiert 0,5875, gerundet 0,5, auf die Untergrenze 1,5 gehoben; 10 %: 8,3 halbiert 4,15, gerundet 4,0; 15 %: 12,05 halbiert 6,025, gerundet 6,0, auf die Obergrenze 4 gesenkt;
    6,00 %: 5,3 halbiert 2,65, gerundet 2,5; 6,50 %: 5,675 halbiert 2,8375, gerundet 3,0. -/
theorem prozentsatz_beispiele :
    prozentsatzBp 300 = 150 ∧ prozentsatzBp 50 = 150 ∧ prozentsatzBp 1000 = 400 ∧ prozentsatzBp 1500 = 400 ∧
    prozentsatzBp 600 = 250 ∧ prozentsatzBp 650 = 300 := by decide

/-- § 108 Abs 1 Schlussteil Satz 1 und 2: Der Bundesminister für Finanzen setzt den Prozentsatz bis zu jedem 30. November des Berechnungsjahres fest und macht ihn kund; er ist bei der Ermittlung der Pauschbeträge des folgenden Kalenderjahres anzuwenden.
    Das Ergebnis ist der letzte Tag der Festsetzung (die Kundmachung im Amtsblatt zur Wiener Zeitung ist nicht modelliert).
    @key p108/abs1/s1/satz1 -/
def festsetzungBis (berechnungsjahr : Nat) : Datum := ⟨berechnungsjahr, 11, 30⟩

/-- § 108 Abs 1 Schlussteil Satz 2: Das Kalenderjahr, in dem der im Berechnungsjahr festgesetzte Prozentsatz angewendet wird.
    @key p108/abs1/s1/satz2 -/
def anwendungsjahr (berechnungsjahr : Nat) : Nat := berechnungsjahr + 1

/-- § 108 Abs 1 Schlussteil Satz 3: Die Erstattung steht dem Steuerpflichtigen nur für jeweils einen Bausparvertrag zu: höchstens ein Vertrag je Steuerpflichtigem.
    @key p108/abs1/s1/satz3 -/
def vertragsanzahlZulaessig (vertraegeMitErstattung : Nat) : Bool := vertraegeMitErstattung ≤ 1

/-- **Satz (Zeitpunkte und ein Vertrag):** Die Festsetzung für 2026 bis 30. November 2026, anzuwenden 2027; ein Vertrag ja, zwei nein. -/
theorem festsetzung_beispiele :
    festsetzungBis 2026 = ⟨2026, 11, 30⟩ ∧ anwendungsjahr 2026 = 2027 ∧
    vertragsanzahlZulaessig 0 = true ∧ vertragsanzahlZulaessig 1 = true ∧ vertragsanzahlZulaessig 2 = false := by decide

/-! ## Abs 1 und 2: Höhe der Erstattung -/

/-- Auf Cent gerundet, unter 0,5 Cent ab-, ab 0,5 Cent aufrunden (Abs 9): der Bruch `zaehler / nenner` kaufmännisch.
    @key p108/abs9/satz1
    @key p108/abs9/satz2 -/
def rundeCent (zaehler nenner : Nat) : Nat := (2 * zaehler + nenner) / (2 * nenner)

/-- § 108 Abs 2 Satz 1: Die Höchstgrenze der Beiträge je Person: 1 200 Euro jährlich (120 000 Cent).
    @key p108/abs2/satz1 -/
def hoechstbeitrag : Nat := 120000

/-- Art der Person, für die ein Erhöhungsbetrag gilt (Abs 2 Satz 2). -/
inductive Personenart where
  /-- Der unbeschränkt steuerpflichtige (Ehe)Partner (§ 106 Abs 3). -/
  | partner
  /-- Ein Kind (§ 106). -/
  | kind
  deriving DecidableEq, Repr

/-- Eine Person, für die Erhöhungsbeträge geltend gemacht werden. -/
structure Person where
  /-- Partner oder Kind. -/
  art : Personenart
  /-- Beitragsleistung der Person im Jahr, in Cent. -/
  beitrag : Nat
  /-- Die Person ist unbeschränkt steuerpflichtig. -/
  unbeschraenktSteuerpflichtig : Bool
  /-- Der Person stehen im selben Kalenderjahr auf Grund einer eigenen Abgabenerklärung Erstattungsbeträge zu. -/
  eigeneErstattung : Bool
  /-- Die Person ist im selben Kalenderjahr in der Abgabenerklärung eines anderen Steuerpflichtigen für einen Erhöhungsbetrag zu berücksichtigen. -/
  beiAnderemBeruecksichtigt : Bool
  deriving DecidableEq, Repr

/-- § 108 Abs 2 Satz 2: Zählt die Person für einen Erhöhungsbetrag? Nicht, wenn ihr eigene Erstattungsbeträge zustehen oder sie bei einem anderen berücksichtigt ist; der Partner muss unbeschränkt steuerpflichtig sein (Lesart: nicht die Kinder).
    @key p108/abs2/satz2 -/
def zaehltFuerErhoehung (p : Person) : Bool :=
  !p.eigeneErstattung && !p.beiAnderemBeruecksichtigt && (p.art = .kind || p.unbeschraenktSteuerpflichtig)

/-- Die Bemessungsgrundlage der Erstattung: die Beiträge des Steuerpflichtigen und aller zählenden Personen, je höchstens 1 200 Euro. -/
def erhoehungsbasis : List Person → Nat
  | [] => 0
  | p :: ps => (if zaehltFuerErhoehung p then min p.beitrag hoechstbeitrag else 0) + erhoehungsbasis ps

/-- § 108 Abs 1 Satz 2 und Abs 2 Satz 1 und 2: Die Erstattung ist der Prozentsatz (Basispunkte) der Beiträge des Steuerpflichtigen (höchstens 1 200 Euro) plus der zählenden Personen (je höchstens 1 200 Euro); einmal auf Cent gerundet (Abs 9).
    @key p108/abs1/satz2 -/
def erstattung (satzBp eigenerBeitrag : Nat) (personen : List Person) : Nat :=
  rundeCent ((min eigenerBeitrag hoechstbeitrag + erhoehungsbasis personen) * satzBp) 10000

/-- § 108 Abs 1 Satz 1: Die Erstattung auf Antrag steht einem unbeschränkt Steuerpflichtigen (§ 1 Abs 2) zu, der Beiträge an eine Bausparkasse mit Geschäftsleitung oder Sitz im Inland leistet. Sind die Voraussetzungen nicht alle erfüllt, sagt der Satz nichts (`false` heißt hier nur: Satz 1 gibt keinen Anspruch;
    andere Anspruchsgründe kennt das Modell nicht).
    @key p108/abs1/satz1 -/
def erstattungsberechtigt (unbeschraenktSteuerpflichtig bausparkasseMitSitzOderGeschaeftsleitungImInland antragGestellt : Bool) : Bool :=
  unbeschraenktSteuerpflichtig && bausparkasseMitSitzOderGeschaeftsleitungImInland && antragGestellt

/-- Die Erstattung auf Antrag: die Höhe nach `erstattung`, wenn Abs 1 Satz 1 erfüllt ist; sonst gibt der Satz keinen Anspruch (`none`). -/
def erstattungAufAntrag (berechtigt : Bool) (satzBp eigenerBeitrag : Nat) (personen : List Person) : Option Nat :=
  if berechtigt then some (erstattung satzBp eigenerBeitrag personen) else none

/-- **Satz (Voraussetzungen):** Jede der drei Voraussetzungen ist nötig; ohne sie gibt es keinen Anspruch aus Satz 1. -/
theorem erstattungsberechtigung :
    erstattungsberechtigt true true true = true ∧ erstattungsberechtigt false true true = false ∧
    erstattungsberechtigt true false true = false ∧ erstattungsberechtigt true true false = false ∧
    erstattungAufAntrag true 150 100000 [] = some 1500 ∧ erstattungAufAntrag false 150 100000 [] = none := by decide

/-- Beispielperson: der Ehepartner mit 1 000 Euro Beitrag. -/
def partnerBeispiel : Person := ⟨.partner, 100000, true, false, false⟩

/-- **Satz (Beispiele):** Satz 1,5 %: Beiträge 1 000 Euro: 15 Euro; 2 000 Euro: gedeckelt auf 1 200 Euro, 18 Euro; mit Partner (1 000 Euro) und Kind (1 500 Euro, gedeckelt auf 1 200): Basis 3 200 Euro, 48 Euro; ein Partner mit eigener Erstattung oder bei einem anderen
    berücksichtigt zählt nicht; ein beschränkt steuerpflichtiger Partner nicht, ein beschränkt steuerpflichtiges Kind ja (Lesart); Rundung: 0,5 Cent und mehr runden auf. -/
theorem erstattung_beispiele :
    erstattung 150 100000 [] = 1500 ∧ erstattung 150 200000 [] = 1800 ∧
    erstattung 150 100000 [partnerBeispiel, ⟨.kind, 150000, true, false, false⟩] = 4800 ∧
    erstattung 150 100000 [{ partnerBeispiel with eigeneErstattung := true }] = 1500 ∧
    erstattung 150 100000 [{ partnerBeispiel with beiAnderemBeruecksichtigt := true }] = 1500 ∧
    erstattung 150 100000 [{ partnerBeispiel with unbeschraenktSteuerpflichtig := false }] = 1500 ∧
    erstattung 150 100000 [⟨.kind, 100000, false, false, false⟩] = 3000 ∧
    erstattung 150 33 [] = 0 ∧ erstattung 150 34 [] = 1 ∧ erstattung 0 100000 [] = 0 := by decide

/-- **Satz (nie mehr als das Prozent der Höchstbeträge):** Die Erstattung für eine Person (ohne Erhöhung) übersteigt nie den Satz von 1 200 Euro (bei 4 Prozent 48 Euro). -/
theorem erstattung_hoechstens (satz b : Nat) (h : satz ≤ 400) : erstattung satz b [] ≤ 4800 := by
  unfold erstattung erhoehungsbasis rundeCent hoechstbeitrag
  have h1 : min b 120000 ≤ 120000 := Nat.min_le_right _ _
  have h2 : (min b 120000 + 0) * satz ≤ 120000 * 400 := Nat.mul_le_mul (by omega) h
  omega

/-! ## Abs 2 Satz 4 bis 11: Verzicht, Auflösung -/

/-- § 108 Abs 2 Satz 5: Die Erklärung, dass Erhöhungsbeträge ab dem folgenden Kalenderjahr nicht mehr zustehen sollen, ist bis 30. November abzugeben; der letzte Tag ist der 30. November des Jahres.
    @key p108/abs2/satz4
    @key p108/abs2/satz5 -/
def verzichtsfristEnde (jahr : Nat) : Datum := ⟨jahr, 11, 30⟩

/-- § 108 Abs 2 Satz 6: Für Personen, die eine solche Erklärung abgegeben haben, stehen dem Steuerpflichtigen Erhöhungsbeträge ab dem folgenden Kalenderjahr nicht mehr zu: das erste Jahr ohne Erhöhungsbeträge.
    @key p108/abs2/satz6 -/
def ersteJahrOhneErhoehung (erklaerungsjahr : Nat) : Nat := erklaerungsjahr + 1

/-- § 108 Abs 2 Satz 7: Die Bausparkasse hat binnen zwei Wochen den Steuerpflichtigen durch Übermittlung der zweiten Erklärungsausfertigung vom Wegfall zu verständigen: letzter Tag ist der 14. Tag nach dem Einlangen.
    @key p108/abs2/satz7 -/
def verstaendigungBis (einlangen : Datum) : Datum := einlangen.plusTage 14

/-- **Satz (Verzicht):** Erklärung bis 30. November 2026, Wirkung ab 2027; Einlangen am 20. November 2026: Verständigung bis 4. Dezember 2026; am 20. Dezember 2026 bis 3. Jänner 2027. -/
theorem verzicht_beispiele :
    verzichtsfristEnde 2026 = ⟨2026, 11, 30⟩ ∧ ersteJahrOhneErhoehung 2026 = 2027 ∧
    verstaendigungBis ⟨2026, 11, 20⟩ = ⟨2026, 12, 4⟩ ∧ verstaendigungBis ⟨2026, 12, 20⟩ = ⟨2027, 1, 3⟩ := by decide +kernel

/-- Gründe, aus denen Voraussetzungen für die Erstattung oder Erhöhungsbeträge wegfallen. -/
inductive Wegfallgrund where
  /-- Die Person hat erklärt, dass die Erhöhungsbeträge nicht mehr zustehen sollen (Abs 2 Satz 4 bis 6). -/
  | verzichtserklaerung
  /-- Ein sonstiger Wegfall der Voraussetzungen (Abs 4 Satz 2). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 108 Abs 2 Satz 8 und Abs 4 Satz 2: Der Wegfall der Voraussetzungen ist der Abgabenbehörde im Wege der Bausparkasse innerhalb eines Monats mitzuteilen; bei einer Verzichtserklärung besteht die Mitteilungspflicht nicht.
    @key p108/abs2/satz8
    @key p108/abs4/satz2 -/
def mitteilungspflichtig : Wegfallgrund → Bool
  | .verzichtserklaerung => false
  | .sonstiger => true

/-- § 108 Abs 4 Satz 2: Die Mitteilung ist innerhalb eines Monats zu machen: der letzte Tag ist der gleich bezeichnete Tag des folgenden Monats (Klemmregel bei kurzen Monaten). -/
def mitteilungBis (wegfall : Datum) : Datum := wegfall.plusMonate 1

/-- § 108 Abs 4 Satz 3: Eine Änderung ist erst nach Ablauf des Kalenderjahres zu berücksichtigen, in dem sie eingetreten ist: das erste Jahr, in dem sie wirkt.
    @key p108/abs4/satz3 -/
def wirktAbJahr (eintrittsjahr : Nat) : Nat := eintrittsjahr + 1

/-- § 108 Abs 4 Satz 1: Erhöhungsbeträge, die erst nach der Antragstellung geltend gemacht werden, sind ab jenem Kalenderjahr zu berücksichtigen, zu dessen Beginn die maßgeblichen Voraussetzungen gegeben waren, wenn der Antrag spätestens bis 31. Jänner dieses Jahres gestellt wird.
    Wird er später gestellt, sagt der Satz nichts (`none`).
    @key p108/abs4/satz1 -/
def erhoehungAbJahr (voraussetzungenSeitBeginnDesJahres : Nat) (antrag : Datum) : Option Nat :=
  if antrag.le ⟨voraussetzungenSeitBeginnDesJahres, 1, 31⟩ then some voraussetzungenSeitBeginnDesJahres else none

/-- **Satz (Mitteilung und Fristen):** Mitteilung: bei Verzicht nicht, sonst innerhalb eines Monats (Wegfall am 31. Jänner 2027: bis 28. Februar 2027); Wirkung ab dem Folgejahr; Antrag bis 31. Jänner genügt, am 1. Februar ist nichts geregelt. -/
theorem mitteilung_und_antrag :
    mitteilungspflichtig .verzichtserklaerung = false ∧ mitteilungspflichtig .sonstiger = true ∧
    mitteilungBis ⟨2027, 1, 31⟩ = ⟨2027, 2, 28⟩ ∧ mitteilungBis ⟨2027, 3, 15⟩ = ⟨2027, 4, 15⟩ ∧ wirktAbJahr 2026 = 2027 ∧
    erhoehungAbJahr 2027 ⟨2027, 1, 31⟩ = some 2027 ∧ erhoehungAbJahr 2027 ⟨2027, 2, 1⟩ = none ∧ erhoehungAbJahr 2027 ⟨2026, 12, 31⟩ = some 2027 := by decide +kernel

/-- § 108 Abs 2 Satz 11: Im Kalenderjahr der Auflösung stehen nur so viele Zwölftel der Erstattung zu, als volle Kalendermonate bis zur Rückzahlung des Guthabens oder von Teilen desselben vergangen sind (höchstens zwölf; gerundet nach Abs 9).
    @key p108/abs2/satz11 -/
def auflösungsjahrErstattung (erstattungCent volleMonate : Nat) : Nat := rundeCent (erstattungCent * min volleMonate 12) 12

/-- § 108 Abs 2 Satz 10: Im Kalenderjahr der Auflösung wird die geltend gemachte Erstattung gleichmäßig auf den Steuerpflichtigen und die mitberücksichtigten Personen aufgeteilt. Das Ergebnis sind der gleiche Anteil und der Rest, den der Text nicht verteilt (`none`, wenn niemand zu berücksichtigen ist).
    @key p108/abs2/satz10 -/
def aufteilung (erstattungCent personen : Nat) : Option (Nat × Nat) :=
  if personen = 0 then none else some (erstattungCent / personen, erstattungCent % personen)

/-- § 108 Abs 2 Satz 3 und 9: (Ehe)Partner und Kinder, für die dem Steuerpflichtigen im Kalenderjahr Erhöhungsbeträge zustehen, dürfen im selben Jahr keine eigene Erstattung geltend machen (Satz 3). Im Kalenderjahr der Auflösung des Vertrages dürfen die in der Abgabenerklärung berücksichtigten Personen
    nach erfolgter Vertragsauflösung abweichend davon insoweit eine eigene Erstattung geltend machen, als diese nicht im Rahmen des aufgelösten Vertrages für sie in Anspruch genommen wurde (Satz 9). Das Ergebnis ist der Betrag (in Cent), den die Person eigen geltend machen darf, höchstens `moeglich`.
    Stehen keine Erhöhungsbeträge zu, sagt Satz 3 nichts über die eigene Erstattung (das Ergebnis ist `moeglich`; ob sie zusteht, regelt Abs 1).
    @key p108/abs2/satz3
    @key p108/abs2/satz9 -/
def eigeneErstattungZulaessig (erhoehungsbetraegeStehenZu nachVertragsaufloesungImAufloesungsjahr : Bool) (moeglich imAufgeloestenVertragInAnspruchGenommen : Nat) : Nat :=
  if !erhoehungsbetraegeStehenZu then moeglich
  else if nachVertragsaufloesungImAufloesungsjahr then moeglich - imAufgeloestenVertragInAnspruchGenommen
  else 0

/-- **Satz (eigene Erstattung der Mitberücksichtigten):** Mit Erhöhungsbetrag keine eigene Erstattung; nach Auflösung im Auflösungsjahr nur der nicht schon im Vertrag verbrauchte Teil. -/
theorem eigene_erstattung_beispiele :
    eigeneErstattungZulaessig true false 1800 0 = 0 ∧ eigeneErstattungZulaessig false false 1800 0 = 1800 ∧
    eigeneErstattungZulaessig true true 1800 500 = 1300 ∧ eigeneErstattungZulaessig true true 1800 2000 = 0 ∧ eigeneErstattungZulaessig false true 1800 500 = 1800 := by decide

/-- § 108 Abs 3 Z 2: Anzugeben sind die Sozialversicherungsnummer des Antragstellers und die Versicherungsnummern der Personen mit Erhöhungsbeträgen; wurde eine Sozialversicherungsnummer nicht vergeben, ist jeweils das Geburtsdatum anzugeben.
    @key p108/abs3/z2/satz1
    @key p108/abs3/z2/satz2 -/
def anzugebendeKennung (versicherungsnummerVergeben : Bool) : Personenkennung :=
  if versicherungsnummerVergeben then .versicherungsnummer else .geburtsdatum

/-- **Satz (Kennung):** Mit Versicherungsnummer diese, ohne das Geburtsdatum. -/
theorem kennung_beispiele :
    anzugebendeKennung true = .versicherungsnummer ∧ anzugebendeKennung false = .geburtsdatum := by decide

/-- **Satz (Zwölftel und Aufteilung):** Bei 18 Euro Erstattung und fünf vollen Monaten 7,50 Euro; bei mehr als zwölf Monaten die ganze Erstattung; 0,5 Cent rundet auf; 3 Personen: 6 Euro je Person bei 18 Euro; bei 10 Cent und 3 Personen 3 Cent und ein Cent Rest; ohne Person kein Ergebnis. -/
theorem zwoelftel_beispiele :
    auflösungsjahrErstattung 1800 5 = 750 ∧ auflösungsjahrErstattung 1800 12 = 1800 ∧ auflösungsjahrErstattung 1800 13 = 1800 ∧
    auflösungsjahrErstattung 1800 0 = 0 ∧ auflösungsjahrErstattung 6 1 = 1 ∧ auflösungsjahrErstattung 5 1 = 0 ∧
    aufteilung 1800 3 = some (600, 0) ∧ aufteilung 10 3 = some (3, 1) ∧ aufteilung 10 0 = none := by decide

/-- **Satz (Aufteilung geht auf):** Anteil mal Personen plus Rest sind die Erstattung. -/
theorem aufteilung_geht_auf (e n a r : Nat) (h : aufteilung e n = some (a, r)) : n * a + r = e := by
  unfold aufteilung at h
  split at h
  · cases h
  · injection h with h
    injection h with h1 h2
    subst h1 h2
    exact Nat.div_add_mod e n

/-! ## Abs 3 Z 3 und 4: Wirksamkeit der Abgabenerklärung -/

/-- § 108 Abs 3 Z 3: Mit dem Todestag des Steuerpflichtigen und mit dem Tag der Übertragung des Bausparvertrages bei Aufteilung nach Scheidung oder Auflösung der eingetragenen Partnerschaft verliert die Abgabenerklärung ihre Wirksamkeit: am Tag des Ereignisses ist sie nicht mehr wirksam.
    @key p108/abs3/z3 -/
def erklaerungWirksam (tag : Datum) (ereignis : Option Datum) : Bool :=
  match ereignis with
  | none => true
  | some e => tag.lt e

/-- § 108 Abs 3 Z 4: Widerruf und Verzicht sind erst mit Beginn des nächstfolgenden Kalenderjahres wirksam: der erste wirksame Tag.
    @key p108/abs3/z4/satz1
    @key p108/abs3/z4/satz2 -/
def wirksamAb (erklaerungsjahr : Nat) : Datum := ⟨erklaerungsjahr + 1, 1, 1⟩

/-- **Satz (Wirksamkeit):** Ohne Ereignis bleibt die Erklärung wirksam; am Todestag nicht mehr, am Tag davor noch; Widerruf 2026: wirksam ab 1. Jänner 2027. -/
theorem wirksamkeit_beispiele :
    erklaerungWirksam ⟨2026, 5, 1⟩ none = true ∧ erklaerungWirksam ⟨2026, 5, 10⟩ (some ⟨2026, 5, 10⟩) = false ∧
    erklaerungWirksam ⟨2026, 5, 9⟩ (some ⟨2026, 5, 10⟩) = true ∧ wirksamAb 2026 = ⟨2027, 1, 1⟩ := by decide

/-! ## Abs 6 und 7: Rückforderung -/

/-- § 108 Abs 6 Satz 2: Als zu Unrecht erstattet gelten **auch** Erstattungsbeträge, wenn vor Ablauf von sechs Jahren seit Vertragsabschluss die Beiträge und die erstattete Steuer ganz oder zum Teil zurückgezahlt werden oder die Ansprüche als Sicherstellung dienen.
    Das Ergebnis `ja` heißt: Satz 2 greift. `offen` heißt: Satz 2 greift nicht (keine Rückzahlung oder Sicherstellung, oder erst ab dem sechsten Jahrestag des Vertragsabschlusses); ob die Erstattung aus einem anderen Grund zu Unrecht erfolgt ist (Satz 1), sagt Satz 2 nicht, und ob der Jahrestag selbst noch
    zur Frist gehört, sagt der Text auch nicht. Ein `nein` gibt es daher nicht.
    @key p108/abs6/satz2 -/
def unrechtErstattet (abschluss ereignis : Datum) (beitraegeUndSteuerZurueckgezahlt sicherstellung : Bool) : Wertung :=
  if (beitraegeUndSteuerZurueckgezahlt || sicherstellung) && ereignis.lt (abschluss.plusJahre 6) then .ja else .offen

/-- **Satz (Rückforderung und die Sechsjahresgrenze):** Rückzahlung am Tag vor dem sechsten Jahrestag: Satz 2 greift; am Jahrestag und danach sowie ohne Rückzahlung oder Sicherstellung: offen (nie `nein`). -/
theorem rueckforderung_sechs_jahre :
    unrechtErstattet ⟨2021, 3, 10⟩ ⟨2027, 3, 9⟩ true false = .ja ∧ unrechtErstattet ⟨2021, 3, 10⟩ ⟨2027, 3, 10⟩ true false = .offen ∧
    unrechtErstattet ⟨2021, 3, 10⟩ ⟨2027, 3, 11⟩ true false = .offen ∧ unrechtErstattet ⟨2021, 3, 10⟩ ⟨2027, 3, 9⟩ false true = .ja ∧
    unrechtErstattet ⟨2021, 3, 10⟩ ⟨2027, 3, 9⟩ false false = .offen ∧ unrechtErstattet ⟨2021, 3, 10⟩ ⟨2021, 3, 10⟩ true false = .ja := by decide +kernel

/-- § 108 Abs 7 Satz 1, Z 1 bis 3 und Satz 2: Eine Rückforderung unterbleibt, wenn Beiträge nach dem Tod oder der Übertragung bei der Scheidung zurückgezahlt werden (Z 1), wenn die zurückgezahlten Beiträge oder die Sicherstellung für Wohnbaumaßnahmen im Sinn des Bausparkassengesetzes durch und für den Steuerpflichtigen
    verwendet werden (Z 2 Satz 1) oder durch oder für Personen nach Abs 2 (Satz 2), oder wenn Beiträge nach § 13 Abs 1 ESAEG zurückgezahlt werden (Z 3).
    @key p108/abs7/satz1
    @key p108/abs7/z1
    @key p108/abs7/z2/satz1
    @key p108/abs7/z2/satz2
    @key p108/abs7/z3 -/
def rueckforderungUnterbleibt (todOderUebertragungScheidung verwendungFuerWohnbauDurchOderFuerSteuerpflichtigen verwendungDurchOderFuerPersonNachAbs2 rueckzahlungNachEsaeg : Bool) : Bool :=
  todOderUebertragungScheidung || verwendungFuerWohnbauDurchOderFuerSteuerpflichtigen || verwendungDurchOderFuerPersonNachAbs2 || rueckzahlungNachEsaeg

/-- § 108 Abs 6 Satz 1 und Abs 7 Satz 1: Zu Unrecht erstattete Einkommensteuer (Lohnsteuer) ist vom Steuerpflichtigen zurückzufordern; die Rückforderung unterbleibt aber in den Fällen des Abs 7. Das Ergebnis: `ja`, wenn zurückzufordern ist, `nein`, wenn Abs 7 die Rückforderung ausschließt,
    sonst `offen` (ob die Erstattung zu Unrecht erfolgt ist, ist offen).
    @key p108/abs6/satz1 -/
def rueckzufordern (zuUnrecht : Wertung) (unterbleibtNachAbs7 : Bool) : Wertung :=
  if unterbleibtNachAbs7 then .nein else zuUnrecht

/-- **Satz (Rückforderung und Ausnahme):** Eine Ausnahme nach Abs 7 schließt die Rückforderung aus, auch wenn die Erstattung zu Unrecht erfolgt ist; ohne Ausnahme bleibt das Ergebnis von Satz 2. -/
theorem rueckzufordern_beispiele :
    rueckzufordern .ja true = .nein ∧ rueckzufordern .ja false = .ja ∧ rueckzufordern .offen false = .offen ∧ rueckzufordern .offen true = .nein := by decide

/-- **Satz (jede Ausnahme genügt):** Ohne Ausnahme wird zurückgefordert; jede der vier Ausnahmen für sich genügt. -/
theorem rueckforderung_ausnahmen :
    rueckforderungUnterbleibt false false false false = false ∧ rueckforderungUnterbleibt true false false false = true ∧
    rueckforderungUnterbleibt false true false false = true ∧ rueckforderungUnterbleibt false false true false = true ∧
    rueckforderungUnterbleibt false false false true = true := by decide

/-! ## Abs 10: Der Vertrag als Grundlage -/

/-- § 108 Abs 10 Satz 1 und 2: Sobald das Guthaben ganz oder zum Teil zurückgezahlt wird oder die Ansprüche als Sicherstellung dienen, kann der Bausparvertrag nicht mehr Grundlage einer Steuererstattung sein (gleichgültig, ob zurückzufordern ist); dasselbe gilt, wenn nach Ablauf von sechs Jahren
    seit Vertragsabschluss in einem der folgenden Kalenderjahre keine Steuer mehr zu erstatten war.
    @key p108/abs10/satz1
    @key p108/abs10/satz2 -/
def kannGrundlageBilden (guthabenZurueckgezahltOderSicherstellung keineSteuerMehrNachSechsJahren : Bool) : Option Bool :=
  if guthabenZurueckgezahltOderSicherstellung || keineSteuerMehrNachSechsJahren then some false else none

/-- **Satz (Vertrag als Grundlage):** Mit einem der beiden Umstände kann der Vertrag nicht mehr Grundlage sein; ohne beide ist nichts festgelegt (`none`). -/
theorem grundlage_nur_ohne_beides :
    kannGrundlageBilden false false = none ∧ kannGrundlageBilden true false = some false ∧ kannGrundlageBilden false true = some false ∧
    kannGrundlageBilden true true = some false := by decide

/-- **Satz (Rundungsstellen des Prozentsatzes):** Die Stufen liegen bei den Renditen 3,60 % (Satz 2,0 %, eine Hundertstel Prozent weniger: Untergrenze 1,5 %), 4,94 % (2,5 %, eine weniger: 2,0 %) und 8,94 % (Obergrenze 4,0 %, eine weniger: 3,5 %). -/
theorem prozentsatz_stufen :
    prozentsatzBp 360 = 200 ∧ prozentsatzBp 359 = 150 ∧ prozentsatzBp 493 = 200 ∧ prozentsatzBp 494 = 250 ∧
    prozentsatzBp 894 = 400 ∧ prozentsatzBp 893 = 350 := by decide

/-- **Satz (Bemessungsgrundlage der Erhöhung):** Eine Person mit eigener Erstattung zählt nicht, eine zählende Person mit ihrem Beitrag. -/
theorem erhoehungsbasis_beispiele :
    erhoehungsbasis [{ partnerBeispiel with eigeneErstattung := true }] = 0 ∧ erhoehungsbasis [partnerBeispiel] = 100000 ∧
    erhoehungsbasis [partnerBeispiel, partnerBeispiel] = 200000 ∧ erhoehungsbasis [] = 0 := by decide

/-- **Satz (Rundung der Erstattung):** Der Wert 0,5 Cent rundet auf, der Wert 1,4999 Cent ab. -/
theorem erstattung_rundung :
    erstattung 100 50 [] = 1 ∧ erstattung 1 14999 [] = 1 ∧ erstattung 1 15000 [] = 2 ∧ erstattung 1 4999 [] = 0 := by decide

end AustrianLawLean.EStG.Bausparpraemie

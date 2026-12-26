import AustrianLawLean.EKPG.Untersuchungsprogramm
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Elektronischer Eltern-Kind-Pass: Schließung und Löschung, Rechte, Kosten, Übergang (§§ 3, 4, 5, 7, 9, 12, 13 EKPG)

Quelle: eEltern-Kind-Pass-Gesetz (EKPG), BGBl. I Nr. 82/2023, zuletzt BGBl. I Nr. 62/2026, Gesetzesnummer 20012320, RIS,
geltende Fassung vom 13. Dezember 2026, CC BY 4.0: § 3 (`NOR40274995`, seit 1. 10. 2026), § 4 (`NOR40280230`, seit
1. 10. 2026, Abs 4a ab 1. 3. 2029), § 5 (`NOR40280232`), § 7 (`NOR40280233`), § 9 (`NOR40254558`), § 12 (`NOR40280235`),
§ 13 (`NOR40280236`). Das Modul baut auf `EKPG.Untersuchungsprogramm` (Zeitfenster der Untersuchungen) auf.

Zitate:
* **§ 3 Abs 1 EKPG:** „Die gemäß § 2 vorgesehenen ärztlichen Untersuchungen sind von den Trägern der gesetzlichen
  Krankenversicherung durchzuführen, und zwar 1. bei Personen, die in der gesetzlichen Krankenversicherung pflichtversichert
  oder freiwillig versichert sind, vom Träger dieser Krankenversicherung […]; 2. bei Personen, für die als Angehörige ein
  Anspruch auf Leistungen der gesetzlichen Krankenversicherung besteht, von dem Versicherungsträger, gegen den sich dieser
  Leistungsanspruch richtet; 3. bei allen übrigen Personen von der Österreichischen Gesundheitskasse.“
* **§ 3 Abs 5 EKPG:** „Die Kosten für die gemäß § 2 vorgesehenen ärztlichen Untersuchungen und für das Gesundheitsgespräch,
  sofern dieses von Gesundheitsdiensteanbietern gemäß § 2 Abs. 3 Z 1 durchgeführt wird, sind für die im Abs. 1 Z 3 genannten
  Personen zur Gänze vom Ausgleichsfonds für Familienbeihilfen zu tragen; für die in Abs. 1 Z 1 bis 2 genannten Personen sind
  die Untersuchungskosten zu zwei Dritteln vom Ausgleichsfonds für Familienbeihilfen und zu einem Drittel von den Trägern der
  gesetzlichen Krankenversicherung zu tragen. […] Der vom Ausgleichsfonds für Familienbeihilfen zu leistende Kostenersatz kann
  pauschaliert werden.“
* **§ 3 Abs 7 EKPG:** „Die Kosten für das Gesundheitsgespräch, sofern dieses von Gesundheitsdiensteanbietern gemäß § 2 Abs. 3
  Z 3 durchgeführt wird und die Beratungen sind zu zwei Dritteln vom Ausgleichsfonds für Familienbeihilfen und zu einem
  Drittel von den Trägern der gesetzlichen Krankenversicherung zu tragen.“ **Abs 7a:** „Das Gesundheitsgespräch kann wahlweise
  bei einem Gesundheitsdiensteanbieter gemäß § 2 Abs. 3 Z 1 oder Z 3 durchgeführt werden.“ **Abs 8:** „Die Kosten für Betrieb
  und Wartung des eEKP sind zu zwei Dritteln vom Ausgleichsfonds für Familienbeihilfen und zu einem Drittel von den Trägern der
  gesetzlichen Krankenversicherung zu tragen.“
* **§ 3 Abs 6 Satz 2 EKPG:** „Die Kosten für die Untersuchungen werden den Krankenfürsorgeeinrichtungen zu zwei Dritteln vom
  Ausgleichsfonds für Familienbeihilfen ersetzt, soweit sie die zwischen dem Dachverband und der Österreichischen Ärztekammer
  vereinbarten Untersuchungskosten nicht überschreiten (Abs. 3).“
* **§ 4 Abs 7 EKPG:** „Der eEKP des Kindes ist automatisiert zehn Tage nach Ablauf des Zeitraums, in dem die neunte
  Kindesuntersuchung durchgeführt werden kann, zu schließen. Die im eEKP des Kindes gespeicherten Daten sind […] 30 Jahre nach
  Ablauf des Zeitraums, in dem die neunte Kindesuntersuchung durchgeführt werden kann, zu löschen.“
* **§ 4 Abs 8 EKPG:** „Der eEKP der Schwangeren ist automatisiert 83 Tage nach der Geburt des Kindes zu schließen. Wird keine
  Geburt erfasst, so ist der eEKP der Schwangeren automatisiert 83 Tage nach dem errechneten Geburtstermin zu schließen. […] Die
  im eEKP der Schwangeren gespeicherten Daten sind […] 30 Jahre nach Geburt des Kindes, oder sofern keine Geburt erfasst wird,
  30 Jahre nach errechnetem Geburtstermin zu löschen.“
* **§ 5 Abs 6 Z 4 EKPG:** „[…] ist sicherzustellen, dass Gesundheitsdiensteanbieter auf die Daten der Schwangeren und des
  Kindes ab Überprüfung der eindeutigen Identität nur eine Woche Zugriff haben.“
* **§ 7 Abs 4 EKPG:** „Sobald der Personenbezug für die Zwecke des Abs. 1 und 2 nicht mehr erforderlich ist, spätestens jedoch
  50 Jahre nach der Speicherung, sind die Daten zu anonymisieren.“
* **§ 9 Abs 1 und 2 EKPG:** „(1) Liegt die erforderliche Entscheidungsfähigkeit (§ 24 Abs. 2 des Allgemeinen bürgerlichen
  Gesetzbuches […]) vor, sind die das Kind betreffende Rechte vom Kind selbst wahrzunehmen. (2) Die für die Wahrnehmung der
  Rechte erforderliche Entscheidungsfähigkeit wird im Zweifel ab Vollendung des 14. Lebensjahres (mündige Minderjährige)
  vermutet.“
* **§ 12 EKPG:** „[…] treten in Kraft: 1. § 6 Abs. 1 mit 1. Jänner 2028, 2. § 4 Abs. 1, § 8 Abs. 1 und § 11 samt Überschrift
  mit 30. Juni 2023, 3. § 4 Abs. 4a mit 1. März 2029, 4. alle übrigen Bestimmungen mit 1. Oktober 2026.“
* **§ 13 Abs 1 EKPG:** „Ab dem 1. Oktober 2027 sind die nach diesem Bundesgesetz zu speichernden Daten zu Schwangerschaften,
  die ab diesem Tag ärztlich festgestellt werden und den daraus hervorgehenden Kindern sowie die Daten zu Kindern, die ab dem
  1.März 2028 geboren werden ausschließlich im eEKP zu dokumentieren. Mittels Verordnung […] können davon abweichend für
  bestimmte Regionen frühere Verpflichtungstermine (Pilotphasen) festgelegt werden. […]“

## Rechtsprechung

Abgefragt (RIS, Justiz, 13. 12. 2026): `ris.py judikatur "EKPG"` (0 Treffer, das Gesetz gilt seit 1. 10. 2026; zu den
Untersuchungen siehe `EKPG.Untersuchungsprogramm`). Zur Entscheidungsfähigkeit Minderjähriger (§ 24 Abs 2 ABGB) wurde nicht
gesondert abgefragt; das Modul trifft dazu keine Aussage über den ABGB-Begriff selbst (Wertung als Eingabe).

## Lesarten und Annahmen des Modells

* **Fristen in Tagen und Jahren:** „zehn Tage nach Ablauf des Zeitraums“, „83 Tage nach der Geburt“ und „30 Jahre nach“
  rechnet das Modell als Datum plus 10 bzw. 83 Tage (`Datum.plusTage`) und plus 30 Jahre (`Datum.plusJahre`, Klemmregel für
  den 29. Februar); der Geburtstag bzw. der letzte Tag des Zeitraums zählt nicht mit. Am Schließungstag selbst gilt der eEKP in
  den Bool-Sichten `kindEkpOffen` und `schwangereEkpOffen` als geschlossen (Lesart; das Gesetz sagt „ist zu schließen“); die
  Sichten `kindEkpOffenW` und `schwangereEkpOffenW` lassen den Schließungstag **offen** (`ekp_schliessungstag_lesarten`).
* **„Ablauf des Zeitraums, in dem die neunte Kindesuntersuchung durchgeführt werden kann“** ist das Ende des 62.
  Lebensmonats (`Untersuchungsprogramm.k9`, Lesarten zu Lebensmonaten dort).
* **Zugriff „nur eine Woche“** (§ 5 Abs 6 Z 4): vom Tag der Überprüfung bis zum 6. Tag danach ist der Zugriff sicher möglich; ob
  er auch noch am 7. Tag danach möglich ist, hängt davon ab, ob die Woche mit der Uhrzeit der Überprüfung endet (`zugriffNochMoeglichW`:
  dort `offen`; die Bool-Sicht `zugriffNochMoeglich` zählt den 7. Tag mit, Lesart; Uhrzeiten kennt das Modell nicht).
* **§ 13 Abs 1 (Pilotphasen):** Satz 2 erlaubt es, durch Verordnung für bestimmte Regionen frühere Verpflichtungstermine festzulegen.
  `schwangerschaftNurEekp` und `kindNurEekp` fragen deshalb nach dem Termin des Satzes 1 und nehmen für eine Pilotphase die
  Wertung `pilotphaseErreicht` als Eingabe (Pflichtfeld; `nein` nur, wenn der Aufrufer weiß, dass keine gilt). Vor dem Termin des
  Satzes 1 ist das Ergebnis genau diese Wertung: `offen` heißt „Pilotregion unbekannt“, nicht „nicht verpflichtet“.
* **Rundung der Kostenteilung:** das Gesetz sagt nichts über den Rest bei der Teilung in Drittel (und lässt Pauschalierung
  zu); das Modell rundet den Anteil des Ausgleichsfonds ab, der Rest trägt der Krankenversicherungsträger (Lesart).
* **„Untersuchungskosten“ in § 3 Abs 5 zweiter Halbsatz:** Für die Personen nach Abs 1 Z 1 und 2 nennt das Gesetz zu zwei Dritteln
  „die Untersuchungskosten“; das Modell liest das als Kurzform der Kosten aus dem ersten Halbsatz und teilt darum auch das
  Gesundheitsgespräch bei einer Ärztin oder einem Arzt für Allgemeinmedizin (§ 2 Abs 3 Z 1) für diese Personen zwei zu eins (Lesart;
  liest man „Untersuchungskosten“ eng, regelt Abs 5 die Kosten dieses Gesprächs für Versicherte und Angehörige nicht).
* **Entscheidungsfähigkeit:** die Vermutung ab dem vollendeten 14. Lebensjahr (Beginn des Geburtstages, § 903 ABGB, wie in
  `Datum.vollendetAmAnfang`) gilt „im Zweifel“: eine festgestellte Entscheidungsfähigkeit geht vor, die Vermutung greift nur
  bei offener Wertung. Wer unter 14 ist und dessen Entscheidungsfähigkeit offen ist, bleibt offen (keine Vermutung für oder
  gegen).

## Befunde

* Die Schließung des eEKP der Schwangeren liegt am 83. Tag nach der Geburt, Löschung 30 Jahre danach; der eEKP des Kindes wird
  zehn Tage nach dem Ende des 62. Lebensmonats geschlossen und noch nach den Pflichtfenstern der Untersuchungen 1 bis 5 genutzt
  (Beispiele `beispiel_kind_ekp_offen_bis_zur_fuenften` und `schwangere_ekp_grenzen`: sie rechnen je ein Geburtsdatum durch und sind
  keine allgemeinen Sätze). Am Schließungstag selbst ist es eine Lesart, ob der eEKP schon geschlossen ist (`ekp_schliessungstag_lesarten`).
* Ob der Ausgleichsfonds alles trägt, hängt für nicht (mit)versicherte Personen vom Leistungserbringer ab: bei ärztlichen
  Untersuchungen ganz, bei Hebammenberatungen nur zu zwei Dritteln (`fonds_vollstaendig_nur_aerztlich_gruppe3`,
  `kostenteilung_summe`).
* Die Verpflichtung, ausschließlich elektronisch zu dokumentieren, knüpft für ein Kind an zwei voneinander unabhängige
  Tatsachen: Feststellung der Schwangerschaft ab 1. 10. 2027 oder Geburt ab 1. 3. 2028 (`kind_nur_eekp_zwei_wege`, ein Beispiel mit
  drei Datenpunkten); vor diesen Terminen bleibt offen, ob eine Pilotphase gilt (`pilotphase_offen_vor_termin`).
* Die Kosten der Krankenfürsorgeeinrichtungen ersetzt der Fonds zu zwei Dritteln, höchstens bis zu den vereinbarten
  Untersuchungskosten (`krankenfuersorge_ersatz_grenzen`, `krankenfuersorge_ersatz_nie_ueber`).

## Nicht modelliert

* @nicht-modelliert 20012320/p3/abs2: Wer die Untersuchungen durchführt, kommt in Betracht (Vertragsärztinnen, Gruppenpraxen, Primärversorgungseinheiten): Leistungserbringer, ohne Zahl, Frist oder Ausnahme für die Betroffenen.
* @nicht-modelliert 20012320/p3/abs3: Gesamtvertrag zwischen Dachverband und Ärztekammer samt Genehmigung durch den Bundesminister: Vertragsrecht zwischen Körperschaften, nicht Teil der Rechte der Schwangeren und Kinder.
* @nicht-modelliert 20012320/p3/abs4: Gesamtvertrag zwischen Dachverband und Hebammengremium samt Genehmigung: wie Abs 3.
* @nicht-modelliert 20012320/p3/abs5/satz2: Überweisung der vom Fonds zu tragenden Kosten gegen Rechnungslegung an den Dachverband: Zahlungsweg, kein Anteil.
* @nicht-modelliert 20012320/p3/abs5/satz3: „kann pauschaliert werden“: Befugnis ohne Höhe; das Modell rechnet die Anteile nach dem ersten Satz (Pauschalierung und Rundung stehen in den Lesarten oben).
* @nicht-modelliert 20012320/p3/abs5/satz4: „angemessene Vorschüsse“: Zahlungsmodalität ohne Höhe.
* @nicht-modelliert 20012320/p3/abs6/satz1: Durchführung auch durch die Krankenfürsorgeeinrichtung des öffentlich-rechtlichen Dienstgebers: Leistungserbringer.
* @nicht-modelliert 20012320/p3/abs6/satz3: „kann pauschaliert werden“, wie Abs 5 Satz 3.
* @nicht-modelliert 20012320/p3/abs6/satz4: „angemessene Vorschüsse“, wie Abs 5 Satz 4.
* @nicht-modelliert 20012320/p3/abs7/satz1: Pflicht der Träger, das Gesundheitsgespräch und die Hebammenberatungen zu ermöglichen (insbesondere durch Vertragshebammen): Organisationspflicht ohne Zahl oder Frist.
* @nicht-modelliert 20012320/p3/abs7/satz3: Überweisung der vom Fonds zu tragenden Kosten an den Dachverband: Zahlungsweg, kein Anteil.
* @nicht-modelliert 20012320/p4/abs1: Ziele und Pflicht des Bundesministers, eine eEKP-Anwendung zu betreiben (Betrieb, Wartung, Auftragsverarbeiter): Organisationsnorm ohne Zahl, Frist oder Ausnahme.
* @nicht-modelliert 20012320/p4/abs2: Anlegen und Befüllen der eEKP (unabhängige eEKP je Schwangerer und Kind, Pflichten der Gesundheitsdiensteanbieter, selbstständige Eintragungen der Betroffenen): Datenverarbeitungsregeln ohne Rechenregel.
* @nicht-modelliert 20012320/p4/abs3: Katalog der zu speichernden Datenarten (Z 1 und Z 2, lit a bis i): Aufzählung von Datenarten, kein Zahlen- oder Fristenmodell.
* @nicht-modelliert 20012320/p4/abs3a: zusätzlich gespeicherte Datenarten (bPK-GH, automatisierte Übernahme): Datenarten.
* @nicht-modelliert 20012320/p4/abs3b: Übernahme der Daten der Schwangeren in den eEKP des Kindes, solange dieser technisch noch nicht angelegt ist: Verfahren der Datenübernahme ohne Zahl oder Frist.
* @nicht-modelliert 20012320/p4/abs3c: freiwillig speicherbare Datenarten (Befunde außerhalb des Programms, Dokumentation der Elternberatung): Datenarten.
* @nicht-modelliert 20012320/p4/abs4: zu den Gesundheitsdiensteanbietern verarbeitete Daten und Anmerkung zu Abs 4a (in Kraft ab 1. 3. 2029, `inKraftSeit`): Datenarten.
* @nicht-modelliert 20012320/p4/abs5: Übernahme besonderer Befunde der Schwangeren in den eEKP des Kindes ohne Rückschluss auf die Identität: Datenübernahme.
* @nicht-modelliert 20012320/p4/abs5a: Begriffsbestimmung „besondere Befunde“ (Anlage 1): Verweis auf den Inhalt der Anlage, nicht modelliert.
* @nicht-modelliert 20012320/p4/abs6: Schließung nach dem Tod der Schwangeren oder des Kindes: der Zeitpunkt hängt von der Ermittlung der Todesfälle durch den Bundesminister ab (keine Frist im Text); `schwangereEkpOffen` und `kindEkpOffen` zeigen nur die Fristen der Abs 7 und 8.
* @nicht-modelliert 20012320/p4/abs8/satz3: Schließung bei vorzeitiger Beendigung der Schwangerschaft durch die Ärztin oder den Arzt „ohne Angabe eines Grundes“: ein Ereignis ohne Frist, nicht aus Daten berechenbar.
* @nicht-modelliert 20012320/p5/abs1: gemeinsame Verantwortliche (Bundesminister, Dachverband, Krankenversicherungsträger) und Aufteilung der Pflichten nach Art 26 DSGVO: Verantwortlichkeit, keine Rechenregel.
* @nicht-modelliert 20012320/p5/abs2: Zwecke, zu denen personenbezogene Daten verarbeitet werden dürfen (Z 1 bis 11): Zweckkatalog.
* @nicht-modelliert 20012320/p5/abs3: Zugriffsberechtigungen (Z 1 bis 10): Berechtigungskatalog; die Zugriffsdauer der Gesundheitsdiensteanbieter ist als Abs 6 Z 4 modelliert.
* @nicht-modelliert 20012320/p5/abs4: automatische Ausstellung des elektronischen Nachweises für den Erhalt des Kinderbetreuungsgeldes in voller Höhe: Verfahren ohne Zahl oder Frist (die Voraussetzung selbst ist `Untersuchungsprogramm.kbgErfuellt`).
* @nicht-modelliert 20012320/p5/abs5: Zweckbindung (Verarbeitung zu anderen als den im Gesetz vorgesehenen Zwecken ist unzulässig): Verbot ohne Zahl, Frist oder Ausnahme.
* @nicht-modelliert 20012320/p5/abs6/satz1: Einleitung der Sicherheitsmaßnahmen (Z 1 bis 4): Ihr Inhalt steht in den Ziffern.
* @nicht-modelliert 20012320/p5/abs6/z1: Datensicherheitsmaßnahmen nach dem 2. Abschnitt des GTelG 2012: Verweis auf technische Maßnahmen.
* @nicht-modelliert 20012320/p5/abs6/z2: Identitätsprüfung (e-card, E-ID, Einmal-Code): Verfahren der Identifikation ohne Zahl oder Frist.
* @nicht-modelliert 20012320/p5/abs6/z3: Protokollierung der Zugriffe und Einsicht in das Protokoll: Verfahrenspflicht ohne Zahl oder Frist.
* @nicht-modelliert 20012320/p5/abs7: Hinweis, dass die Datenverarbeitungen die Voraussetzungen des Art 35 Abs 10 DSGVO für einen Entfall der Datenschutz-Folgenabschätzung erfüllen: Feststellung ohne Rechenregel.
* @nicht-modelliert 20012320/p7/abs1: Auswertungen der Untersuchungs- und Beratungsergebnisse durch den Bundesminister (Zwecke, Datenarten, Verbot der Verarbeitung von Sozialversicherungsnummer und Name): Verwendungszweck ohne Zahl oder Frist.
* @nicht-modelliert 20012320/p7/abs1a: Beiziehung der GÖG für die Auswertungen: Organisationsnorm.
* @nicht-modelliert 20012320/p7/abs2: Übermittlung an die Bundesanstalt Statistik Österreich und Erstellung einer Statistik: Organisationsnorm.
* @nicht-modelliert 20012320/p7/abs2a: pseudonymisierte Auswertungen durch den Dachverband für die Gesamtverträge: Verwendungszweck.
* @nicht-modelliert 20012320/p7/abs3: Entfall des Widerspruchsrechts bei diesen Verarbeitungen und Information der Betroffenen: Rechte der Betroffenen ohne Zahl oder Frist.
* @nicht-modelliert 20012320/p7/abs4/satz1: Zulässigkeit der Speicherung und Weiterverarbeitung für die Zwecke nach Art 5 Abs 1 lit e und lit b und Art 89 DSGVO: Zweckbindung ohne Rechenregel; die Anonymisierungsfrist des Satzes 2 ist modelliert.
* @nicht-modelliert 20012320/p9/abs3: Wahrnehmung der Rechte des Kindes außerhalb des eEKP-Portals und gegenüber der Gesundheitsdiensteanbieter (Satz 1 und 2): Verfahren der Rechtsausübung, ohne Zahl, Frist oder Ausnahme.
* @nicht-modelliert 20012320/p13/abs1/satz3: Verarbeitung im eEKP ab 1. Oktober 2026 auch vor den Verpflichtungsterminen zulässig: eine Erlaubnis für den Zeitraum davor, ohne Pflicht (die Pflicht ab den Terminen ist `schwangerschaftNurEekp`).
* @nicht-modelliert 20012320/p13/abs1/satz4: Einrichtung eines Steuerungsgremiums für die Pilotphasen: Organisationsnorm.
* @nicht-modelliert 20012320/p13/abs1/satz5: Pflicht, durch Verordnung bis zum bundesweiten Vollbetrieb einen Eltern-Kind-Pass aufzulegen: Verordnungsauftrag ohne Zahl oder Frist.
* @nicht-modelliert 20012320/p13/abs2: Wahlrecht zwischen Papierpass und eEKP für bereits geborene Kinder an einem durch Verordnung festgelegten Tag und fehlender Anspruch auf Übertragung der Daten: Die Verordnung wurde nicht gesucht, der Tag ist nicht bekannt.
* Gesamtverträge der Krankenfürsorgeeinrichtungen im Einzelnen, mehrfache Krankenversicherung (§ 3 Abs 1 Z 1).
* Der Inhalt der Anlagen 1 bis 3 (besondere Befunde, Daten an das Kompetenzzentrum KBG).
* Rechte nach § 8 (Auskunft, Sperre, Erinnerung), Umsetzung (§ 11): nicht untersucht, nicht beansprucht; zur Sperre nach § 10 Abs 2 siehe `EKPG/Geltung.lean`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 5, 7, 9, 12, 13 EKPG | `fonds_vollstaendig_nur_aerztlich_gruppe3`, `krankenfuersorge_ersatz_nie_ueber`, `feststellung_geht_vor`, `ekp_schliessungstag_lesarten`

namespace AustrianLawLean.EKPG.Datenhaltung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EKPG.Untersuchungsprogramm
open AustrianLawLean.EKPG.Untersuchungsprogramm.Kindesuntersuchung

/-! ## Schließung und Löschung (§ 4 Abs 7 und 8) -/

/-- Auf welchen Tag bezieht sich die Frist des § 4 Abs 8 EKPG: die erfasste Geburt, sonst der errechnete Geburtstermin. -/
inductive Bezug where
  /-- Die Geburt wurde erfasst (Geburtsdatum des Kindes). -/
  | geburt (tag : Datum)
  /-- Keine Geburt erfasst: errechneter Geburtstermin. -/
  | errechneterTermin (tag : Datum)
  deriving DecidableEq, Repr

/-- Der Bezugstag der Fristen des § 4 Abs 8 EKPG. -/
def Bezug.tag : Bezug → Datum
  | .geburt d => d
  | .errechneterTermin d => d

/-- § 4 Abs 8 Satz 1 und 2 EKPG: Tag der Schließung des eEKP der Schwangeren (83 Tage nach der Geburt bzw. dem
    errechneten Geburtstermin; Lesart: Bezugstag plus 83 Tage).
    @key 20012320/p4/abs8/satz1-2 -/
def schliessungSchwangere (b : Bezug) : Datum := Datum.plusTage b.tag 83

/-- § 4 Abs 8 Satz 4 EKPG: Tag der Löschung der Daten der Schwangeren (30 Jahre nach Geburt bzw. errechnetem
    Geburtstermin; Lesart: Bezugstag plus 30 Jahre).
    @key 20012320/p4/abs8/satz4 -/
def loeschungSchwangere (b : Bezug) : Datum := Datum.plusJahre b.tag 30

/-- § 4 Abs 7 Satz 1 EKPG: Tag der Schließung des eEKP des Kindes: zehn Tage nach dem letzten Tag des Zeitraums, in dem
    die neunte Kindesuntersuchung durchgeführt werden kann (Ende des 62. Lebensmonats).
    @key 20012320/p4/abs7/satz1 -/
def schliessungKind (geb : Datum) : Datum := Datum.plusTage (fensterEnde geb k9.fenster) 10

/-- § 4 Abs 7 Satz 2 EKPG: Tag der Löschung der Daten des Kindes: 30 Jahre nach dem Ende des Zeitraums der neunten
    Kindesuntersuchung (Lesart: Plus 30 Jahre).
    @key 20012320/p4/abs7/satz2 -/
def loeschungKind (geb : Datum) : Datum := Datum.plusJahre (fensterEnde geb k9.fenster) 30

/-- Ist der eEKP des Kindes (Geburt `geb`) am Tag `tag` noch offen, das heißt, der Schließungstag ist noch nicht
    erreicht? **Lesart:** Am Schließungstag selbst ist er geschlossen (das Gesetz sagt „ist zu schließen“); ohne diese
    Entscheidung: `kindEkpOffenW`. -/
def kindEkpOffen (geb tag : Datum) : Bool := Datum.lt tag (schliessungKind geb)

/-- Ist der eEKP der Schwangeren am Tag `tag` noch offen (Lesart wie beim Kind; ohne Entscheidung: `schwangereEkpOffenW`)? -/
def schwangereEkpOffen (b : Bezug) (tag : Datum) : Bool := Datum.lt tag (schliessungSchwangere b)

/-- Der eEKP des Kindes am Tag `tag` ohne Entscheidung über den Schließungstag selbst: `ja` vor dem Schließungstag, `offen` am
    Schließungstag (ob „ist zu schließen“ den Vortag oder diesen Tag meint), `nein` danach. -/
def kindEkpOffenW (geb tag : Datum) : Wertung :=
  if Datum.lt tag (schliessungKind geb) then .ja else if tag == schliessungKind geb then .offen else .nein

/-- Der eEKP der Schwangeren am Tag `tag` ohne Entscheidung über den Schließungstag selbst (wie `kindEkpOffenW`). -/
def schwangereEkpOffenW (b : Bezug) (tag : Datum) : Wertung :=
  if Datum.lt tag (schliessungSchwangere b) then .ja else if tag == schliessungSchwangere b then .offen else .nein

/-- **Die Lesarten zum Schließungstag unterscheiden sich** (§ 4 Abs 7 und 8): Kind, geboren am 15. März 2027, Schließungstag
    24. Mai 2032: am 23. Mai `ja`, am 24. Mai `offen` (die Bool-Sicht sagt `false`), am 25. Mai `nein`. Schwangere, Geburt am 10. Jänner
    2028, Schließungstag 2. April 2028: am 1. April `ja`, am 2. April `offen`, am 3. April `nein`. -/
theorem ekp_schliessungstag_lesarten :
    kindEkpOffenW ⟨2027, 3, 15⟩ ⟨2032, 5, 23⟩ = .ja ∧ kindEkpOffenW ⟨2027, 3, 15⟩ ⟨2032, 5, 24⟩ = .offen ∧
    kindEkpOffenW ⟨2027, 3, 15⟩ ⟨2032, 5, 25⟩ = .nein ∧ kindEkpOffen ⟨2027, 3, 15⟩ ⟨2032, 5, 24⟩ = false ∧
    schwangereEkpOffenW (.geburt ⟨2028, 1, 10⟩) ⟨2028, 4, 1⟩ = .ja ∧
    schwangereEkpOffenW (.geburt ⟨2028, 1, 10⟩) ⟨2028, 4, 2⟩ = .offen ∧
    schwangereEkpOffenW (.geburt ⟨2028, 1, 10⟩) ⟨2028, 4, 3⟩ = .nein ∧
    schwangereEkpOffen (.geburt ⟨2028, 1, 10⟩) ⟨2028, 4, 2⟩ = false := by
  decide +kernel

/-- **Beispiel (§ 4 Abs 7, Zusammenhang mit § 12 EKPUV):** Der eEKP des Kindes ist noch offen, wenn die fünfte Kindesuntersuchung
    (letzte Pflichtuntersuchung, Ende ihres Fensters im 14. Lebensmonat) und sogar die neunte (Ende des 62. Lebensmonats)
    vorgenommen wird; er schließt erst zehn Tage danach. Geburt am 15. März 2027: Ende 14. Lebensmonat 14. Mai 2028, Ende 62.
    Lebensmonat 14. Mai 2032, Schließung am 24. Mai 2032 (Grenze beidseitig: am 23. Mai offen, am 24. Mai geschlossen; ein
    Zahlenbeispiel, kein Satz für jedes Geburtsdatum). -/
theorem beispiel_kind_ekp_offen_bis_zur_fuenften :
    fensterEnde ⟨2027, 3, 15⟩ k5.fenster = ⟨2028, 5, 14⟩ ∧
    kindEkpOffen ⟨2027, 3, 15⟩ ⟨2028, 5, 14⟩ = true ∧
    fensterEnde ⟨2027, 3, 15⟩ k9.fenster = ⟨2032, 5, 14⟩ ∧
    schliessungKind ⟨2027, 3, 15⟩ = ⟨2032, 5, 24⟩ ∧
    kindEkpOffen ⟨2027, 3, 15⟩ ⟨2032, 5, 23⟩ = true ∧
    kindEkpOffen ⟨2027, 3, 15⟩ ⟨2032, 5, 24⟩ = false := by
  decide +kernel

/-- **Satz (§ 4 Abs 8 Satz 1, Grenzen beidseitig):** Geburt am 10. Jänner 2028: Schließung am 2. April 2028 (83 Tage
    später; 2028 ist ein Schaltjahr); am 1. April 2028 ist der eEKP noch offen, am 2. April geschlossen. Ohne erfasste
    Geburt gilt dasselbe ab dem errechneten Geburtstermin. -/
theorem schwangere_ekp_grenzen :
    schliessungSchwangere (.geburt ⟨2028, 1, 10⟩) = ⟨2028, 4, 2⟩ ∧
    schwangereEkpOffen (.geburt ⟨2028, 1, 10⟩) ⟨2028, 4, 1⟩ = true ∧
    schwangereEkpOffen (.geburt ⟨2028, 1, 10⟩) ⟨2028, 4, 2⟩ = false ∧
    schliessungSchwangere (.errechneterTermin ⟨2028, 1, 10⟩) = ⟨2028, 4, 2⟩ ∧
    loeschungSchwangere (.geburt ⟨2028, 1, 10⟩) = ⟨2058, 1, 10⟩ := by
  decide +kernel

/-- Beispiel (Klemmregel, § 4 Abs 8 Satz 4): Geburt am 29. Februar 2028, Löschung der Daten der Schwangeren am
    28. Februar 2058 (kein 29. Februar im Jahr 2058; `Datum.plusJahre`). -/
theorem beispiel_loeschung_schalttag :
    loeschungSchwangere (.geburt ⟨2028, 2, 29⟩) = ⟨2058, 2, 28⟩ := by decide +kernel

/-- Beispiel (§ 4 Abs 7 Satz 2): Geburt am 15. März 2027, Löschung der Daten des Kindes am 14. Mai 2062 (30 Jahre
    nach dem 14. Mai 2032); die Schließung liegt davor. -/
theorem beispiel_loeschung_kind :
    loeschungKind ⟨2027, 3, 15⟩ = ⟨2062, 5, 14⟩ ∧
    Datum.lt (schliessungKind ⟨2027, 3, 15⟩) (loeschungKind ⟨2027, 3, 15⟩) = true := by decide +kernel

/-! ## Zugriff und Anonymisierung (§ 5 Abs 6 Z 4, § 7 Abs 4) -/

/-- § 5 Abs 6 Z 4 EKPG (Lesart): Darf ein Gesundheitsdiensteanbieter am Tag `zugriff` noch zugreifen, wenn die eindeutige
    Identität am Tag `pruefung` überprüft wurde? Vom Prüftag bis einschließlich zum 7. Tag danach; ohne diese Entscheidung über den
    7. Tag: `zugriffNochMoeglichW`.
    @key 20012320/p5/abs6/z4 -/
def zugriffNochMoeglich (pruefung zugriff : Datum) : Bool :=
  Datum.le pruefung zugriff && Datum.le zugriff (Datum.plusTage pruefung 7)

/-- § 5 Abs 6 Z 4 EKPG ohne Entscheidung über den 7. Tag nach der Überprüfung: `ja` vom Prüftag bis zum 6. Tag danach, `offen` am
    7. Tag danach (hängt von der Uhrzeit der Überprüfung ab), sonst `nein`. -/
def zugriffNochMoeglichW (pruefung zugriff : Datum) : Wertung :=
  if Datum.lt zugriff pruefung then .nein
  else if Datum.le zugriff (Datum.plusTage pruefung 6) then .ja
  else if zugriff == Datum.plusTage pruefung 7 then .offen
  else .nein

/-- **Die Lesarten zum Zugriff unterscheiden sich** (§ 5 Abs 6 Z 4): Überprüfung am 25. Februar 2028: Zugriff am 2. März (6. Tag
    danach) `ja`, am 3. März (7. Tag) `offen` (die Bool-Sicht sagt `true`), am 4. März `nein`. -/
theorem zugriff_lesarten :
    zugriffNochMoeglichW ⟨2028, 2, 25⟩ ⟨2028, 3, 2⟩ = .ja ∧ zugriffNochMoeglichW ⟨2028, 2, 25⟩ ⟨2028, 3, 3⟩ = .offen ∧
    zugriffNochMoeglichW ⟨2028, 2, 25⟩ ⟨2028, 3, 4⟩ = .nein ∧ zugriffNochMoeglichW ⟨2028, 2, 25⟩ ⟨2028, 2, 24⟩ = .nein ∧
    zugriffNochMoeglichW ⟨2028, 2, 25⟩ ⟨2028, 2, 25⟩ = .ja ∧ zugriffNochMoeglich ⟨2028, 2, 25⟩ ⟨2028, 3, 3⟩ = true := by
  decide +kernel

/-- Grenzen beidseitig (§ 5 Abs 6 Z 4): Prüfung am 25. Februar 2028 (Schaltjahr): Zugriff am 3. März 2028 (7. Tag danach)
    möglich, am 4. März nicht mehr, vor der Prüfung nicht. -/
theorem zugriff_grenzen :
    zugriffNochMoeglich ⟨2028, 2, 25⟩ ⟨2028, 3, 3⟩ = true ∧ zugriffNochMoeglich ⟨2028, 2, 25⟩ ⟨2028, 3, 4⟩ = false ∧
    zugriffNochMoeglich ⟨2028, 2, 25⟩ ⟨2028, 2, 24⟩ = false ∧ zugriffNochMoeglich ⟨2028, 2, 25⟩ ⟨2028, 2, 25⟩ = true := by
  decide +kernel

/-- § 7 Abs 4 EKPG (Lesart): Der späteste Tag der Anonymisierung ist 50 Jahre nach der Speicherung (`Datum.plusJahre`);
    früher nur, sobald der Personenbezug nicht mehr erforderlich ist (nicht modelliert).
    @key 20012320/p7/abs4/satz2 -/
def anonymisierungSpaetestens (gespeichert : Datum) : Datum := Datum.plusJahre gespeichert 50

/-- Beispiel (§ 7 Abs 4): Gespeichert am 1. Oktober 2026 (Inkrafttreten): spätestens am 1. Oktober 2076 anonymisieren;
    gespeichert am 29. Februar 2028: am 28. Februar 2078 (Klemmregel). -/
theorem beispiel_anonymisierung :
    anonymisierungSpaetestens ⟨2026, 10, 1⟩ = ⟨2076, 10, 1⟩ ∧
    anonymisierungSpaetestens ⟨2028, 2, 29⟩ = ⟨2078, 2, 28⟩ := by decide +kernel

/-! ## Rechte des Kindes (§ 9 EKPG) -/

/-- Ergebnis der Prüfung der Entscheidungsfähigkeit des Kindes (§ 9 EKPG). `vermutet` heißt: nicht festgestellt, aber
    nach § 9 Abs 2 vermutet; `offen`: weder festgestellt noch vermutet. -/
inductive Faehigkeit where
  | ja
  | nein
  | vermutet
  | offen
  deriving DecidableEq, Repr

/-- § 9 Abs 1 und 2 EKPG: Entscheidungsfähigkeit eines Kindes mit der Geburt `geb` am `stichtag`. `fachlich` ist die
    Wertung nach § 24 Abs 2 ABGB (Eingabe, offen = nicht entschieden). Ist sie entschieden, geht sie vor; sonst greift die
    Vermutung ab dem vollendeten 14. Lebensjahr (Beginn des Geburtstages).
    @key 20012320/p9/abs1, 20012320/p9/abs2 -/
def entscheidungsfaehigkeit (geb stichtag : Datum) (fachlich : Wertung) : Faehigkeit :=
  match fachlich with
  | .ja => .ja
  | .nein => .nein
  | .offen => if Datum.vollendetAmAnfang geb stichtag 14 then .vermutet else .offen

/-- Darf das Kind seine Rechte nach § 8 Abs 3 selbst wahrnehmen (§ 9 Abs 1)? `vermutet` zählt als `ja`, `offen` bleibt
    offen. -/
def kindWahrnehmungSelbst : Faehigkeit → Wertung
  | .ja => .ja
  | .vermutet => .ja
  | .nein => .nein
  | .offen => .offen

/-- **Satz (§ 9 Abs 2, Grenzen beidseitig):** Kind, geboren am 10. Juni 2013: Am 10. Juni 2027 ist das 14. Lebensjahr
    vollendet (Vermutung), am 9. Juni 2027 nicht (offen). -/
theorem vermutung_grenze :
    entscheidungsfaehigkeit ⟨2013, 6, 10⟩ ⟨2027, 6, 10⟩ .offen = .vermutet ∧
    entscheidungsfaehigkeit ⟨2013, 6, 10⟩ ⟨2027, 6, 9⟩ .offen = .offen := by decide

/-- **Satz (§ 9 Abs 2 „im Zweifel“, Vorrang der Feststellung):** Eine entschiedene Wertung geht der Vermutung vor, in
    beiden Richtungen und für jedes Datum: Mit `.nein` bleibt ein 17-Jähriger nicht entscheidungsfähig, mit `.ja` ist ein
    Kind unter 14 entscheidungsfähig. -/
theorem feststellung_geht_vor (geb stichtag : Datum) :
    entscheidungsfaehigkeit geb stichtag .nein = .nein ∧ entscheidungsfaehigkeit geb stichtag .ja = .ja := by
  constructor <;> rfl

/-- **Satz (§ 9 Abs 2):** Die Vermutung entscheidet nie allein: bei offener Wertung ist das Ergebnis weder `ja` noch
    `nein` (sondern `vermutet` oder `offen`); ein festgestelltes `nein` verdrängt sie (`feststellung_geht_vor`). -/
theorem vermutung_nie_nein (geb stichtag : Datum) :
    entscheidungsfaehigkeit geb stichtag .offen ≠ .nein ∧ entscheidungsfaehigkeit geb stichtag .offen ≠ .ja := by
  unfold entscheidungsfaehigkeit
  by_cases h : Datum.vollendetAmAnfang geb stichtag 14 = true <;> simp [h]

/-- Die praktische Antwort `kindWahrnehmungSelbst` folgt der festgestellten Wertung: `nein` bleibt `nein`, `ja` bleibt `ja`,
    gleich welches Alter das Kind hat (§ 9 Abs 1). -/
theorem wahrnehmung_beispiele (geb stichtag : Datum) :
    kindWahrnehmungSelbst (entscheidungsfaehigkeit geb stichtag .nein) = .nein ∧
    kindWahrnehmungSelbst (entscheidungsfaehigkeit geb stichtag .ja) = .ja := by
  constructor <;> rfl

/-- **Alle vier Ausgänge** der praktischen Antwort `kindWahrnehmungSelbst` (§ 9 Abs 1 und 2): `vermutet` zählt als `ja` (die Vermutung
    „im Zweifel“ gilt, bis das Gegenteil feststeht), `offen` bleibt `offen`. Kind, geboren am 10. Juni 2013: mit offener Wertung am
    10. Juni 2027 `ja` (vermutet), am 9. Juni 2027 `offen`. -/
theorem wahrnehmung_vermutet_und_offen :
    kindWahrnehmungSelbst .ja = .ja ∧ kindWahrnehmungSelbst .vermutet = .ja ∧ kindWahrnehmungSelbst .nein = .nein ∧
    kindWahrnehmungSelbst .offen = .offen ∧
    kindWahrnehmungSelbst (entscheidungsfaehigkeit ⟨2013, 6, 10⟩ ⟨2027, 6, 10⟩ .offen) = .ja ∧
    kindWahrnehmungSelbst (entscheidungsfaehigkeit ⟨2013, 6, 10⟩ ⟨2027, 6, 9⟩ .offen) = .offen := by
  decide

/-! ## Träger und Kosten (§ 3 Abs 1, 5, 7, 7a, 8) -/

/-- Die drei Personengruppen des § 3 Abs 1 EKPG. -/
inductive Gruppe where
  /-- Z 1: in der gesetzlichen Krankenversicherung pflichtversichert oder freiwillig versichert. -/
  | versichert
  /-- Z 2: als Angehörige Anspruch auf Leistungen der gesetzlichen Krankenversicherung. -/
  | angehoerig
  /-- Z 3: alle übrigen Personen. -/
  | uebrige
  deriving DecidableEq, Repr

/-- Wer führt die ärztlichen Untersuchungen durch, also welcher Träger ist zuständig (§ 3 Abs 1 EKPG)? -/
inductive Traeger where
  /-- Z 1: der Träger der Krankenversicherung der Person. -/
  | eigenerTraeger
  /-- Z 2: der Versicherungsträger, gegen den sich der Anspruch des Angehörigen richtet. -/
  | anspruchsTraeger
  /-- Z 3: die Österreichische Gesundheitskasse. -/
  | oegk
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 1 bis 3 EKPG.
    @key 20012320/p3/abs1 -/
def traeger : Gruppe → Traeger
  | .versichert => .eigenerTraeger
  | .angehoerig => .anspruchsTraeger
  | .uebrige => .oegk

/-- Kostenarten, für die § 3 den Anteil des Ausgleichsfonds für Familienbeihilfen regelt (Abs 7a: Das Gesundheitsgespräch kann wahlweise
    bei einer Ärztin oder einem Arzt oder bei einer Hebamme erfolgen).
    @key 20012320/p3/abs7a -/
inductive Leistung where
  /-- Ärztliche Untersuchungen nach § 2 EKPG (Abs 5). -/
  | aerztlicheUntersuchung
  /-- Gesundheitsgespräch bei einem Gesundheitsdiensteanbieter nach § 2 Abs 3 Z 1, also einer Ärztin oder einem Arzt für
      Allgemeinmedizin oder einer Fachärztin oder einem Facharzt für Allgemeinmedizin und Familienmedizin (Abs 5, Abs 7a). -/
  | gesundheitsgespraechAerztlich
  /-- Gesundheitsgespräch bei einer Hebamme (§ 2 Abs 3 Z 3; Abs 7). -/
  | gesundheitsgespraechHebamme
  /-- Beratungen mit einer Hebamme (Abs 7). -/
  | hebammenberatung
  /-- Betrieb und Wartung des eEKP (Abs 8). -/
  | betriebEekp
  deriving DecidableEq, Repr

/-- Anteil des Ausgleichsfonds für Familienbeihilfen in Dritteln (3 = zur Gänze, 2 = zu zwei Dritteln): § 3 Abs 5
    (Gruppe `uebrige`: ärztliche Untersuchungen und ärztliches Gesundheitsgespräch zur Gänze, sonst zwei Drittel; für das
    ärztliche Gesundheitsgespräch der Gruppen Z 1 und 2 ist das die Lesart zu „Untersuchungskosten“, siehe Kopf),
    Abs 7 (Hebammenleistungen: zwei Drittel für alle), Abs 8 (Betrieb: zwei Drittel).
    @key 20012320/p3/abs5/satz1, 20012320/p3/abs7/satz2, 20012320/p3/abs8 -/
def fondsDrittel : Gruppe → Leistung → Nat
  | .uebrige, .aerztlicheUntersuchung => 3
  | .uebrige, .gesundheitsgespraechAerztlich => 3
  | _, _ => 2

/-- Anteil des Ausgleichsfonds in Cent bei Gesamtkosten `kosten` (Lesart: Abrundung, siehe Kopf). -/
def fondsCent (g : Gruppe) (l : Leistung) (kosten : Nat) : Nat := kosten * fondsDrittel g l / 3

/-- Anteil der Träger der Krankenversicherung in Cent (Rest). -/
def kvCent (g : Gruppe) (l : Leistung) (kosten : Nat) : Nat := kosten - fondsCent g l kosten

/-- **Satz (§ 3 Abs 5 bis 8):** Fonds und Träger decken immer genau die Gesamtkosten, und der Fonds trägt nie mehr als
    die Gesamtkosten (die Teilung verliert und erfindet keinen Cent). -/
theorem kostenteilung_summe (g : Gruppe) (l : Leistung) (kosten : Nat) :
    fondsCent g l kosten + kvCent g l kosten = kosten ∧ fondsCent g l kosten ≤ kosten := by
  have h : fondsDrittel g l ≤ 3 := by
    cases g <;> cases l <;> simp [fondsDrittel]
  have : kosten * fondsDrittel g l / 3 ≤ kosten := by
    have : kosten * fondsDrittel g l ≤ kosten * 3 := Nat.mul_le_mul_left _ h
    omega
  unfold kvCent fondsCent
  omega

/-- **Satz (§ 3 Abs 5, Abs 7):** Der Ausgleichsfonds trägt die Kosten zur Gänze nur bei Personen der Gruppe Z 3 und nur
    bei ärztlichen Untersuchungen und beim ärztlichen Gesundheitsgespräch; bei jeder anderen Gruppe oder Leistung trägt er
    zwei Drittel (mit dem Rest der Träger, `kostenteilung_summe`). -/
theorem fonds_vollstaendig_nur_aerztlich_gruppe3 (g : Gruppe) (l : Leistung) :
    (fondsDrittel g l = 3 ↔ (g = .uebrige ∧ (l = .aerztlicheUntersuchung ∨ l = .gesundheitsgespraechAerztlich))) ∧
    (fondsDrittel g l ≠ 3 → fondsDrittel g l = 2) := by
  cases g <;> cases l <;> simp [fondsDrittel]

/-- **Satz (§ 3 Abs 7a):** Dasselbe Gesundheitsgespräch kostet den Fonds für eine Person der Gruppe Z 3 unterschiedlich viel,
    je nachdem, ob es bei einer Ärztin für Allgemeinmedizin (§ 2 Abs 3 Z 1) oder bei einer Hebamme stattfindet: bei Gesamtkosten von 90 Euro (9000 Cent) trägt
    der Fonds 9000 Cent beim ärztlichen und 6000 Cent beim Gesundheitsgespräch durch eine Hebamme. -/
theorem gespraech_wahlweise_kosten :
    fondsCent .uebrige .gesundheitsgespraechAerztlich 9000 = 9000 ∧
    fondsCent .uebrige .gesundheitsgespraechHebamme 9000 = 6000 ∧
    kvCent .uebrige .gesundheitsgespraechAerztlich 9000 = 0 ∧
    kvCent .uebrige .gesundheitsgespraechHebamme 9000 = 3000 := by decide

/-- § 3 Abs 6 Satz 2 EKPG: Der Fonds ersetzt den Krankenfürsorgeeinrichtungen zwei Drittel der Kosten, „soweit sie die zwischen dem
    Dachverband und der Österreichischen Ärztekammer vereinbarten Untersuchungskosten nicht überschreiten“: zwei Drittel des Kleineren
    von tatsächlichen und vereinbarten Kosten (Lesart: der Teil bis zu den vereinbarten Kosten; abgerundet wie bei `fondsCent`).
    @key 20012320/p3/abs6/satz2 -/
def krankenfuersorgeErsatzCent (kostenCent vereinbartCent : Nat) : Nat := min kostenCent vereinbartCent * 2 / 3

/-- **§ 3 Abs 6 Satz 2, beide Seiten der Grenze:** Bei 9000 Cent Kosten und 12000 Cent vereinbarten Kosten ersetzt der Fonds 6000
    Cent; bei 15000 Cent Kosten und 12000 Cent vereinbarten nur 8000 Cent (zwei Drittel von 12000); bei genau gleichen Beträgen
    (10000) 6666 Cent. -/
theorem krankenfuersorge_ersatz_grenzen :
    krankenfuersorgeErsatzCent 9000 12000 = 6000 ∧ krankenfuersorgeErsatzCent 15000 12000 = 8000 ∧
    krankenfuersorgeErsatzCent 10000 10000 = 6666 ∧ krankenfuersorgeErsatzCent 0 12000 = 0 := by
  decide

/-- **Satz (§ 3 Abs 6 Satz 2):** Der Ersatz übersteigt nie die tatsächlichen Kosten und nie die vereinbarten Untersuchungskosten. -/
theorem krankenfuersorge_ersatz_nie_ueber (kosten vereinbart : Nat) :
    krankenfuersorgeErsatzCent kosten vereinbart ≤ kosten ∧ krankenfuersorgeErsatzCent kosten vereinbart ≤ vereinbart := by
  unfold krankenfuersorgeErsatzCent
  constructor <;> omega

/-- Rechenbeispiel mit Rest (Lesart: Abrundung beim Fonds): 100 Cent ärztliche Untersuchung bei einer Versicherten: Fonds
    66 Cent, Träger 34 Cent; bei der Gruppe Z 3: Fonds 100 Cent. -/
theorem beispiel_kosten_rest :
    fondsCent .versichert .aerztlicheUntersuchung 100 = 66 ∧ kvCent .versichert .aerztlicheUntersuchung 100 = 34 ∧
    fondsCent .uebrige .aerztlicheUntersuchung 100 = 100 ∧ kvCent .angehoerig .betriebEekp 3 = 1 := by decide

/-- Beispiel (§ 3 Abs 1): jede der drei Gruppen hat ihren Träger. -/
theorem beispiel_traeger :
    traeger .versichert = .eigenerTraeger ∧ traeger .angehoerig = .anspruchsTraeger ∧ traeger .uebrige = .oegk := by decide

/-! ## Inkrafttreten und ausschließlich elektronische Dokumentation (§ 12, § 13) -/

/-- Die Gruppen von Bestimmungen des § 12 EKPG mit eigenem Inkrafttreten. -/
inductive Gruppe12 where
  /-- § 6 Abs 1 (Z 1). -/
  | paragraph6Abs1
  /-- § 4 Abs 1, § 8 Abs 1 und § 11 (Z 2). -/
  | paragraph4Abs1_8Abs1_11
  /-- § 4 Abs 4a (Z 3). -/
  | paragraph4Abs4a
  /-- Alle übrigen Bestimmungen (Z 4). -/
  | uebrige
  deriving DecidableEq, Repr

/-- § 12 EKPG: Tag des Inkrafttretens der Gruppe.
    @key 20012320/p12 -/
def inKraftSeit : Gruppe12 → Datum
  | .paragraph6Abs1 => ⟨2028, 1, 1⟩
  | .paragraph4Abs1_8Abs1_11 => ⟨2023, 6, 30⟩
  | .paragraph4Abs4a => ⟨2029, 3, 1⟩
  | .uebrige => ⟨2026, 10, 1⟩

/-- Ist die Gruppe am Tag `tag` in Kraft? -/
def inKraft (g : Gruppe12) (tag : Datum) : Bool := Datum.le (inKraftSeit g) tag

/-- Grenzen beidseitig (§ 12 EKPG): Die übrigen Bestimmungen (etwa § 4 Abs 7 und 8) gelten ab 1. Oktober 2026, nicht am
    30. September; § 6 Abs 1 ab 1. Jänner 2028, § 4 Abs 4a ab 1. März 2029, § 4 Abs 1, § 8 Abs 1 und § 11 ab 30. Juni 2023. -/
theorem inkrafttreten_grenzen :
    inKraft .uebrige ⟨2026, 10, 1⟩ = true ∧ inKraft .uebrige ⟨2026, 9, 30⟩ = false ∧
    inKraft .paragraph6Abs1 ⟨2028, 1, 1⟩ = true ∧ inKraft .paragraph6Abs1 ⟨2027, 12, 31⟩ = false ∧
    inKraft .paragraph4Abs4a ⟨2029, 3, 1⟩ = true ∧ inKraft .paragraph4Abs4a ⟨2029, 2, 28⟩ = false ∧
    inKraft .paragraph4Abs1_8Abs1_11 ⟨2023, 6, 30⟩ = true ∧ inKraft .paragraph4Abs1_8Abs1_11 ⟨2023, 6, 29⟩ = false := by decide

/-- § 13 Abs 1 Satz 1 und 2 EKPG: Ist eine Schwangerschaft, die am Tag `feststellung` ärztlich festgestellt wurde, ausschließlich im
    eEKP zu dokumentieren? `ja`, wenn der Verpflichtungstermin des Satzes 1 (1. Oktober 2027) erreicht ist; davor hängt es von einer
    Pilotphase nach Satz 2 ab (Verordnung für bestimmte Regionen mit früherem Verpflichtungstermin): Das Ergebnis ist dann die
    Wertung `pilotphaseErreicht` (Eingabe; `offen` heißt ‚Pilotregion unbekannt‘, nie ‚nicht verpflichtet‘).
    @key 20012320/p13/abs1/satz1, 20012320/p13/abs1/satz2 -/
def schwangerschaftNurEekp (pilotphaseErreicht : Wertung) (feststellung : Datum) : Wertung :=
  if Datum.le ⟨2027, 10, 1⟩ feststellung then .ja else pilotphaseErreicht

/-- § 13 Abs 1 Satz 1 und 2 EKPG: Wird ein Kind ausschließlich im eEKP dokumentiert? `ja`, wenn es ab 1. März 2028 geboren wurde oder
    aus einer ab 1. Oktober 2027 festgestellten Schwangerschaft hervorgeht (`feststellungMutter`); sonst entscheidet eine Pilotphase
    (`pilotphaseErreicht`). `feststellungMutter = none` heißt: unbekannt, nicht ‚keine Schwangerschaft‘; dann kann ein Kind, das
    vor dem 1. März 2028 geboren wurde, ohne Pilotphase nur `offen` sein. -/
def kindNurEekp (pilotphaseErreicht : Wertung) (geburt : Datum) (feststellungMutter : Option Datum) : Wertung :=
  if Datum.le ⟨2028, 3, 1⟩ geburt then .ja
  else
    match feststellungMutter with
    | some f => schwangerschaftNurEekp pilotphaseErreicht f
    | none => Wertung.oder .offen pilotphaseErreicht

/-- **Beispiel (§ 13 Abs 1, Grenzen beidseitig, ohne Pilotphase):** Feststellung am 30. September 2027: nein; am 1. Oktober 2027: ja.
    Kind, geboren am 29. Februar 2028, ohne Pilotphase: aus einer am 30. September 2027 festgestellten Schwangerschaft nein, aus
    einer am 1. Oktober 2027 festgestellten ja; geboren am 1. März 2028 ja, auch bei unbekannter Feststellung. -/
theorem eekp_grenzen :
    schwangerschaftNurEekp .nein ⟨2027, 9, 30⟩ = .nein ∧ schwangerschaftNurEekp .nein ⟨2027, 10, 1⟩ = .ja ∧
    kindNurEekp .nein ⟨2028, 2, 29⟩ (some ⟨2027, 9, 30⟩) = .nein ∧ kindNurEekp .nein ⟨2028, 2, 29⟩ (some ⟨2027, 10, 1⟩) = .ja ∧
    kindNurEekp .nein ⟨2028, 3, 1⟩ none = .ja ∧ kindNurEekp .nein ⟨2028, 3, 1⟩ (some ⟨2027, 9, 30⟩) = .ja := by
  decide

/-- **Beispiel (§ 13 Abs 1, zwei voneinander unabhängige Wege, ohne Pilotphase):** Ein Kind kann ausschließlich im eEKP dokumentiert
    werden, obwohl es vor dem 1. März 2028 geboren ist (Mutter: Feststellung am 1. Oktober 2027, Geburt am 15. Dezember 2027), und ein
    Kind aus einer früher festgestellten Schwangerschaft, wenn es ab dem 1. März 2028 geboren wird (Mutter: Feststellung am
    30. September 2027, Geburt am 1. März 2028). Dagegen ist es nach Satz 1 nicht der Fall bei Feststellung am 30. September 2027 und
    Geburt am 29. Februar 2028. -/
theorem kind_nur_eekp_zwei_wege :
    kindNurEekp .nein ⟨2027, 12, 15⟩ (some ⟨2027, 10, 1⟩) = .ja ∧
    kindNurEekp .nein ⟨2028, 3, 1⟩ (some ⟨2027, 9, 30⟩) = .ja ∧
    kindNurEekp .nein ⟨2028, 2, 29⟩ (some ⟨2027, 9, 30⟩) = .nein := by
  decide

/-- **Die Pilotphase bleibt offen** (§ 13 Abs 1 Satz 2): Vor den Terminen des Satzes 1 ist das Ergebnis genau die Wertung der Pilotphase
    (`offen` bleibt `offen`, `ja` ist `ja`); nach den Terminen ändert sie nichts. Ein Kind, geboren am 29. Februar 2028, mit
    unbekannter Feststellung der Mutter ist ohne Pilotphase nur `offen`, mit Pilotphase `ja`, nach dem 1. März 2028 stets `ja`. -/
theorem pilotphase_offen_vor_termin :
    schwangerschaftNurEekp .offen ⟨2027, 9, 30⟩ = .offen ∧ schwangerschaftNurEekp .ja ⟨2027, 9, 30⟩ = .ja ∧
    schwangerschaftNurEekp .offen ⟨2027, 10, 1⟩ = .ja ∧ schwangerschaftNurEekp .nein ⟨2027, 10, 1⟩ = .ja ∧
    kindNurEekp .nein ⟨2028, 2, 29⟩ none = .offen ∧ kindNurEekp .ja ⟨2028, 2, 29⟩ none = .ja ∧
    kindNurEekp .offen ⟨2028, 2, 29⟩ (some ⟨2027, 9, 30⟩) = .offen ∧ kindNurEekp .offen ⟨2028, 3, 1⟩ none = .ja := by
  decide

end AustrianLawLean.EKPG.Datenhaltung

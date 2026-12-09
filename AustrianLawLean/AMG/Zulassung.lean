import AustrianLawLean.AVG.Fristen
import AustrianLawLean.BAO.Fristen

/-!
# Arzneimittel: Zulassung, Parallelimport, Entscheidungsfrist, Gültigkeit, Erlöschen (§§ 7, 10c, 18, 20, 22 AMG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Arzneimittelgesetz (AMG, Gesetzesnummer 10010441):
§ 7 (`NOR40256794`), § 11 (`NOR40256803`), § 12 (`NOR40071219`), § 10c (`NOR40153261`), § 18 (`NOR40256809`), § 20 (`NOR40256813`), § 22 (`NOR40256815`). Eine Abfrage der
Paragraphenliste mit Fassungsdatum 1. Juni 2028 liefert für diese fünf (§§ 7, 10c, 18, 20, 22; für §§ 11 und 12 ebenso) Paragraphen dieselben Dokumentnummern; eine kundgemachte
künftige Fassung gibt es nicht (anders bei §§ 94k und 94l, siehe `AMG.Bevorratung`).

Zitate:
* **§ 7 Abs 1 AMG:** „Arzneispezialitäten dürfen im Inland erst abgegeben oder für die Abgabe im Inland bereitgehalten werden, wenn sie vom
  Bundesamt für Sicherheit im Gesundheitswesen zugelassen sind, es sei denn, es handelt sich um 1. gemäß der Verordnung (EG) Nr. 726/2004, der
  Verordnung (EG) Nr. 726/2004 in Verbindung mit der Verordnung (EG) Nr. 1901/2006, oder der Verordnung (EG) Nr. 1394/2007 zugelassene
  Arzneispezialitäten, oder 2. Arzneispezialitäten, deren Verbringen oder Einfuhr nach dem Arzneiwareneinfuhrgesetz 2010, BGBl. I Nr. 79/2010,
  erfolgt.“
* **§ 7 Abs 2 AMG:** „Arzneispezialitäten, die einer Monographie des Arzneibuches im Sinne des § 1 des Arzneibuchgesetzes entsprechen, in einer
  Apotheke hergestellt werden und dazu bestimmt sind, in der Apotheke, in der sie hergestellt worden sind, unmittelbar an den Verbraucher abgegeben
  zu werden, unterliegen nicht der Zulassung.“
* **§ 7 Abs 3 AMG:** „Nicht als Arzneispezialitäten, die gemäß Abs. 1 der Zulassung unterliegen, gelten Arzneimittel, die in einer Apotheke auf
  Grund der Herstellungsanweisung eines zur selbständigen Berufsausübung im Inland berechtigten Arztes oder Zahnarztes hergestellt und dort wegen
  eines vorhersehbar wiederkehrenden Bedarfes bereitgehalten werden, um über besondere Anordnung dieses Arztes oder Zahnarztes an Anwender oder
  Verbraucher abgegeben zu werden.“
* **§ 7 Abs 12 AMG:** „Abs. 2 gilt nicht für 1. Arzneispezialitäten im Sinne des § 26, 2. Arzneispezialitäten zur Injektion, 3. sterile,
  pyrogenfreie Spülflüssigkeiten, 4. radioaktive Arzneispezialitäten und 5. Arzneispezialitäten, die gemäß § 2 Abs. 1 des Rezeptpflichtgesetzes
  oder nach suchtgiftrechtlichen Bestimmungen der Rezeptpflicht unterliegen.“
* **§ 11 Abs 2 AMG:** „Homöopathische Arzneispezialitäten im Sinne des Abs. 1 dürfen im Inland nur abgegeben oder für die Abgabe bereitgehalten werden, wenn sie beim Bundesamt für Sicherheit im Gesundheitswesen angemeldet und gemäß § 27 Abs. 1 Z 2 registriert wurden.“
* **§ 12 Abs 1 AMG:** „Traditionelle pflanzliche Arzneispezialitäten dürfen im Inland nur abgegeben oder für die Abgabe bereitgehalten werden, wenn sie beim Bundesamt für Sicherheit im Gesundheitswesen angemeldet und gemäß § 27 Abs. 1 Z 3 registriert wurden.“
* **§ 22 Abs 2 AMG:** „Das Bundesamt für Sicherheit im Gesundheitswesen kann aus Gründen des Gesundheitsschutzes Ausnahmen von Abs. 1 vorsehen.“
* **§ 10c Abs 1 AMG:** „Arzneispezialitäten, 1. die einer in Österreich auf der Grundlage dieses Bundesgesetzes zugelassenen bzw. registrierten
  Arzneispezialität (Bezugszulassung) entsprechen, 2. die aus einer anderen Vertragspartei des Abkommens über den Europäischen Wirtschaftsraum
  eingeführt werden, und 3. bei denen die für die schon zugelassene bzw. registrierte Arzneispezialität erfolgte Beurteilung der Sicherheit und der
  Wirksamkeit ohne jedes Risiko für den Schutz der Gesundheit verwendet werden kann, dürfen nur in Verkehr gebracht werden, wenn das Bundesamt
  für Sicherheit im Gesundheitswesen eine Genehmigung für den Vertrieb im Parallelimport erteilt hat.“
* **§ 10c Abs 4 AMG:** „Arzneispezialitäten, die einer gemäß der Verordnung (EG) Nr. 726/2004 erteilten Zulassung sowie Abs. 1 Z 2 und 3
  entsprechen, dürfen nur in Verkehr gebracht werden, wenn sie mit einer deutschsprachigen Kennzeichnung und Gebrauchsinformation versehen sind und
  eine deutschsprachige Fachinformation vorliegt und vorher eine Meldung an die Agentur und das Bundesamt für Sicherheit im Gesundheitswesen
  erfolgt ist.“
* **§ 18 Abs 1 AMG:** „[…] hat das Bundesamt für Sicherheit im Gesundheitswesen ohne unnötigen Aufschub, spätestens aber 1. sieben Monate nach
  Einlangen des Antrages auf Zulassung bzw. der Anmeldung zur Registrierung einer Arzneispezialität und 2. 45 Tage nach Einlangen eines Antrages auf
  Genehmigung für den Vertrieb im Parallelimport einen Bescheid zu erlassen.“
* **§ 18 Abs 2 AMG:** „Die Mitteilung des Ergebnisses des Ermittlungsverfahrens an den Antragsteller bzw. Anmeldenden und der Auftrag zur
  Verbesserung des Antrages oder Anmeldung oder der Antrags- oder Anmeldungsunterlagen hemmen die Frist gemäß Abs. 1 bis zum Einlangen der
  Stellungnahme des Antragstellers oder Anmeldenden oder der Verbesserung.“
* **§ 20 Abs 1 AMG:** „Eine Zulassung einer Arzneispezialität und eine Registrierung einer traditionellen pflanzlichen, homöopathischen oder
  apothekeneigenen Arzneispezialität sind grundsätzlich fünf Jahre gültig.“
* **§ 20 Abs 2 AMG:** „[…] kann beim Bundesamt für Sicherheit im Gesundheitswesen frühestens vier Jahre nach Rechtskraft des Zulassungs- bzw.
  Registrierungsbescheides bis spätestens neun Monate vor Ablauf von fünf Jahren nach Rechtskraft des Zulassungs- bzw. Registrierungsbescheides den
  Antrag auf Verlängerung der Zulassung bzw. Registrierung stellen, wenn die Zulassungs- bzw. Registrierungsvoraussetzungen nach dem Stand der
  Wissenschaften gegeben sind.“ Und: „Wird eine konsolidierte Fassung dieser Unterlagen rechtzeitig und vollständig vorgelegt, so bleibt die
  Zulassung bzw. Registrierung bis zur Entscheidung des Bundesamts für Sicherheit im Gesundheitswesen über die Verlängerung der Zulassung bzw.
  Registrierung gültig.“
* **§ 20 Abs 4 AMG:** „Wird die Zulassung bzw. Registrierung gemäß Abs. 2 vom Bundesamt für Sicherheit im Gesundheitswesen verlängert, so gilt
  diese ohne zeitliche Begrenzung, sofern nicht das Bundesamt für Sicherheit im Gesundheitswesen aus Gründen der Pharmakovigilanz, einschließlich
  einer zu geringen Anzahl an Personen, bei denen die betreffende Arzneispezialität angewendet wird, eine weitere Befristung von fünf Jahren
  festsetzt.“
* **§ 22 Abs 1 AMG:** „Wird eine zugelassene oder registrierte traditionelle pflanzliche oder apothekeneigene Arzneispezialität innerhalb von drei
  Jahren nach Rechtskraft des Zulassungs- bzw. Registrierungsbescheides im Inland nicht tatsächlich in Verkehr gebracht, oder befindet sich eine
  zuvor im Inland in den Verkehr gebrachte zugelassene bzw. registrierte traditionelle pflanzliche oder apothekeneigene Arzneispezialität drei
  aufeinander folgende Jahre lang nicht mehr auf dem Markt, so erlischt die Zulassung bzw. Registrierung. Das Bundesamt für Sicherheit im
  Gesundheitswesen hat dies durch Bescheid festzustellen.“
* **§ 22 Abs 3 und 4 AMG:** „Die Abs. 1 und 2 gelten nicht für Zulassungen für Zwecke gemäß § 9a Abs. 4.“ „Die in Abs. 1 genannte Frist beginnt in
  Fällen, in denen das tatsächliche In-Verkehr-Bringen nur auf Grund eines entgegenstehenden Patentrechts nicht möglich ist, erst mit dem Wegfall
  dieses Hinderungsgrundes zu laufen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (VwGH, `ris.py judikatur`): „AMG §7“ (2 Treffer), „AMG §18“ (2), „AMG §22“ (9), „AMG §10c“ (0); die Treffer zu § 22 gelten der früheren
Fassung (damals Versagungsgründe, nicht das Erlöschen) und werden nicht verwendet.
* **VwGH 2008/04/0104, 14. 4. 2011** (ECLI:AT:VWGH:2011:2008040104.X02), zu § 7 Abs 1 Z 1: „Daher ersetzt die Zulassung nach der genannten Verordnung die
  nationale Zulassung der Arzneispezialität.“ Das Modell führt die zentrale Zulassung als eigenen Grund (`Grund.zentralZugelassen`).
Zu den Fristen (§§ 20, 22) wurde keine Entscheidung gefunden, die die Fristrechnung betrifft. Zu § 18 gibt es nur eine Analogie: **VwGH Fr 2025/20/0024, 8. 1. 2026** (ECLI:AT:VWGH:2026:FR2025200024.F03, Rechtssatz): „Bei der Berechnung, ob die einem Verwaltungsgericht für die Entscheidung zur Verfügung stehende Frist abgelaufen ist, ist im Anwendungsbereich des VwGVG aufgrund des § 17 VwGVG, sofern gesetzlich nicht anderes bestimmt ist, auf § 32 und § 33 AVG abzustellen“. Das betrifft die Entscheidungsfrist eines Verwaltungsgerichts, nicht die des Bundesamts; die Übertragung auf § 18 AMG ist eine Analogie (Lesart).

## Annahmen (Lesart)

* **Fristrechnung bei § 18 (Entscheidungsfrist):** § 18 AMG ordnet keine Fristenregel an. Das Modell wendet auf die Entscheidungsfrist des Bundesamts im
  Verfahren nach dem AVG die §§ 32 und 33 AVG an (Monatsfrist am gleichen Tag des Zielmonats, bei freiem Tag der nächste andere Tag;
  Beispielkalender `AVG.Fristen.kalender2026`). Die Hemmung nach Abs 2 verlängert den rechnerischen Endtag um die gehemmten Tage (Lesart; der
  Wortlaut „hemmen“ nennt keine Rechenregel).
* **Gültigkeit (§ 20) und Erlöschen (§ 22):** Das Gesetz sagt nicht, auf welchen Tag „fünf Jahre“ und „drei Jahre“ enden. Das Modell nimmt den
  Jahrestag der Rechtskraft (§ 902 Abs 2 ABGB sinngemäß, `Grundlagen.Datum.plusJahre`) als letzten Tag, ohne Verschiebung bei einem freien Tag, weil
  es sich nicht um eine Verfahrensfrist handelt (Lesart, keine Rechtsprechung dazu gefunden). Das Erlöschen nach § 22 tritt mit Ablauf der Frist
  ein; der Bescheid „stellt dies fest“ (deklarativ, wörtlich „festzustellen“).
* **Verlängerungsantrag (§ 20 Abs 2):** „neun Monate vor Ablauf von fünf Jahren“ ist als Datum die Rückrechnung vom Ende der Fünfjahresfrist um neun
  Monate (`monateVor`, fehlt der Tag, der letzte Tag des Monats). Der späteste Antragstag zählt mit. Der Antrag gehört zu einem Verwaltungsverfahren; ob ein freier Tag (Samstag, Sonntag, Feiertag) als spätester Tag nach § 33 Abs 2 AVG zum nächsten Werktag verschiebt, ist
  offen (eine Rückwärtsfrist; keine Rechtsprechung gefunden). Das Modell verschiebt nicht und ist hier strenger, als es das Gesetz vielleicht verlangt (Lesart); das widerspricht der Verschiebung bei § 18 nicht, weil dort eine Vorwärtsfrist des Bundesamts gerechnet wird.
* **Registrierte Spezialitäten (§ 11 Abs 2, § 12 Abs 1):** Eine registrierte homöopathische oder traditionelle pflanzliche Arzneispezialität darf im Inland abgegeben werden, ohne zugelassen zu sein; das Modell führt das als eigenen Grund (`Grund.registrierung`, Feld `registriert`). Die Registrierung apothekeneigener Spezialitäten (§ 11a) hat keine eigene
  Abgabeklausel im Text und ist nicht gesondert modelliert; der Aufrufer setzt `registriert`, wenn die Voraussetzungen des § 11 oder § 12 erfüllt sind.
* **§ 22 Abs 1:** Der Wortlaut „eine zugelassene oder registrierte traditionelle pflanzliche oder apothekeneigene Arzneispezialität“ wird so gelesen,
  dass zugelassene, registrierte traditionelle pflanzliche und registrierte apothekeneigene Arzneispezialitäten erfasst sind; registrierte
  homöopathische Arzneispezialitäten nennt der Absatz nicht (`Art.homoeopathisch`, Ergebnis `nichtErfasst`).

## Befunde

* **Ohne Grund keine Abgabe (`ohne_grund_verboten`):** Fehlt jeder Grund des § 7, ist die Abgabe oder das Bereithalten im Inland verboten; jeder
  einzelne Grund genügt (`zulassung_genuegt`, `zentrale_zulassung_genuegt`).
* **Apothekenherstellung nie bei Rezeptpflicht (`apothekenherstellung_nie_bei_rezeptpflicht`):** Die Ausnahme des Abs 2 greift bei den fünf Gründen des
  Abs 12 nie, etwa nicht bei einer Injektion oder einer rezeptpflichtigen Arzneispezialität.
* **Parallelimport nur mit Genehmigung oder Meldung (`parallelimport_stets_genehmigung_oder_meldung`):** Erfüllt ein Produkt die drei Voraussetzungen des
  § 10c Abs 1, braucht es immer eine Genehmigung; bei zentral zugelassenen Arzneispezialitäten tritt die Meldung nach Abs 4 an ihre Stelle.
* **Sätze, die nur die Definition entfalten**, sind in den Docstrings als „ausgewiesen“ gekennzeichnet (`ohne_grund_verboten`, `zulassung_genuegt`, `zentrale_zulassung_genuegt`, `apothekenherstellung_nie_bei_rezeptpflicht`, `ohne_antrag_abgelaufen`, `erloeschen_nur_bei_nichtvermarktung`); mehr als die Definition zeigen `parallelimport_stets_genehmigung_oder_meldung`, `fristende_hemmung_mono` und die Beispiele.
* **Hemmung kürzt nie (`fristende_hemmung_mono`):** Mehr gehemmte Tage führen nie zu einem früheren Ende der Entscheidungsfrist.
* **Antragsfenster (`verlaengerung_fenster_beispiel`):** Bei Rechtskraft am 15. März 2025 läuft die Fünfjahresgültigkeit bis 15. März 2030; der Antrag
  auf Verlängerung ist vom 15. März 2029 bis 15. Juni 2029 möglich.
* **Erlöschen nie vor Ablauf der drei Jahre (`erloeschen_nur_bei_nichtvermarktung`):** Das Modell rechnet ab dem Tag `fristbeginn`, an dem die Nichtvermarktung begann (Rechtskraft, Marktaustritt oder Wegfall des Patenthindernisses nach Abs 4); vor Ablauf von drei Jahren ab diesem Tag erlischt nichts. Ob die Spezialität in der Zeit
  tatsächlich nicht in Verkehr war, legt der Aufrufer mit der Wahl von `fristbeginn` fest; das Modell prüft es nicht.

## Nicht modelliert

* Der Arzneimittelbegriff (§ 1) und die Frage, ob eine Spezialität „Arzneispezialität“ ist (Parameter), die Zulassungsvoraussetzungen und Versagungsgründe, die
  Registrierung homöopathischer, pflanzlicher und apothekeneigener Spezialitäten im Einzelnen, die Zulassungsunterlagen (§ 9a), Auflagen (§ 18 Abs 3 bis 5), die
  Gebühren (§ 79), das Unionsrecht der zentralen Zulassung und des Parallelimports im Einzelnen, Abs 4 bis 11 des § 7 (Arzneimittel für neuartige Therapien, lebende Tiere, Blut, neuverblisterte Arzneimittel und radioaktive Arzneispezialitäten gelten nicht als zulassungspflichtige Arzneispezialitäten; das Modell setzt voraus, dass der
  Aufrufer solche Fälle nicht mit „kein Grund“ zum Verbot einstuft), die Änderung des Verlängerungszeitraums (§ 20 Abs 3), die Ausnahmen vom Erlöschen aus Gründen des Gesundheitsschutzes (§ 22 Abs 2: das Bundesamt „kann“ sie vorsehen; `erloschen` kennt sie nicht, das Ergebnis `erloschen` gilt vorbehaltlich einer solchen Ausnahme).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AMG.Zulassung

open AustrianLawLean.AVG.Fristen (Tag Kalender verschiebe maxVerschiebung tagNr kalender2026)
open AustrianLawLean.Grundlagen (Datum)

/-! ## § 7: Zulassungspflicht -/

/-- Der Grund, auf dem eine Arzneispezialität im Inland abgegeben oder bereitgehalten werden darf (§ 7 AMG). -/
inductive Grund where
  /-- Zulassung durch das Bundesamt für Sicherheit im Gesundheitswesen (§ 7 Abs 1, Einleitungssatz). -/
  | zulassung
  /-- Zentral zugelassen nach der Verordnung (EG) Nr. 726/2004 und verwandten Verordnungen (§ 7 Abs 1 Z 1). -/
  | zentralZugelassen
  /-- Verbringen oder Einfuhr nach dem Arzneiwareneinfuhrgesetz 2010 (§ 7 Abs 1 Z 2). -/
  | einfuhrNachAWEG
  /-- Herstellung in der Apotheke nach Arzneibuch-Monographie, Abgabe in dieser Apotheke (§ 7 Abs 2). -/
  | apothekenherstellung
  /-- Hausrezeptur einer Apotheke auf Grund der Herstellungsanweisung eines Arztes (§ 7 Abs 3). -/
  | arztRezeptur
  /-- Registrierte homöopathische oder traditionelle pflanzliche Arzneispezialität (§ 11 Abs 2, § 12 Abs 1). -/
  | registrierung
  deriving DecidableEq, Repr

/-- Ergebnis der Zulassungsprüfung: ein Grund oder das Verbot. Ein fehlender Grund ist ein eigenes Ergebnis, nie „erlaubt“. -/
inductive Zulassungsergebnis where
  /-- Die Abgabe ist aus dem genannten Grund nicht an die Zulassung gebunden oder zugelassen. -/
  | erlaubt (grund : Grund)
  /-- Kein Grund des § 7: Abgeben und Bereithalten im Inland ist verboten (Strafe nach `AMG.Strafen`, § 84 Abs 1 Z 5). -/
  | verbotenOhneZulassung
  deriving DecidableEq, Repr

/-- Sachverhalt zur Frage, ob eine Arzneispezialität im Inland abgegeben werden darf. Alle Felder sind Tatsachen oder rechtliche
    Einstufungen des Aufrufers; kein Feld ist vorbelegt, das etwas erlaubt. -/
structure Spezialitaet where
  /-- Vom Bundesamt für Sicherheit im Gesundheitswesen zugelassen (§ 7 Abs 1). -/
  zugelassen : Bool := false
  /-- Zentral zugelassen (§ 7 Abs 1 Z 1). -/
  zentralZugelassen : Bool := false
  /-- Verbringen oder Einfuhr nach dem Arzneiwareneinfuhrgesetz 2010 (§ 7 Abs 1 Z 2). -/
  einfuhrNachAWEG : Bool := false
  /-- Entspricht einer Monographie des Arzneibuches (§ 7 Abs 2). -/
  monographie : Bool := false
  /-- In einer Apotheke hergestellt (§ 7 Abs 2). -/
  inApothekeHergestellt : Bool := false
  /-- Zur unmittelbaren Abgabe an den Verbraucher in der herstellenden Apotheke bestimmt (§ 7 Abs 2). -/
  direktAnVerbraucher : Bool := false
  /-- Abs 12 Z 1: Arzneispezialität im Sinne des § 26 (Chargenfreigabe). -/
  chargenfreigabe : Bool := false
  /-- Abs 12 Z 2: zur Injektion. -/
  injektion : Bool := false
  /-- Abs 12 Z 3: sterile, pyrogenfreie Spülflüssigkeit. -/
  spuelfluessigkeit : Bool := false
  /-- Abs 12 Z 4: radioaktiv. -/
  radioaktiv : Bool := false
  /-- Abs 12 Z 5: rezeptpflichtig nach § 2 Abs 1 RezeptPG oder nach suchtgiftrechtlichen Bestimmungen. -/
  rezeptpflichtig : Bool := false
  /-- Abs 3: Hausrezeptur auf Grund der Herstellungsanweisung eines Arztes oder Zahnarztes, wegen vorhersehbar wiederkehrenden Bedarfs bereitgehalten. -/
  arztRezeptur : Bool := false
  /-- Beim Bundesamt angemeldet und registriert als homöopathische (§ 11 Abs 2) oder traditionelle pflanzliche (§ 12 Abs 1) Arzneispezialität. -/
  registriert : Bool := false

/-- Abs 12: Einer der fünf Fälle, in denen Abs 2 nicht gilt. -/
def ausschlussAbs12 (s : Spezialitaet) : Bool :=
  s.chargenfreigabe || s.injektion || s.spuelfluessigkeit || s.radioaktiv || s.rezeptpflichtig

/-- § 7 Abs 2 in Verbindung mit Abs 12: Die Apothekenherstellung unterliegt nicht der Zulassung, wenn alle drei Merkmale des Abs 2 vorliegen und
    keiner der Ausschlüsse des Abs 12 zutrifft. -/
def apothekenherstellungGreift (s : Spezialitaet) : Bool :=
  s.monographie && s.inApothekeHergestellt && s.direktAnVerbraucher && !ausschlussAbs12 s

/-- § 7 Abs 1 bis 3 und 12: Darf die Arzneispezialität im Inland abgegeben oder bereitgehalten werden, und aus welchem Grund? Die Reihenfolge der Gründe ist
    nur die der Prüfung (der Wortlaut ordnet keine Rangfolge an). -/
def pruefeZulassung (s : Spezialitaet) : Zulassungsergebnis :=
  if s.zugelassen then .erlaubt .zulassung
  else if s.zentralZugelassen then .erlaubt .zentralZugelassen
  else if s.einfuhrNachAWEG then .erlaubt .einfuhrNachAWEG
  else if apothekenherstellungGreift s then .erlaubt .apothekenherstellung
  else if s.arztRezeptur then .erlaubt .arztRezeptur
  else if s.registriert then .erlaubt .registrierung
  else .verbotenOhneZulassung

/-- Befund: Ohne jeden Grund ist die Abgabe verboten (der Normalfall einer Spezialität ohne Zulassung). (ausgewiesen: entfaltet die Definition) -/
theorem ohne_grund_verboten : pruefeZulassung {} = .verbotenOhneZulassung := by
  decide

/-- Befund: Die Zulassung genügt, was immer sonst zutrifft. (ausgewiesen: entfaltet die Definition) -/
theorem zulassung_genuegt (s : Spezialitaet) (h : s.zugelassen = true) :
    pruefeZulassung s = .erlaubt .zulassung := by
  simp [pruefeZulassung, h]

/-- Befund: Die zentrale Zulassung ersetzt die nationale (VwGH 2008/04/0104, ECLI:AT:VWGH:2011:2008040104.X02). (ausgewiesen: entfaltet die Definition) -/
theorem zentrale_zulassung_genuegt (s : Spezialitaet) (h : s.zentralZugelassen = true) :
    pruefeZulassung { s with zugelassen := false } = .erlaubt .zentralZugelassen := by
  simp [pruefeZulassung, h]

/-- Befund: Die Apothekenherstellung (Abs 2) greift bei keinem der fünf Fälle des Abs 12 (etwa Injektion oder Rezeptpflicht). (ausgewiesen: entfaltet die Definition) -/
theorem apothekenherstellung_nie_bei_rezeptpflicht (s : Spezialitaet) (h : ausschlussAbs12 s = true) :
    apothekenherstellungGreift s = false := by
  simp [apothekenherstellungGreift, h]

/-- Beispiele: Jeder Ausgang der Entscheidungsfunktion wird erreicht. Eine Salbe nach Monographie, in der Apotheke hergestellt und dort abgegeben, braucht keine
    Zulassung; als Injektion greift Abs 2 nicht; ohne Grund ist die Abgabe verboten; zentral zugelassen, zugelassen, Einfuhr nach dem Arzneiwareneinfuhrgesetz, Hausrezeptur und Registrierung sind eigene Gründe. -/
theorem zulassung_beispiele :
    pruefeZulassung { monographie := true, inApothekeHergestellt := true, direktAnVerbraucher := true } = .erlaubt .apothekenherstellung ∧
    pruefeZulassung { monographie := true, inApothekeHergestellt := true, direktAnVerbraucher := true, injektion := true } =
      .verbotenOhneZulassung ∧
    pruefeZulassung { zugelassen := true } = .erlaubt .zulassung ∧
    pruefeZulassung { zentralZugelassen := true } = .erlaubt .zentralZugelassen ∧
    pruefeZulassung { einfuhrNachAWEG := true } = .erlaubt .einfuhrNachAWEG ∧
    pruefeZulassung { arztRezeptur := true } = .erlaubt .arztRezeptur ∧
    pruefeZulassung { registriert := true } = .erlaubt .registrierung ∧
    pruefeZulassung {} = .verbotenOhneZulassung := by
  decide

/-! ## § 10c: Parallelimport -/

/-- Was ein Parallelimport braucht (§ 10c Abs 1 und 4 AMG). -/
inductive Parallelimport where
  /-- Genehmigung des Bundesamts für den Vertrieb im Parallelimport (§ 10c Abs 1). -/
  | genehmigungNoetig
  /-- Meldung an die Agentur und das Bundesamt statt Genehmigung, bei zentral zugelassenen Arzneispezialitäten (§ 10c Abs 4). -/
  | meldungNoetig
  /-- Die Voraussetzungen des § 10c Abs 1 Z 1 bis 3 (bzw. Abs 4) liegen nicht vor: kein Parallelimport im Sinn der Bestimmung. -/
  | keinParallelimport
  deriving DecidableEq, Repr

/-- Sachverhalt eines möglichen Parallelimports. -/
structure ParallelimportFall where
  /-- Z 1: entspricht einer in Österreich zugelassenen oder registrierten Arzneispezialität (Bezugszulassung). -/
  entsprichtBezugszulassung : Bool
  /-- Z 2: wird aus einer anderen Vertragspartei des EWR eingeführt. -/
  ausEWR : Bool
  /-- Z 3: Die Beurteilung von Sicherheit und Wirksamkeit kann ohne jedes Risiko für den Schutz der Gesundheit verwendet werden. -/
  ohneGesundheitsrisiko : Bool
  /-- Abs 4: Die Bezugszulassung ist eine zentrale Zulassung nach der Verordnung (EG) Nr. 726/2004. -/
  zentralZugelassen : Bool

/-- § 10c Abs 1 und 4: Genehmigung (Abs 1), Meldung (Abs 4) oder kein Parallelimport. -/
def parallelimport (f : ParallelimportFall) : Parallelimport :=
  if f.ausEWR && f.ohneGesundheitsrisiko then
    if f.zentralZugelassen then .meldungNoetig
    else if f.entsprichtBezugszulassung then .genehmigungNoetig
    else .keinParallelimport
  else .keinParallelimport

/-- Befund: Erfüllt ein Produkt die Voraussetzungen, braucht es entweder eine Genehmigung oder eine Meldung, nie nichts. -/
theorem parallelimport_stets_genehmigung_oder_meldung (f : ParallelimportFall)
    (h1 : f.ausEWR = true) (h2 : f.ohneGesundheitsrisiko = true)
    (h3 : f.entsprichtBezugszulassung = true ∨ f.zentralZugelassen = true) :
    parallelimport f = .genehmigungNoetig ∨ parallelimport f = .meldungNoetig := by
  cases hz : f.zentralZugelassen <;> simp [parallelimport, h1, h2, hz] <;> simp_all

/-- Beispiele: Alle drei Ausgänge. -/
theorem parallelimport_beispiele :
    parallelimport ⟨true, true, true, false⟩ = .genehmigungNoetig ∧
    parallelimport ⟨true, true, true, true⟩ = .meldungNoetig ∧
    parallelimport ⟨true, false, true, false⟩ = .keinParallelimport ∧
    parallelimport ⟨true, true, false, false⟩ = .keinParallelimport := by
  decide

/-! ## § 18: Entscheidungsfrist des Bundesamts -/

/-- Welche Frist des § 18 Abs 1 gilt. -/
inductive Antragsart where
  /-- Z 1: Antrag auf Zulassung bzw. Anmeldung zur Registrierung: sieben Monate. -/
  | zulassungOderRegistrierung
  /-- Z 2: Antrag auf Genehmigung für den Vertrieb im Parallelimport: 45 Tage. -/
  | parallelimport
  deriving DecidableEq, Repr

/-- Der rechnerische Endtag der Entscheidungsfrist (§ 18 Abs 1) mit Hemmung (Abs 2): Einlangen plus sieben Monate (§ 32 Abs 2 AVG) bzw. plus 45 Tage (§ 32 Abs 1 AVG), dazu
    die gehemmten Tage (Lesart, siehe Dateikopf). Ohne Verschiebung bei freien Tagen. -/
def fristRohEnde (art : Antragsart) (einlangen : Datum) (gehemmteTage : Nat) : Tag :=
  match art with
  | .zulassungOderRegistrierung => (Datum.plusMonate einlangen 7).toTag + gehemmteTage
  | .parallelimport => einlangen.toTag + 45 + gehemmteTage

/-- Das Ende der Entscheidungsfrist des § 18 Abs 1 AMG: der rechnerische Endtag, bei einem freien Tag der nächste andere Tag (§ 33 Abs 2 AVG, Parameter `k`). -/
def fristEnde (k : Kalender) (art : Antragsart) (einlangen : Datum) (gehemmteTage : Nat) : Tag :=
  verschiebe k maxVerschiebung (fristRohEnde art einlangen gehemmteTage)

/-- Befund: Mehr gehemmte Tage führen nie zu einem früheren Ende der Entscheidungsfrist. -/
theorem fristende_hemmung_mono (k : Kalender) (art : Antragsart) (einlangen : Datum) {a b : Nat} (h : a ≤ b) :
    fristEnde k art einlangen a ≤ fristEnde k art einlangen b := by
  unfold fristEnde
  have hroh : fristRohEnde art einlangen a ≤ fristRohEnde art einlangen b := by
    cases art
    · show (Datum.plusMonate einlangen 7).toTag + a ≤ (Datum.plusMonate einlangen 7).toTag + b
      omega
    · show einlangen.toTag + 45 + a ≤ einlangen.toTag + 45 + b
      omega
  exact AustrianLawLean.BAO.Fristen.verschiebe_mono k maxVerschiebung _ _ hroh

/-- Beispiele (Beispielkalender 2026 und 2027): Ein Antrag auf Zulassung, der am 15. März 2026 einlangt, hat die Frist bis 15. Oktober 2026 (ein Donnerstag); ein Antrag auf
    Parallelimport vom 2. Dezember 2026 hat 45 Tage bis 16. Jänner 2027 (ein Samstag), also bis Montag, 18. Jänner 2027. Mit zehn gehemmten Tagen verschiebt sich
    das Ende der Zulassungsfrist auf 25. Oktober 2026 (ein Sonntag), also Montag, 26. Oktober (Nationalfeiertag), also Dienstag, 27. Oktober 2026. -/
theorem fristende_beispiele :
    fristEnde kalender2026 .zulassungOderRegistrierung ⟨2026, 3, 15⟩ 0 = tagNr 2026 10 15 ∧
    fristEnde kalender2026 .parallelimport ⟨2026, 12, 2⟩ 0 = tagNr 2027 1 18 ∧
    fristEnde kalender2026 .zulassungOderRegistrierung ⟨2026, 3, 15⟩ 10 = tagNr 2026 10 27 := by
  decide

/-! ## § 20: Gültigkeit und Verlängerung -/

/-- Das Datum `n` Monate vor `d`; fehlt der Tag im Zielmonat, der letzte Tag des Monats (Gegenstück zu `Grundlagen.Datum.plusMonate`). -/
def monateVor (d : Datum) (n : Nat) : Datum :=
  let gm := d.jahr * 12 + (d.monat - 1) - n
  let j := gm / 12
  let m := gm % 12 + 1
  ⟨j, m, min d.tag (Datum.tageImMonat j m)⟩

/-- Letzter Tag der Gültigkeit der Zulassung bzw. Registrierung: fünf Jahre nach Rechtskraft des Bescheides (§ 20 Abs 1; Jahrestag, Lesart). -/
def gueltigBis (rechtskraft : Datum) : Datum := Datum.plusJahre rechtskraft 5

/-- Frühester Tag für den Verlängerungsantrag: vier Jahre nach Rechtskraft (§ 20 Abs 2). -/
def fruehesterAntrag (rechtskraft : Datum) : Datum := Datum.plusJahre rechtskraft 4

/-- Spätester Tag für den Verlängerungsantrag: neun Monate vor Ablauf der fünf Jahre (§ 20 Abs 2). -/
def spaetesterAntrag (rechtskraft : Datum) : Datum := monateVor (gueltigBis rechtskraft) 9

/-- Liegt der Antragstag im Fenster des § 20 Abs 2 (frühestens vier Jahre nach Rechtskraft, spätestens neun Monate vor Ablauf der fünf Jahre)? -/
def antragImFenster (rechtskraft antrag : Datum) : Bool :=
  Datum.le (fruehesterAntrag rechtskraft) antrag && Datum.le antrag (spaetesterAntrag rechtskraft)

/-- Gültigkeit einer Zulassung bzw. Registrierung an einem Tag. -/
inductive Gueltigkeit where
  /-- Innerhalb der ersten fünf Jahre (§ 20 Abs 1). -/
  | gueltig
  /-- Nach fünf Jahren, aber bis zur Entscheidung über die Verlängerung weiter gültig, weil die konsolidierte Fassung rechtzeitig und vollständig vorgelegt wurde (§ 20 Abs 2). -/
  | gueltigBisEntscheidung
  /-- Nach Verlängerung ohne zeitliche Begrenzung (§ 20 Abs 4). -/
  | unbefristet
  /-- Abgelaufen. -/
  | abgelaufen
  deriving DecidableEq, Repr

/-- Gültigkeit am Tag `heute`. `verlaengert`: Das Bundesamt hat nach Abs 2 verlängert; `weitereBefristung`: Befristung von fünf Jahren aus Gründen der Pharmakovigilanz (Abs 4)
    ab dem Ende der ersten Frist; `antragRechtzeitigVollstaendig`: Der Antrag mit konsolidierter Fassung kam rechtzeitig und vollständig, die Entscheidung steht aus. -/
def gueltigkeit (rechtskraft heute : Datum) (verlaengert weitereBefristung antragRechtzeitigVollstaendig : Bool) : Gueltigkeit :=
  if Datum.le heute (gueltigBis rechtskraft) then .gueltig
  else if verlaengert then
    if weitereBefristung then
      (if Datum.le heute (Datum.plusJahre (gueltigBis rechtskraft) 5) then .gueltig else .abgelaufen)
    else .unbefristet
  else if antragRechtzeitigVollstaendig then .gueltigBisEntscheidung
  else .abgelaufen

/-- Befund: Ohne Verlängerung und ohne rechtzeitigen und vollständigen Antrag mit konsolidierter Fassung ist die Zulassung nach Ablauf der fünf Jahre abgelaufen; ob ein Antrag „rechtzeitig und vollständig“ ist, bestimmt der Aufrufer (Parameter, keine Verbindung zu `antragImFenster`). (ausgewiesen: entfaltet die Definition) -/
theorem ohne_antrag_abgelaufen (rechtskraft heute : Datum) (h : Datum.le heute (gueltigBis rechtskraft) = false) :
    gueltigkeit rechtskraft heute false false false = .abgelaufen := by
  simp [gueltigkeit, h]

/-- Beispiel: Rechtskraft am 15. März 2025. Gültig bis 15. März 2030; der Antrag ist vom 15. März 2029 bis 15. Juni 2029 möglich (neun Monate vor 15. März 2030 ist der 15. Juni 2029). Am 1. April 2030
    ohne Antrag ist die Zulassung abgelaufen, mit rechtzeitigem Antrag gültig bis zur Entscheidung, nach Verlängerung unbefristet, mit weiterer Befristung bis 15. März 2035. -/
theorem verlaengerung_fenster_beispiel :
    gueltigBis ⟨2025, 3, 15⟩ = ⟨2030, 3, 15⟩ ∧
    fruehesterAntrag ⟨2025, 3, 15⟩ = ⟨2029, 3, 15⟩ ∧
    spaetesterAntrag ⟨2025, 3, 15⟩ = ⟨2029, 6, 15⟩ ∧
    antragImFenster ⟨2025, 3, 15⟩ ⟨2029, 6, 15⟩ = true ∧
    antragImFenster ⟨2025, 3, 15⟩ ⟨2029, 6, 16⟩ = false ∧
    antragImFenster ⟨2025, 3, 15⟩ ⟨2029, 3, 14⟩ = false ∧
    gueltigkeit ⟨2025, 3, 15⟩ ⟨2030, 3, 15⟩ false false false = .gueltig ∧
    gueltigkeit ⟨2025, 3, 15⟩ ⟨2030, 4, 1⟩ false false false = .abgelaufen ∧
    gueltigkeit ⟨2025, 3, 15⟩ ⟨2030, 4, 1⟩ false false true = .gueltigBisEntscheidung ∧
    gueltigkeit ⟨2025, 3, 15⟩ ⟨2030, 4, 1⟩ true false true = .unbefristet ∧
    gueltigkeit ⟨2025, 3, 15⟩ ⟨2036, 1, 1⟩ true true true = .abgelaufen ∧
    gueltigkeit ⟨2025, 3, 15⟩ ⟨2034, 1, 1⟩ true true true = .gueltig := by
  decide

/-- Beispiel: Fehlt der Tag im Zielmonat, gilt der letzte Tag des Monats: Rechtskraft am 29. Februar 2024; das Ende der Fünfjahresfrist ist der 28. Februar 2029, neun Monate davor der 28. Mai 2028. -/
theorem fenster_klemmt :
    gueltigBis ⟨2024, 2, 29⟩ = ⟨2029, 2, 28⟩ ∧ spaetesterAntrag ⟨2024, 2, 29⟩ = ⟨2028, 5, 28⟩ ∧
    monateVor ⟨2025, 3, 31⟩ 1 = ⟨2025, 2, 28⟩ := by
  decide

/-! ## § 22: Erlöschen mangels Inverkehrbringen -/

/-- Die Art der Zulassung bzw. Registrierung für § 22 Abs 1. -/
inductive Art where
  /-- Zugelassene Arzneispezialität (§ 7). -/
  | zugelassen
  /-- Registrierte traditionelle pflanzliche Arzneispezialität (§ 12). -/
  | traditionellPflanzlich
  /-- Registrierte apothekeneigene Arzneispezialität (§ 11a). -/
  | apothekeneigen
  /-- Registrierte homöopathische Arzneispezialität (§ 11): vom Wortlaut des Abs 1 nicht genannt. -/
  | homoeopathisch
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 22 Abs 1. -/
inductive Erloeschen where
  /-- Die Zulassung bzw. Registrierung ist erloschen (das Bundesamt stellt dies durch Bescheid fest). -/
  | erloschen
  /-- Nicht erloschen. -/
  | nichtErloschen
  /-- Der Absatz nennt diese Art nicht: § 22 Abs 1 ordnet kein Erlöschen an (kein Schluss auf „nicht erloschen“ im Ganzen, nur: nicht aus dieser Regel). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 22 Abs 1, 3 und 4: Erlischt die Zulassung bzw. Registrierung am Tag `heute`?
    * `nieInVerkehr`: Die Arzneispezialität wurde nach Rechtskraft nie in Verkehr gebracht; dann zählt die Frist ab `fristbeginn` (Rechtskraft, nach Abs 4 erst mit Wegfall eines Patenthindernisses).
    * Sonst zählt die Zeit ab dem Tag, an dem sie zuletzt auf dem Markt war (`fristbeginn` = Tag des Marktaustritts).
    * `zweckNachParagraph9a4`: Zulassung für Zwecke gemäß § 9a Abs 4 (Abs 3: Abs 1 und 2 gelten nicht). -/
def erloschen (art : Art) (zweckNachParagraph9a4 : Bool) (fristbeginn heute : Datum) : Erloeschen :=
  if art = .homoeopathisch then .nichtErfasst
  else if zweckNachParagraph9a4 then .nichtErloschen
  else if Datum.lt (Datum.plusJahre fristbeginn 3) heute then .erloschen
  else .nichtErloschen

/-- Befund: Vor Ablauf von drei Jahren ab `fristbeginn` (Rechtskraft, Marktaustritt oder Wegfall eines Patenthindernisses nach Abs 4) erlischt die Zulassung nie; ob die Spezialität in der Zeit in Verkehr war, legt der Aufrufer mit `fristbeginn` fest. (ausgewiesen: entfaltet die Definition) -/
theorem erloeschen_nur_bei_nichtvermarktung (art : Art) (fb heute : Datum) (h : Datum.lt (Datum.plusJahre fb 3) heute = false) :
    erloschen art false fb heute ≠ .erloschen := by
  simp [erloschen, h]
  split <;> simp

/-- Beispiele: Rechtskraft am 1. Februar 2024, nie in Verkehr: Die drei Jahre enden mit Ablauf des 1. Februar 2027; am 1. Februar 2027 ist die Zulassung noch nicht erloschen, am 2. Februar 2027 erloschen.
    Eine registrierte homöopathische Spezialität nennt der Absatz nicht. Eine Zulassung für Zwecke nach § 9a Abs 4 erlischt nicht. -/
theorem erloeschen_beispiele :
    erloschen .zugelassen false ⟨2024, 2, 1⟩ ⟨2027, 2, 1⟩ = .nichtErloschen ∧
    erloschen .zugelassen false ⟨2024, 2, 1⟩ ⟨2027, 2, 2⟩ = .erloschen ∧
    erloschen .apothekeneigen false ⟨2024, 2, 1⟩ ⟨2028, 1, 1⟩ = .erloschen ∧
    erloschen .homoeopathisch false ⟨2024, 2, 1⟩ ⟨2030, 1, 1⟩ = .nichtErfasst ∧
    erloschen .zugelassen true ⟨2024, 2, 1⟩ ⟨2030, 1, 1⟩ = .nichtErloschen := by
  decide

end AustrianLawLean.AMG.Zulassung

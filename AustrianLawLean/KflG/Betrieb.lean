import AustrianLawLean.GelverkG.Strafen

/-!
# Kraftfahrlinien: Betrieb, Beförderungspflicht, Tarifpflicht, Betriebsführung, Beförderungspreise, Strafen (§§ 20, 22, 31, 47 KflG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Kraftfahrliniengesetz (KflG), Gesetzesnummer 20000098: § 20 (`NOR40170312`, ab 28. Mai 2015), § 22 (`NOR40074078`, ab 14. Jänner 2006), § 31 (`NOR40074084`,
ab 14. Jänner 2006), § 47 (`NOR40270600`, ab 24. Oktober 2025). Eine Abfrage mit Datum 1. Jänner 2027 und 1. Jänner 2030 liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.
Anschluss: Die Konzession selbst steht in `KflG.Konzession`; die Strafrahmen übernehmen die Typen aus `GelverkG.Strafen`.

Zitate:
* **§ 20 Abs 1 Z 1 KflG** (Betriebspflicht): „Die Berechtigung verpflichtet deren Inhaber: 1. die Kraftfahrlinie während der gesamten Berechtigungsdauer gemäß […] f) den Vorschreibungen der Berechtigung und dem
  Fahrplan entsprechend ununterbrochen zu betreiben (Betriebspflicht);“
* **§ 20 Abs 1 Z 2 KflG** (Beförderungspflicht): „2. soweit seine für den regelmäßigen Betrieb erforderlichen Beförderungsmittel ausreichen und nicht Umstände, die er nicht abwenden konnte und denen er auch nicht abzuhelfen vermag,
  die Beförderung unmöglich machen, alle Fahrgäste und deren Gepäck den Beförderungsbedingungen entsprechend zu befördern (Beförderungspflicht);“
* **§ 20 Abs 1 Z 3 und 4 KflG** (Tarifpflicht): „3. die Beförderungspreise und die Beförderungsbedingungen in gleicher Weise gegenüber allen Benützern seiner Kraftfahrlinie zur Anwendung zu bringen; vom Berechtigungsinhaber
  gewährte Begünstigungen, die nicht unter den gleichen Bedingungen jedermann zugute kommen, sind unzulässig“ „4. die Besonderen Beförderungspreise und die Besonderen Beförderungsbedingungen einschließlich allfälliger vom
  Berechtigungsinhaber gewährte Begünstigungen nach Z 3 zeitgerecht der Aufsichtsbehörde zur Genehmigung vorzulegen“
* **§ 22 Abs 2 KflG:** „Die Übertragung der Führung des Betriebes einer Kraftfahrlinie an einen anderen Personenkraftverkehrsunternehmer ist über Antrag des Konzessionsinhabers nur mit Genehmigung der Aufsichtsbehörde zulässig.
  Die Genehmigung ist zu verweigern, wenn der in Aussicht genommene Betriebsführer den in § 7 Abs. 1 Z 1 und 2 angeführten Voraussetzungen nicht entspricht, oder wenn der Konzessionsinhaber bereits für ein Drittel der ihm
  konzessionierten Kraftfahrlinien die Führung des Betriebes übertragen hat oder zur Gänze im Auftragsverkehr führen läßt.“
* **§ 22 Abs 3 KflG:** „Die Durchführung von Fahrten im Auftrag des Konzessionsinhabers bedarf der Genehmigung der Konzessionsbehörde, wenn sie alle Kurse betrifft. Umfaßt die Beauftragung nur einzelne Kurse regelmäßig, sind solche
  Fahrten der Aufsichtsbehörde vom Konzessionsinhaber lediglich anzuzeigen.“
* **§ 31 Abs 5 und 6 Satz 1 KflG:** „Werden von Dritten (Zahlern wie beispielsweise privaten Bestellern oder Gebietskörperschaften) Teilbeträge des Beförderungsentgeltes für den Fahrgast bezahlt, so hat der Fahrgast statt des
  Beförderungsentgeltes den um den Förderungsbetrag verminderten Fahrpreis zu bezahlen. Der Konzessionsinhaber hat jedoch jedenfalls den Regelbeförderungspreis zu erhalten.“ „Beabsichtigt der Konzessionsinhaber die Anwendung von
  Beförderungspreisen, die von den in einzelnen Verbundräumen geltenden Beförderungspreisen oder von den Regelbeförderungspreisen abweichen, so hat er diese Beförderungspreise (Besondere Beförderungspreise) vor ihrer Anwendung der
  Aufsichtsbehörde zur Genehmigung vorzulegen.“
* **§ 47 Abs 1 KflG:** „Wer als Berechtigungsinhaber gegen die Bestimmungen des § 20 Abs. 1 und als Verkehrsleiter gegen die Bestimmungen des § 20 Abs. 1a verstößt, begeht eine Verwaltungsübertretung und ist von der
  Bezirksverwaltungsbehörde mit einer Geldstrafe von 726 Euro bis zu 7 267 Euro zu bestrafen.“
* **§ 47 Abs 3 KflG:** „Wer als Fahrzeuglenker gegen die Bestimmungen des § 20 Abs. 2 verstößt, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 726 Euro zu bestrafen.“
* **§ 47 Abs 5 KflG:** „Wer eine Kraftfahrlinie ohne die gemäß § 1 Abs. 3 erforderliche Berechtigung betreibt, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde, im Gebiet einer Gemeinde, für das die
  Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, von der Landespolizeidirektion, mit einer Geldstrafe von 2 180 Euro bis zu 7 267 Euro zu bestrafen.“
* **§ 47 Abs 9 und 10 KflG:** „Wer als selbstständiger Kraftfahrer die Aufzeichnungs- oder Aufbewahrungspflicht gemäß § 61 verletzt, begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe von 72 Euro bis 1 000 Euro, im
  Wiederholungsfall von 145 Euro bis 1 500 Euro zu bestrafen.“ „[…] begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe von 72 Euro bis 1 815 Euro, im Wiederholungsfall von 145 Euro bis 1 815 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KflG 1999 §20" --gericht Vwgh --text` (5 Treffer) und `… §47` (2 Treffer), siehe auch `KflG.Konzession`. Zu § 22 sagt **VwGH 2004/03/0007** (ECLI:AT:VWGH:2008:2004030007.X03): »Dieser Bestimmung kann weder ihrem Wortlaut nach noch aufgrund der Gesetzessystematik entnommen werden, dass der Betriebsführer damit zum Berechtigungsinhaber im Sinne des § 20 KflG würde.« Und (X04): „Der Bestimmung des § 22 Abs 2 letzter Satz KflG, wonach der Betriebsführer der Aufsichtsbehörde "in gleicher Weise wie der Konzessionsinhaber verantwortlich" ist, kann nicht entnommen werden, dass den Konzessionsinhaber die im § 20 KflG normierten "Pflichten des Berechtigungsinhabers" nicht mehr treffen würden.“ Die Rechtssätze betreffen § 47 Abs 1 idF BGBl. I Nr. 77/2002 (»wer gegen die Bestimmungen des § 20 verstößt«); die heutige Fassung nennt den „Berechtigungsinhaber“ ausdrücklich, sodass das Ergebnis
bleibt: Das Modell trifft den Konzessionsinhaber (`strafbarNachAbs1`), den Betriebsführer nicht als Berechtigungsinhaber. Zu § 20 Abs 1 Z 4 hat **VwGH 2004/03/0217** (ECLI:AT:VWGH:2007:2004030217.X02) einen Antrag auf Genehmigung eines
Tarifs als Eventualantrag gelesen; das ist eine Auslegung eines Antrags im Einzelfall und nicht modelliert.

## Annahmen (Lesart)

* **Ein Drittel (§ 22 Abs 2):** „bereits für ein Drittel der ihm konzessionierten Kraftfahrlinien“: Das Modell verweigert die Genehmigung, wenn schon mindestens ein Drittel der Linien übertragen ist (`3 * übertragen ≥ Linien`), die
  neu beantragte Übertragung nicht mitgezählt. Ob sie mitzuzählen ist, sagt der Wortlaut nicht: **Lesart**, nicht entschieden.
* **Regelmäßig (§ 22 Abs 3):** Ob die Beauftragung einzelner Kurse „regelmäßig“ ist, ist eine Wertung: Parameter. Für einzelne, nicht regelmäßige Kurse sagt § 22 Abs 3 nichts (`Auftragsfahrten.nichtGeregelt`).
* **Förderungsbetrag (§ 31 Abs 5):** Übersteigt die Förderung den Regelbeförderungspreis, zahlt der Fahrgast nichts (Null statt negativer Betrag); den Rest trägt der Dritte nicht: Der Konzessionsinhaber erhält nur den
  Regelbeförderungspreis (`min`).
* **Wiederholungsfall (Abs 9, 10):** Wie in `GelverkG.Strafen` als Parameter.

## Befunde

* **Betriebsführer ist nicht Berechtigungsinhaber (`strafbarNachAbs1_beispiele`):** Der Konzessionsinhaber bleibt strafbar, auch wenn er den Betrieb übertragen hat; der Betriebsführer wird nicht nach Abs 1 als Berechtigungsinhaber
  bestraft.
* **Förderung (`unternehmer_erhaelt_regelpreis`):** Fahrgast und Dritter zahlen zusammen den Regelbeförderungspreis; der Konzessionsinhaber erhält ihn immer.
* **Gleiche Strafrahmen für selbstständige Kraftfahrer (`kraftfahrer_wie_gelverkg`):** Die Rahmen des KflG (Abs 9, 10) stimmen mit denen des GelverkG (§ 15 Abs 7, 8) überein.
* **Ohne Berechtigung (`ohne_berechtigung_mindeststrafe`):** Wer eine Kraftfahrlinie ohne Berechtigung betreibt, zahlt mindestens 2 180 Euro, mehr als das Dreifache der Mindeststrafe nach Abs 1 (726 Euro, dreifach 2 178 Euro); die Höchststrafe ist dieselbe.

## Nicht modelliert

* Alle Pflichten des Berechtigungsinhabers außer den genannten (Fahrpläne, Fahrausweise, Dienstanweisung), die Pflichten der Lenker (§ 20 Abs 2) und des Verkehrsleiters (§ 20 Abs 1a), die Verständigung und die vorläufige Sicherheit
  (Abs 6 und 7; sinngemäß wie § 15 Abs 4 und § 15a GelverkG), § 47 Abs 11.
* Haltestellen stehen in `AustrianLawLean.KflG.Haltestellen`, Meldepflichten, § 47 Abs 2, 4 und 8 in `AustrianLawLean.KflG.Pflichten`.
* Der Regelbeförderungspreis und sein Index (§ 31 Abs 3 und 4), Verbundregelbeförderungspreise (Abs 2), die Genehmigung Besonderer Beförderungspreise nach dem Maßstab des Abs 6 Satz 2, Fahrgastrechte, Aufsicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 22, 31, 47 KflG (Betriebs-, Beförderungs- und Tarifpflicht, Betriebsführung, Förderung durch Dritte, Strafrahmen) | `strafbarNachAbs1_beispiele`, `unternehmer_erhaelt_regelpreis`, `kraftfahrer_wie_gelverkg`, `ohne_berechtigung_mindeststrafe`

namespace AustrianLawLean.KflG.Betrieb

/-! ## Pflichten des Berechtigungsinhabers (§ 20 Abs 1) -/

/-- Die Beförderungspflicht nach § 20 Abs 1 Z 2 KflG. -/
inductive Befoerderungspflicht where
  /-- Es besteht Beförderungspflicht für alle Fahrgäste und deren Gepäck nach den Beförderungsbedingungen. -/
  | besteht
  /-- Die erforderlichen Beförderungsmittel reichen nicht aus: keine Pflicht. -/
  | entfaelltMittelReichenNicht
  /-- Unabwendbare Umstände machen die Beförderung unmöglich: keine Pflicht. -/
  | entfaelltUnmoeglich
  deriving DecidableEq, Repr

/-- § 20 Abs 1 Z 2 KflG: Die Beförderungspflicht besteht, soweit die Beförderungsmittel ausreichen und keine unabwendbaren Umstände die Beförderung unmöglich machen. -/
def befoerderungspflicht (beforderungsmittelReichenAus unabwendbarUnmoeglich : Bool) : Befoerderungspflicht :=
  if !beforderungsmittelReichenAus then .entfaelltMittelReichenNicht
  else if unabwendbarUnmoeglich then .entfaelltUnmoeglich
  else .besteht

/-- § 20 Abs 1 Z 1 KflG: Die Betriebspflicht heißt: ununterbrochen betreiben. Eine Unterbrechung ist ein Verstoß (ohne Ausnahme im Wortlaut). -/
def betriebspflichtErfuellt (ununterbrochenNachFahrplan : Bool) : Bool := ununterbrochenNachFahrplan

/-- § 20 Abs 1 Z 3 KflG: Eine Begünstigung ist zulässig, wenn sie unter den gleichen Bedingungen jedermann zugute kommt. -/
def beguenstigungZulaessig (jedermannUnterGleichenBedingungen : Bool) : Bool := jedermannUnterGleichenBedingungen

/-- Die Art der Beförderungspreise (§ 31). -/
inductive Preisart where
  /-- Regelbeförderungspreis (§ 31 Abs 1, 3). -/
  | regel
  /-- Verbundregelbeförderungspreis (§ 31 Abs 2). -/
  | verbundregel
  /-- Besonderer Beförderungspreis (§ 31 Abs 6). -/
  | besonderer
  deriving DecidableEq, Repr

/-- § 20 Abs 1 Z 4 und § 31 Abs 6 KflG: Besondere Beförderungspreise dürfen erst angewendet werden, wenn die Aufsichtsbehörde sie genehmigt hat; die Regel- und Verbundregelpreise sind anzuzeigen, nicht zu genehmigen. -/
def preisAnwendbar (art : Preisart) (genehmigt : Bool) : Bool :=
  match art with
  | .besonderer => genehmigt
  | _ => true

/-- Beispiele: Ohne ausreichende Beförderungsmittel entfällt die Pflicht; ein besonderer Preis vor der Genehmigung ist unzulässig, der Regelpreis ist anwendbar; eine Begünstigung nur für Mitglieder eines Vereins ist unzulässig. -/
theorem pflichten_beispiele :
    befoerderungspflicht true false = .besteht ∧ befoerderungspflicht false false = .entfaelltMittelReichenNicht ∧
    befoerderungspflicht true true = .entfaelltUnmoeglich ∧
    preisAnwendbar .besonderer false = false ∧ preisAnwendbar .besonderer true = true ∧ preisAnwendbar .regel false = true ∧
    beguenstigungZulaessig false = false ∧ beguenstigungZulaessig true = true := by
  decide

/-! ## Betriebsführung und Auftragsfahrten (§ 22) -/

/-- Die Rollen im Betrieb einer Kraftfahrlinie (§ 22). -/
inductive Rolle where
  /-- Der Inhaber der Konzession. -/
  | konzessionsinhaber
  /-- Der Betriebsführer nach § 22 Abs 2: führt den Betrieb im fremden Namen, aber auf eigene Rechnung. -/
  | betriebsfuehrer
  /-- Der Auftragnehmer nach § 22 Abs 3. -/
  | auftragnehmer
  deriving DecidableEq, Repr

/-- VwGH 2004/03/0007 (RS X03, X04) zu § 22 Abs 2 KflG: Nur der Konzessionsinhaber ist Berechtigungsinhaber im Sinn des § 20; der Betriebsführer ist es nicht. Dass auch der Auftragnehmer nach § 22 Abs 3 es nicht ist, überträgt das Modell
nach Analogie (**Lesart**; die Rechtssätze betreffen den Betriebsführer). -/
def istBerechtigungsinhaber (r : Rolle) : Bool := decide (r = .konzessionsinhaber)

/-- § 47 Abs 1 KflG: Strafbar nach Abs 1 als Berechtigungsinhaber ist nur der Konzessionsinhaber, auch wenn der Betrieb übertragen wurde. -/
def strafbarNachAbs1 (r : Rolle) : Bool := istBerechtigungsinhaber r

/-- (Definitionssatz, ausgewiesen: entfaltet `istBerechtigungsinhaber`.) Befund: Der Konzessionsinhaber bleibt Berechtigungsinhaber nach Übertragung des Betriebs; Betriebsführer sind es nicht (Auftragnehmer: Analogie, Lesart). -/
theorem strafbarNachAbs1_beispiele :
    strafbarNachAbs1 .konzessionsinhaber = true ∧ strafbarNachAbs1 .betriebsfuehrer = false ∧ strafbarNachAbs1 .auftragnehmer = false := by
  decide

/-- § 22 Abs 2 KflG: Die Genehmigung der Übertragung der Betriebsführung ist zu verweigern, wenn der Betriebsführer die Voraussetzungen des § 7 Abs 1 Z 1 und 2 nicht erfüllt oder der Konzessionsinhaber bereits für ein Drittel
seiner Linien die Betriebsführung übertragen hat oder zur Gänze im Auftragsverkehr führen lässt (Lesart zum Drittel siehe Dateikopf). -/
def betriebsfuehrungGenehmigbar (betriebsfuehrerErfuelltVoraussetzungen : Bool) (linienGesamt bereitsUebertragen : Nat) (zurGaenzeImAuftrag : Bool) : Bool :=
  betriebsfuehrerErfuelltVoraussetzungen && decide (3 * bereitsUebertragen < linienGesamt) && !zurGaenzeImAuftrag

/-- Beispiele: Bei neun Linien dürfen noch zwei übertragen sein (3 · 2 = 6 < 9), drei nicht (3 · 3 = 9 ≥ 9); ohne Eignung des Betriebsführers keine Genehmigung. -/
theorem betriebsfuehrung_beispiele :
    betriebsfuehrungGenehmigbar true 9 2 false = true ∧ betriebsfuehrungGenehmigbar true 9 3 false = false ∧
    betriebsfuehrungGenehmigbar false 9 0 false = false ∧ betriebsfuehrungGenehmigbar true 9 0 true = false := by
  decide

/-- Die Folge einer Beauftragung nach § 22 Abs 3 KflG. -/
inductive Auftragsfahrten where
  /-- Die Beauftragung betrifft alle Kurse: Genehmigung der Konzessionsbehörde nötig. -/
  | genehmigungNoetig
  /-- Die Beauftragung betrifft nur einzelne Kurse, aber regelmäßig: Anzeige an die Aufsichtsbehörde. -/
  | anzeigeNoetig
  /-- Einzelne, nicht regelmäßige Kurse: § 22 Abs 3 ordnet nichts an. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 22 Abs 3 KflG. -/
def auftragsfahrten (alleKurse einzelneKurseRegelmaessig : Bool) : Auftragsfahrten :=
  if alleKurse then .genehmigungNoetig else if einzelneKurseRegelmaessig then .anzeigeNoetig else .nichtGeregelt

/-- Beispiele: Alle Kurse: Genehmigung; regelmäßig einzelne: Anzeige; einzelne gelegentlich: nicht geregelt. -/
theorem auftragsfahrten_beispiele :
    auftragsfahrten true false = .genehmigungNoetig ∧ auftragsfahrten false true = .anzeigeNoetig ∧ auftragsfahrten false false = .nichtGeregelt := by
  decide

/-! ## Beförderungspreise bei Förderung durch Dritte (§ 31 Abs 5) -/

/-- § 31 Abs 5 Satz 1 KflG: Was der Fahrgast zahlt, wenn ein Dritter einen Teil des Entgelts (Förderungsbetrag) bezahlt (Cent). -/
def fahrgastZahlt (regelpreis foerderung : Nat) : Nat := regelpreis - foerderung

/-- § 31 Abs 5 Satz 2 KflG: Der Konzessionsinhaber erhält jedenfalls den Regelbeförderungspreis; der Dritte trägt den Teil der Förderung bis zu diesem Preis. -/
def dritterTraegt (regelpreis foerderung : Nat) : Nat := min foerderung regelpreis

/-- (Definitionssatz, ausgewiesen: entfaltet die Preisaufteilung.) Befund: Fahrgast und Dritter zusammen zahlen den Regelbeförderungspreis; der Konzessionsinhaber erhält ihn. -/
theorem unternehmer_erhaelt_regelpreis (regelpreis foerderung : Nat) :
    fahrgastZahlt regelpreis foerderung + dritterTraegt regelpreis foerderung = regelpreis := by
  unfold fahrgastZahlt dritterTraegt
  omega

/-- Beispiele: Regelpreis 480 Cent, Förderung 200: Fahrgast zahlt 280; Förderung 600: Fahrgast zahlt 0, Dritter trägt 480. -/
theorem foerderung_beispiele :
    fahrgastZahlt 480 200 = 280 ∧ dritterTraegt 480 200 = 200 ∧ fahrgastZahlt 480 600 = 0 ∧ dritterTraegt 480 600 = 480 := by
  decide

/-! ## Strafen (§ 47) -/

/-- Die Tatbestände des § 47 KflG, soweit sie sich im Strafrahmen unterscheiden. -/
inductive Tatbestand where
  /-- Abs 1: Berechtigungsinhaber verstößt gegen § 20 Abs 1 (oder Verkehrsleiter gegen § 20 Abs 1a). -/
  | berechtigungsinhaber
  /-- Abs 3: Fahrzeuglenker verstößt gegen § 20 Abs 2. -/
  | lenker
  /-- Abs 5: Betrieb einer Kraftfahrlinie ohne die nach § 1 Abs 3 erforderliche Berechtigung. -/
  | ohneBerechtigung
  /-- Abs 9: selbstständiger Kraftfahrer verletzt die Aufzeichnungs- oder Aufbewahrungspflicht. -/
  | kraftfahrerAufzeichnung
  /-- Abs 10: selbstständiger Kraftfahrer verletzt Höchstarbeitszeit, Ruhepausen oder Nachtarbeitsregeln. -/
  | kraftfahrerArbeitszeit
  deriving DecidableEq, Repr

/-- § 47 KflG: Der Strafrahmen in Cent (`wiederholung` für Abs 9 und 10). -/
def rahmen (t : Tatbestand) (wiederholung : Bool) : GelverkG.Strafen.Rahmen :=
  match t with
  | .berechtigungsinhaber => ⟨72600, 726700⟩
  | .lenker => ⟨0, 72600⟩
  | .ohneBerechtigung => ⟨218000, 726700⟩
  | .kraftfahrerAufzeichnung => if wiederholung then ⟨14500, 150000⟩ else ⟨7200, 100000⟩
  | .kraftfahrerArbeitszeit => if wiederholung then ⟨14500, 181500⟩ else ⟨7200, 181500⟩

/-- § 47 KflG: Prüft eine Geldstrafe (Cent) gegen den Rahmen. -/
def pruefeStrafe (t : Tatbestand) (wiederholung : Bool) (cent : Nat) : GelverkG.Strafen.Strafpruefung :=
  if cent < (rahmen t wiederholung).von then GelverkG.Strafen.Strafpruefung.unterMindeststrafe
  else if (rahmen t wiederholung).bis < cent then GelverkG.Strafen.Strafpruefung.ueberHoechststrafe
  else GelverkG.Strafen.Strafpruefung.imRahmen

/-- (Tabellenprobe, ausgewiesen: prüft jede Zeile von `rahmen`.) Befund: Bei keinem Tatbestand liegt die Mindeststrafe über der Höchststrafe. -/
theorem mindeststrafe_hoechstens_hoechststrafe (t : Tatbestand) (w : Bool) : (rahmen t w).von ≤ (rahmen t w).bis := by
  cases t <;> cases w <;> simp [rahmen]

/-- (Tabellenprobe, ausgewiesen: entfaltet `rahmen`.) Befund: Die Strafrahmen der selbstständigen Kraftfahrer im KflG stimmen mit denen des GelverkG (§ 15 Abs 7 und 8) überein. -/
theorem kraftfahrer_wie_gelverkg (w : Bool) :
    rahmen .kraftfahrerArbeitszeit w = GelverkG.Strafen.rahmen .kraftfahrerArbeitszeit w ∧
    rahmen .kraftfahrerAufzeichnung w = GelverkG.Strafen.rahmen .kraftfahrerAufzeichnung w := by
  cases w <;> decide

/-- (Definitionssatz, ausgewiesen: entfaltet `rahmen`.) Befund: Wer ohne Berechtigung fährt, zahlt mindestens 218 000 Cent (2 180 Euro), mehr als das Dreifache der Mindeststrafe nach Abs 1 (3 · 72 600 = 217 800 Cent); die Höchststrafe ist dieselbe. -/
theorem ohne_berechtigung_mindeststrafe :
    3 * (rahmen .berechtigungsinhaber false).von < (rahmen .ohneBerechtigung false).von ∧
    (rahmen .ohneBerechtigung false).bis = (rahmen .berechtigungsinhaber false).bis := by
  decide

/-- Beispiele: Ohne Berechtigung 150 Euro (15 000 Cent) zu wenig, 2 180 Euro genügen; Berechtigungsinhaber 700 Euro zu wenig, 726 Euro genügen; Lenker 726 Euro genügen, 727 nicht. -/
theorem strafe_beispiele :
    pruefeStrafe .ohneBerechtigung false 15000 = .unterMindeststrafe ∧ pruefeStrafe .ohneBerechtigung false 218000 = .imRahmen ∧
    pruefeStrafe .berechtigungsinhaber false 70000 = .unterMindeststrafe ∧ pruefeStrafe .berechtigungsinhaber false 72600 = .imRahmen ∧
    pruefeStrafe .lenker false 72600 = .imRahmen ∧ pruefeStrafe .lenker false 72700 = .ueberHoechststrafe := by
  decide

end AustrianLawLean.KflG.Betrieb

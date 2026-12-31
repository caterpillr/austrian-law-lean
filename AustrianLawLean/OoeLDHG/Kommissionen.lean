import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Lehrpersonen-Diensthoheitsgesetz: Vertretung der Schulleitung, Bestellung der Lehrervertreter, Beschluss über die Vertretung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Oö. Lehrpersonen-Diensthoheitsgesetz (Gesetzesnummer 10000238), geltende Fassung am 30. Dezember 2026 (Text aus dem
Zwischenspeicher des Projekts, Sammelabruf der Gruppe, 30. Dezember 2026). Dokumentnummern der modellierten Paragraphen (geltende
Fassung): § 7a `LOO40020810` (seit 13. 12. 2019), § 10 `LOO40019552` (seit 1. 1. 2019).

## Geltungsbeginn

* **§ 7a** gilt in der Fassung seit 13. Dezember 2019 (LGBl. Nr. 113/2019). Davor (2018 bis 12. 12. 2019) ist die Fassung nicht abgeglichen:
  `abweichungZulaessigWertung`, `beschlussGiltWertung` geben vor diesem Tag `offen` aus.
* **§ 10** gilt in der Fassung seit 1. Jänner 2019. Davor (2014 bis 2018) ist sie nicht abgeglichen: `ohneBindungWertung` gibt vor diesem Tag
  `offen` aus. `waehlbarWertung` hat kein Datum und gilt nur für die Fassung seit 1. 1. 2019.
* **Übergang zur Novelle LGBl. Nr. 47/2019 (Art. 12 Abs 6):** Die Disziplinar- und Leistungsfeststellungskommission bleibt bis zur Neubestellung
  der Lehrervertreter nach § 10 Abs 9 im Amt, und für sie gilt bis dahin die frühere Fassung von § 9 Abs 3 und 6 (nicht modelliert). Ob § 10
  Abs 7 auf diese Neubestellung anzuwenden ist, sagt der Übergang nicht: offen (Lesart, nicht entschieden).
* **Übergang zur Novelle LGBl. Nr. 114/2018 (Art. 2 Abs 3):** Die mit Ablauf des 31. Dezember 2018 bestellten Mitglieder und Ersatzmitglieder der
  Disziplinar- und Leistungsfeststellungskommission bleiben nach Maßgabe des Gesetzes in der neuen Fassung für die restliche Funktionsperiode im
  Amt. Das Modell rechnet keine Funktionsperiode und unterscheidet diese Mitglieder nicht.

## Zitate

* **§ 7a Abs 1:** „Ist eine Schulleiterin oder ein Schulleiter einer allgemeinbildenden Pflichtschule an der Ausübung ihrer bzw. seiner Dienstpflichten
  verhindert, kann die Schulkonferenz für einen längstens zweimonatigen Zeitraum abweichend von § 27 Abs. 1 LDG 1984 … eine andere als die in den
  dienstrechtlichen Vorschriften vorgesehene Lehrperson mit ihrer bzw. seiner Vertretung betrauen.“ Nach Abs 4 gilt das auch für Berufsschulen.
* **§ 7a Abs 2:** „Für die Beschlussfassung in der Schulkonferenz gemäß Abs. 1 ist § 57 Abs. 4 SchUG maßgeblich. Darüber hinaus ist für einen gültigen
  Beschluss die Zustimmung der Lehrperson erforderlich, die mit der Vertretung betraut werden soll. Ein solcher Beschluss kann auch gefasst werden,
  bevor ein konkreter Verhinderungsfall eintritt. Er bleibt bis zu einem neuen Beschluss, längstens jedoch für die Dauer von zwei Jahren, aufrecht.“
* **§ 10 Abs 7:** „Die Bildungsdirektion hat die Lehrervertreterinnen und Lehrervertreter sowie deren Ersatzmitglieder ohne Bindung an Vorschläge zu
  bestellen, wenn die Erstellung von den rechtlichen Vorschriften entsprechenden Vorschlägen für die Lehrervertreterinnen und Lehrervertreter sowie für
  die Religionslehrerinnen und Religionslehrer nicht binnen zwei Monaten nach der Wahl der Zentralausschüsse erfolgt.“
* **§ 10 Abs 8:** „Lehrervertreterinnen und Lehrervertreter bzw. Ersatzmitglieder in der Disziplinar- und Leistungsfeststellungskommission können nur
  definitive und disziplinär unbescholtene Landeslehrerinnen und Landeslehrer des Dienststandes sein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **Lesart Zeitraum der Vertretung (§ 7a Abs 1):** „längstens zweimonatig“ rechnet ab dem Beginn der Verhinderung. Der Zeitraum endet am Tag,
  der zwei Monate nach dem Beginn liegt (`Datum.plusMonate`), einschließlich. Bis dahin `offen`, danach `nein`.
* **Lesart Zwei Jahre (§ 7a Abs 2):** Der Beschluss gilt längstens zwei Jahre ab seiner Fassung. Bis einschließlich des zweiten Jahrestages ist er
  `offen`, danach nicht mehr in Kraft (`nein`). Ob ein neuer Beschluss den alten ersetzt, ist eine Tatsache der Eingabe.
* **Lesart Zwei Gruppen (§ 10 Abs 7):** Der Satz nennt Lehrervertreter „sowie“ Religionslehrer. Liegen für beide Gruppen rechtzeitig Vorschläge
  vor, gilt die Bindung (`nein`). Fehlt nur für eine Gruppe ein Vorschlag, sagt der Satz nicht eindeutig, ob die Bestellung ohne Bindung zulässig
  ist: `offen`. Erst wenn für beide Gruppen nichts rechtzeitig kam, ist sie ohne Bindung (`ja`), nach Ablauf von zwei Monaten nach der Wahl.
* **Lesart Fristende (§ 10 Abs 7):** Am Ende der zwei Monate hängt eine Handlung (die Erstattung der Vorschläge). Ob ein Ende am Wochenende oder
  Feiertag nach § 33 Abs 2 AVG oder Art 5 EuFrÜb auf den nächsten Werktag rückt, sagt das Gesetz nicht; das Modell rechnet über
  `Grundlagen.Fristende.endeAvgOderArt5` und bleibt zwischen den möglichen Enden `offen`.
* **Lesart Anwendungsbereich (§ 7a Abs 1, 4 und 5):** § 7a betrifft allgemeinbildende Pflichtschulen und Berufsschulen; für andere Schulen ist
  das Ergebnis `offen`. Wurde seit dem Beschluss ein Schulcluster errichtet, endet nach Abs 5 die Funktion der Vertretung; das Modell liest, dass
  damit auch der Beschluss nicht mehr gilt (`nein`).
* **Lesart Zustimmung (§ 7a Abs 2):** Ohne erklärte Zustimmung der betrauten Lehrperson ist der Beschluss nicht gültig (`nein`).

## Befunde

* **Vertretung: höchstens zwei Monate.** An Schulen, die § 7a erfasst, gibt `abweichungZulaessigWertung` ab dem Tag nach dem Ende des Zeitraums
  `nein`: Der Satz nennt die Dauer als Obergrenze.
* **Beschluss im Voraus.** Der Beschluss kann vor dem Verhinderungsfall gefasst werden (§ 7a Abs 2 Satz 3); das Modell verlangt dafür keinen Fall.
  Ob der Beschluss schon jetzt gilt, wenn die Verhinderung später kommt, entscheidet `beschlussGiltWertung` am Tag der Verhinderung, nicht am Tag des
  Beschlusses.
* **Wählbarkeit: nur notwendige Bedingungen.** `waehlbarWertung` gibt bei einer fehlenden Voraussetzung `nein`, sonst `offen`; ein `ja` gibt die
  Funktion nicht, weil der Bestellungsvorgang weitere Voraussetzungen hat (`waehlbar_nie_ja`, ausgewiesen: folgt aus der Definition).
* **Bestellung ohne Vorschlag: nach zwei Monaten nur bei beiden Gruppen gleichzeitig fehlend.** Siehe Lesart Zwei Gruppen.

## Rechtsprechung

Suche im RIS am 30. 12. 2026. Unter dem Titel ‚Oö. Lehrpersonen-Diensthoheitsgesetz‘ ist kein Rechtssatz abgelegt (VwGH, LVwG, VfGH). Die
Suchen nach ‚Schulkonferenz Zweimonatszeitraum‘ (LVwG, VwGH) und ‚Zweimonatszeitraum‘ (LVwG) brachten keine Treffer. Gelesen wurde VwGH 2005,
2002/09/0133, zum früheren Oö. Landeslehrer-Diensthoheitsgesetz 1986; die gelesenen Stellen betreffen die modellierten Paragraphen nicht. Die
Auslegung beruht auf dem Wortlaut. Die Normsuche nach dem Gesetz unter ‚LPDHG Oö‘ (VwGH, LVwG, VfGH; 30. Dezember 2026) blieb ohne Treffer; sie unterscheidet keine
Paragraphen. Entscheidungen unter anderer Bezeichnung können fehlen.

## Nicht modelliert

* **§ 7a Abs 3 und Abs 4 Satz 2:** die Vertretung der verhinderten Vertretung und die Vertretung einer ständigen Stellvertretung an
  Berufsschulen.
* **§ 7a Abs 2 Satz 1 (§ 57 Abs 4 SchUG):** Beschlussregel der Schulkonferenz, nicht gerechnet.
* **§ 8, § 9 und § 10 Abs 2 bis 5, 9 bis 11 (Oberbehörde, Mandatsverhältnisse, Ersatzmitglieder, Funktionsperiode, Ausscheiden):** Die
  Funktionsperiode der Lehrervertreter endet erst mit der gültigen Bestellung der neuen Kommissionsmitglieder (§ 10 Abs 9); das hängt an einer Tatsache,
  die das Modell nicht kennt.
* **§ 11 Abs 1 bis 3 (Mitwirkung der Bildungsdirektion):** Fristen wie ‚zwei Wochen ab Beschlussfassung‘ in Abs 3 sind Ordnungsvorschriften ohne
  eigene Rechtsfolge im Satz; sie bleiben ungerechnet.
* **§ 20j (Ruhen und Ende der Mitgliedschaft in der Gleichbehandlungskommission):** eigenes Organ, nicht Gegenstand dieses Moduls.
-/

-- Modultabelle: §§ 7a, 10 Oö. Lehrpersonen-Diensthoheitsgesetz | `waehlbar_nie_ja`

namespace AustrianLawLean.OoeLDHG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der Fassung von § 10 (seit 1. Jänner 2019; Dokumentnummer `LOO40019552`). -/
def geltungsbeginn10 : Datum := ⟨2019, 1, 1⟩

/-- Beginn der Fassung von § 7a (seit 13. Dezember 2019; Dokumentnummer `LOO40020810`). -/
def geltungsbeginn7a : Datum := ⟨2019, 12, 13⟩

/-- Bestellung ohne Bindung an Vorschläge (§ 10 Abs 7, Fassung seit 1. 1. 2019). `lehrervertreter` und `religionslehrer` sagen, ob rechtzeitig
    ein regelgerechter Vorschlag für die jeweilige Gruppe eingegangen ist; beide müssen eingegangen sein, damit die Bindung gilt. Fehlen beide
    Vorschläge und ist die Zweimonatsfrist nach der Wahl `wahl` am Tag `am` vorbei, `ja`. Fehlt nur einer, bleibt es `offen` (Lesart Zwei Gruppen).
    Bis zum spätesten möglichen Fristende (Lesart Fristende) ebenfalls `offen`, ebenso wenn die Frist die Zeit vom 22. März bis
    30. April 2020 berührt (Lesart, die COVID-19-Gesetze sind nicht gerechnet) oder `wahl` vor 2000 liegt.
    @key 10000238/p10/abs7/satz1 -/
def ohneBindungWertung (wahl am : Datum) (lehrervertreter religionslehrer : Bool) : Wertung :=
  if Datum.lt am geltungsbeginn10 then .offen
  else if lehrervertreter && religionslehrer then .nein
  else if Datum.lt wahl ⟨2000, 1, 1⟩ then .offen
  else if GrundverkehrFrist.beruehrt2020 wahl (Datum.plusMonate wahl 2) then .offen
  else if (Fristende.endeAvgOderArt5 (Datum.plusMonate wahl 2)).rechtzeitig am.toTag ≠ .nein then .offen
  else if !lehrervertreter && !religionslehrer then .ja
  else .offen

/-- Ausgewiesen: Beide Vorschläge liegen vor; die Bindung gilt (`nein`), auch nach der Frist. -/
example : ohneBindungWertung ⟨2025, 3, 15⟩ ⟨2025, 7, 1⟩ true true = .nein := by decide

/-- Ausgewiesen: Am Tag, der zwei Monate nach der Wahl liegt, ist die Frist noch nicht verstrichen (`offen`). -/
example : ohneBindungWertung ⟨2025, 3, 15⟩ ⟨2025, 5, 15⟩ false false = .offen := by decide

/-- Ausgewiesen: Einen Tag nach der Frist, ohne beide Vorschläge, ist die Bestellung ohne Bindung (`ja`). -/
example : ohneBindungWertung ⟨2025, 3, 15⟩ ⟨2025, 5, 16⟩ false false = .ja := by decide

/-- Ausgewiesen: Zwei Monate nach der Wahl am 17. März 2025 ist der 17. Mai, ein Samstag; am 19. Mai ist das Ergebnis noch `offen`. -/
example : ohneBindungWertung ⟨2025, 3, 17⟩ ⟨2025, 5, 19⟩ false false = .offen := by decide +kernel

/-- Ausgewiesen: Fehlt nur der Vorschlag für die Religionslehrer, bleibt es `offen` (Lesart Zwei Gruppen). -/
example : ohneBindungWertung ⟨2025, 3, 15⟩ ⟨2025, 5, 16⟩ true false = .offen := by decide

/-- Wählbarkeit (§ 10 Abs 8): Lehrervertreter und Ersatzmitglieder müssen definitiv, disziplinär unbescholten und im Dienststand sein. Fehlt eine
    dieser Tatsachen, `nein`; sonst `offen`. Die Funktion hat kein Datum und gilt für die Fassung seit 1. 1. 2019.
    @key 10000238/p10/abs8 -/
def waehlbarWertung (definitiv unbescholten imDienststand : Bool) : Wertung :=
  if definitiv && unbescholten && imDienststand then .offen else .nein

/-- Ausgewiesen: Eine vertragliche Lehrperson, die nicht definitiv ist, kann nicht Lehrervertreterin werden. -/
example : waehlbarWertung false true true = .nein := by decide

/-- Die Wählbarkeit ist nur eine notwendige Bedingung: sie liefert nie `ja`. -/
theorem waehlbar_nie_ja (definitiv unbescholten imDienststand : Bool) : waehlbarWertung definitiv unbescholten imDienststand ≠ .ja := by
  unfold waehlbarWertung
  split <;> intro h <;> cases h

/-- Vertretung der Schulleitung (§ 7a Abs 1 und 4): Die Abweichung von den dienstrechtlichen Vorschriften gilt längstens zwei Monate ab dem Beginn
    `beginn`. `schulartErfasst`: allgemeinbildende Pflichtschule oder Berufsschule; sonst `offen`. Bis einschließlich des Tages, der zwei Monate
    nach dem Beginn liegt, `offen`; danach `nein`. Vor dem 13. Dezember 2019 `offen`.
    @key 10000238/p7a/abs1/satz1 -/
def abweichungZulaessigWertung (beginn am : Datum) (schulartErfasst : Bool) : Wertung :=
  if Datum.lt am geltungsbeginn7a || !schulartErfasst then .offen
  else if Datum.le am (Datum.plusMonate beginn 2) then .offen
  else .nein

/-- Ausgewiesen: Bei einer Verhinderung ab dem 1. September 2025 ist der Zeitraum am 31. Oktober 2025 noch nicht abgelaufen (`offen`). -/
example : abweichungZulaessigWertung ⟨2025, 9, 1⟩ ⟨2025, 10, 31⟩ true = .offen := by decide

/-- Ausgewiesen: Am 2. November 2025 ist der Zeitraum von zwei Monaten vorbei. -/
example : abweichungZulaessigWertung ⟨2025, 9, 1⟩ ⟨2025, 11, 2⟩ true = .nein := by decide

/-- Ausgewiesen: Für eine Schule, die § 7a nicht erfasst, sagt das Modell nichts. -/
example : abweichungZulaessigWertung ⟨2025, 9, 1⟩ ⟨2025, 11, 2⟩ false = .offen := by decide

/-- Beschluss über die Vertretung (§ 7a Abs 1, 2, 4 und 5): `schulartErfasst` wie oben, sonst `offen`. Er ist ungültig ohne Zustimmung der
    Lehrperson (`nein`). Er gilt nicht, wenn ein neuer Beschluss ihn ersetzt hat (`ersetzt`), wenn ein Vorschlag der Schulleitung vorlag und die
    Person nicht darunter ist (`nichtUnterVorschlag`), wenn seither ein Schulcluster errichtet wurde (`clusterErrichtet`, Lesart) und nach dem
    zweiten Jahrestag der Fassung `beschluss`. Sonst bleibt es `offen`: die Mehrheit der Schulkonferenz nach § 57 Abs 4 SchUG ist nicht geprüft.
    Vor dem 13. Dezember 2019 `offen`.
    @key 10000238/p7a/abs1/satz3 @key 10000238/p7a/abs2/satz2 @key 10000238/p7a/abs2/satz4 @key 10000238/p7a/abs5/satz1-2 -/
def beschlussGiltWertung (beschluss am : Datum) (schulartErfasst ersetzt zustimmung nichtUnterVorschlag clusterErrichtet : Bool) : Wertung :=
  if Datum.lt am geltungsbeginn7a || !schulartErfasst then .offen
  else if ersetzt || !zustimmung || nichtUnterVorschlag || clusterErrichtet then .nein
  else if Datum.le am (Datum.plusMonate beschluss 24) then .offen
  else .nein

/-- Ausgewiesen: Ein Beschluss ohne Zustimmung der Lehrperson gilt nicht. -/
example : beschlussGiltWertung ⟨2025, 9, 1⟩ ⟨2025, 10, 1⟩ true false false false false = .nein := by decide

/-- Ausgewiesen: Ein Beschluss mit Zustimmung, im ersten Jahr, ist nicht ersetzt: `offen` (Mehrheit nicht geprüft). -/
example : beschlussGiltWertung ⟨2025, 9, 1⟩ ⟨2026, 1, 10⟩ true false true false false = .offen := by decide

/-- Ausgewiesen: Hat die Schulleitung Vorschläge gemacht und ist die Person nicht darunter, gilt der Beschluss nicht (`nein`). -/
example : beschlussGiltWertung ⟨2025, 9, 1⟩ ⟨2026, 1, 10⟩ true false true true false = .nein := by decide

/-- Ausgewiesen: Nach der Errichtung eines Schulclusters gilt der Beschluss nicht mehr. -/
example : beschlussGiltWertung ⟨2025, 9, 1⟩ ⟨2026, 1, 10⟩ true false true false true = .nein := by decide

/-- Ausgewiesen: Am zweiten Jahrestag ist der Beschluss noch `offen`; am folgenden Tag nicht mehr in Kraft (`nein`). -/
example : beschlussGiltWertung ⟨2025, 9, 1⟩ ⟨2027, 9, 1⟩ true false true false false = .offen := by decide

example : beschlussGiltWertung ⟨2025, 9, 1⟩ ⟨2027, 9, 2⟩ true false true false false = .nein := by decide

/-! Stellen ohne eigenes Modell:

@nicht-modelliert 10000238/p7a/abs1/satz2: Das Vorschlagsrecht und die Höchstzahl von drei Vorgeschlagenen werden nicht geprüft; modelliert ist nur die Bindung an den Vorschlag (Satz 3).
@nicht-modelliert 10000238/p7a/abs1/satz4: Novellenanmerkung ohne Normtext.
@nicht-modelliert 10000238/p7a/abs2/satz1: Die Beschlussregel des § 57 Abs 4 SchUG ist nicht gerechnet.
@nicht-modelliert 10000238/p7a/abs2/satz3: Befugnis zum Beschluss im Voraus; beschlussGiltWertung verlangt keinen Verhinderungsfall, prüft die Befugnis aber nicht eigens.
@nicht-modelliert 10000238/p7a/abs3: Die Vertretung der verhinderten Vertretung richtet sich nach § 27 Abs 1 LDG 1984, das nicht modelliert ist.
@nicht-modelliert 10000238/p7a/abs4: Berufsschulen ohne oder mit ständiger Stellvertretung: Ob eine bestellt ist, wird nicht geprüft; die erfasste Schulart ist eine Eingabe (schulartErfasst).
@nicht-modelliert 10000238/p7a/abs5/satz3: Novellenanmerkung ohne Normtext.
@nicht-modelliert 10000238/p10/abs1: Bestellung auf Vorschlag des Zentralausschusses; das Modell rechnet nur die Bestellung ohne Bindung (Abs 7).
@nicht-modelliert 10000238/p10/abs2: Aufteilung der Vorschläge nach Mandaten (§ 20 Abs 8 PVG sinngemäß) ist nicht gerechnet.
@nicht-modelliert 10000238/p10/abs3: Ein Ersatzmitglied je Vertreterin und die Vertretung im Senat werden nicht geprüft.
@nicht-modelliert 10000238/p10/abs4: Vorschlagsrecht der Kirchen; der Vorschlag ist in Abs 7 nur als Eingabe berücksichtigt.
@nicht-modelliert 10000238/p10/abs5: Anschluss der Zustimmungserklärungen: Ordnungsvorschrift ohne genannte Rechtsfolge.
@nicht-modelliert 10000238/p10/abs6: Zurückweisung rechtswidriger Vorschläge; ob ein Vorschlag regelgerecht ist, ist Eingabe zu Abs 7.
@nicht-modelliert 10000238/p10/abs7/satz2: Novellenanmerkung ohne Normtext.
@nicht-modelliert 10000238/p10/abs9: Die Funktionsperiode folgt der Tätigkeitsdauer der Zentralausschüsse und reicht bis zur Neubestellung; beides sind Tatsachen außerhalb des Gesetzes.
@nicht-modelliert 10000238/p10/abs10: Selbständigkeit und Unabhängigkeit ohne berechenbare Rechtsfolge im Modell.
@nicht-modelliert 10000238/p10/abs11: Ausscheiden bei Wegfall der Voraussetzungen durch Änderung der dienstlichen Stellung; nicht modelliert.
-/

end AustrianLawLean.OoeLDHG

import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Lehrpersonen-Diensthoheitsgesetz: Vertretung der Schulleitung, Bestellung der Lehrervertreter, Beschluss über die Vertretung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Oö. Lehrpersonen-Diensthoheitsgesetz (Gesetzesnummer 10000238), geltende Fassung am 30. Dezember 2026 (Text aus dem
Zwischenspeicher des Projekts, Sammelabruf der Gruppe, 30. Dezember 2026). Dokumentnummern der modellierten Paragraphen (geltende
Fassung): § 7a `LOO40020810` (seit 13. 12. 2019), § 10 `LOO40019552` (seit 1. 1. 2019), § 11 `LOO40019553` (seit 1. 1. 2019; zitiert im Abschnitt Nicht modelliert).

## Geltungsbeginn

* **§ 7a** gilt in der Fassung seit 13. Dezember 2019 (LGBl. Nr. 113/2019). Davor (2018 bis 12. 12. 2019) ist die Fassung nicht abgeglichen:
  `abweichungZulaessigWertung`, `beschlussGiltWertung` geben vor diesem Tag `offen` aus.
* **§ 10** gilt in der Fassung seit 1. Jänner 2019. Davor (2014 bis 2018) ist sie nicht abgeglichen: `ohneBindungWertung` gibt vor diesem Tag
  `offen` aus. `waehlbarWertung` hat kein Datum und gilt nur für die Fassung seit 1. 1. 2019.
* **Übergang zur Novelle LGBl. Nr. 47/2019 (Art. 12 Abs 6):** Die Disziplinar- und Leistungsfeststellungskommission bleibt bis zur Neubestellung
  der Lehrervertreter nach § 10 Abs 9 im Amt, und für sie gilt bis dahin die frühere Fassung von § 9 Abs 3 und 6 (nicht modelliert). Ob § 10
  Abs 7 auf diese Neubestellung anzuwenden ist, sagt der Übergang nicht: offen (Lesart, nicht entschieden).
* **Übergang zur Novelle LGBl. Nr. 114/2018 (Art. 2 Abs 3):** Für die am 31. 12. 2018 bestellten Mitglieder gilt eine eigene Maßgabe des
  Übergangs. Sie ist hier nicht ausgewertet; das Modell trifft dafür keine Aussage (`offen`).

## Zitate

* **§ 7a Abs 1:** „Ist eine Schulleiterin oder ein Schulleiter einer allgemeinbildenden Pflichtschule an der Ausübung ihrer bzw. seiner Dienstpflichten
  verhindert, kann die Schulkonferenz für einen längstens zweimonatigen Zeitraum abweichend von § 27 Abs. 1 LDG 1984 … eine andere als die in den
  dienstrechtlichen Vorschriften vorgesehene Lehrperson mit ihrer bzw. seiner Vertretung betrauen.“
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
* **Lesart Zustimmung (§ 7a Abs 2):** Ohne erklärte Zustimmung der betrauten Lehrperson ist der Beschluss nicht gültig (`nein`).

## Befunde

* **Vertretung: nach zwei Monaten nie mehr die Abweichung.** `abweichungZulaessigWertung` ist ab dem Zeitraumende `nein`: Der Satz nennt die Dauer
  als Obergrenze, keine Verlängerungsregel.
* **Beschluss im Voraus.** Der Beschluss kann vor dem Verhinderungsfall gefasst werden (§ 7a Abs 2 Satz 3); das Modell verlangt dafür keinen Fall.
  Ob der Beschluss schon jetzt gilt, wenn die Verhinderung später kommt, entscheidet `beschlussGiltWertung` am Tag der Verhinderung, nicht am Tag des
  Beschlusses.
* **Wählbarkeit: nur notwendige Bedingungen.** `waehlbarWertung` gibt bei einer fehlenden Voraussetzung `nein`, sonst `offen`; ein `ja` gibt die
  Funktion nicht, weil der Bestellungsvorgang weitere Voraussetzungen hat (`waehlbar_nie_ja`).
* **Bestellung ohne Vorschlag: nach zwei Monaten nur bei beiden Gruppen gleichzeitig fehlend.** Siehe Lesart Zwei Gruppen.

## Rechtsprechung

Suche im RIS am 30. 12. 2026 (durch den Leser, Ergebnisse in `fleet/state/work/lehrer-diensthoheit-rest/RIS-WEB.md`): zum Titel 56 Vwgh-,
4 Lvwg- und 21 Vfgh-Treffer. Gelesen wurden nur Texte, die die modellierten Paragraphen nicht betreffen. Keine Rechtssätze zu den Vorschriften
dieses Moduls gefunden; die übrigen Treffer sind nicht gelesen. Die Auslegung beruht auf dem Wortlaut.
Zur Schulkonferenz-Vertretung (Stichwort „Zweimonatszeitraum“ bei Lvwg und Vwgh): keine Treffer.

## Nicht modelliert

* **§ 7a Abs 1 und 4 (Berufsschule mit ständiger Stellvertretung), Abs 3 (Vertretung der Vertretung), Abs 5 (Schulcluster):** Abs 4 ist
  für Berufsschulen ähnlich, aber nicht gerechnet; Abs 5 beendet Funktionen mit der Errichtung eines Schulclusters, eine Tatsache der Eingabe.
* **§ 7a Abs 2 Satz 1 (§ 57 Abs 4 SchUG):** Beschlussregel der Schulkonferenz, nicht gerechnet.
* **§ 8, § 9 und § 10 Abs 2 bis 5, 9 bis 11 (Oberbehörde, Mandatsverhältnisse, Ersatzmitglieder, Funktionsperiode, Ausscheiden):** Die
  Funktionsperiode der Lehrervertreter endet erst mit der gültigen Bestellung der neuen Kommissionsmitglieder (§ 10 Abs 9); das hängt an einer Tatsache,
  die das Modell nicht kennt.
* **§ 11 Abs 1 bis 3 (Mitwirkung der Bildungsdirektion):** Fristen wie „zwei Wochen ab Beschlussfassung“ in Abs 3 sind Ordnungsvorschriften ohne
  eigene Rechtsfolge im Satz; sie bleiben ungerechnet.
* **§ 20j (Ruhen und Ende der Mitgliedschaft in der Gleichbehandlungskommission):** eigenes Organ, nicht Gegenstand dieses Moduls.
-/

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
    Am Tag der Frist selbst und davor ebenfalls `offen`. -/
def ohneBindungWertung (wahl am : Datum) (lehrervertreter religionslehrer : Bool) : Wertung :=
  if Datum.lt am geltungsbeginn10 then .offen
  else if lehrervertreter && religionslehrer then .nein
  else if Datum.le am (Datum.plusMonate wahl 2) then .offen
  else if !lehrervertreter && !religionslehrer then .ja
  else .offen

/-- Ausgewiesen: Beide Vorschläge liegen vor; die Bindung gilt (`nein`), auch nach der Frist. -/
example : ohneBindungWertung ⟨2025, 3, 15⟩ ⟨2025, 7, 1⟩ true true = .nein := by decide

/-- Ausgewiesen: Am Tag, der zwei Monate nach der Wahl liegt, ist die Frist noch nicht verstrichen (`offen`). -/
example : ohneBindungWertung ⟨2025, 3, 15⟩ ⟨2025, 5, 15⟩ false false = .offen := by decide

/-- Ausgewiesen: Einen Tag nach der Frist, ohne beide Vorschläge, ist die Bestellung ohne Bindung (`ja`). -/
example : ohneBindungWertung ⟨2025, 3, 15⟩ ⟨2025, 5, 16⟩ false false = .ja := by decide

/-- Ausgewiesen: Fehlt nur der Vorschlag für die Religionslehrer, bleibt es `offen` (Lesart Zwei Gruppen). -/
example : ohneBindungWertung ⟨2025, 3, 15⟩ ⟨2025, 5, 16⟩ true false = .offen := by decide

/-- Wählbarkeit (§ 10 Abs 8): Lehrervertreter und Ersatzmitglieder müssen definitiv, disziplinär unbescholten und im Dienststand sein. Fehlt eine
    dieser Tatsachen, `nein`; sonst `offen`. Die Funktion hat kein Datum und gilt für die Fassung seit 1. 1. 2019. -/
def waehlbarWertung (definitiv unbescholten imDienststand : Bool) : Wertung :=
  if definitiv && unbescholten && imDienststand then .offen else .nein

/-- Ausgewiesen: Eine vertragliche Lehrperson, die nicht definitiv ist, kann nicht Lehrervertreterin werden. -/
example : waehlbarWertung false true true = .nein := by decide

/-- Die Wählbarkeit ist nur eine notwendige Bedingung: sie liefert nie `ja`. -/
theorem waehlbar_nie_ja (definitiv unbescholten imDienststand : Bool) : waehlbarWertung definitiv unbescholten imDienststand ≠ .ja := by
  unfold waehlbarWertung
  split <;> intro h <;> cases h

/-- Vertretung der Schulleitung (§ 7a Abs 1): Die Abweichung von den dienstrechtlichen Vorschriften gilt längstens zwei Monate ab dem Beginn
    `beginn`. Bis einschließlich des Tages, der zwei Monate nach dem Beginn liegt, `offen`; danach `nein`. Vor dem 13. Dezember 2019 `offen`. -/
def abweichungZulaessigWertung (beginn am : Datum) : Wertung :=
  if Datum.lt am geltungsbeginn7a then .offen
  else if Datum.le am (Datum.plusMonate beginn 2) then .offen
  else .nein

/-- Ausgewiesen: Bei einer Verhinderung ab dem 1. September 2025 ist der Zeitraum am 31. Oktober 2025 noch nicht abgelaufen (`offen`). -/
example : abweichungZulaessigWertung ⟨2025, 9, 1⟩ ⟨2025, 10, 31⟩ = .offen := by decide

/-- Ausgewiesen: Am 1. November 2025 ist der Zeitraum von zwei Monaten vorbei. -/
example : abweichungZulaessigWertung ⟨2025, 9, 1⟩ ⟨2025, 11, 2⟩ = .nein := by decide

/-- Beschluss über die Vertretung im Voraus (§ 7a Abs 2): Er ist ungültig ohne Zustimmung der Lehrperson (`nein`). Er endet mit einem neuen
    Beschluss (`ersetzt`, Tatsache der Eingabe), betrifft er eine nicht vorgeschlagene Person (`nichtVorgeschlagen`), und spätestens zwei Jahre nach
    seiner Fassung `beschluss` (`nein` nach dem zweiten Jahrestag).
    Sonst bleibt es `offen`: die Mehrheit der Schulkonferenz nach § 57 Abs 4 SchUG ist nicht geprüft. Vor dem 13. Dezember 2019 `offen`. -/
def beschlussGiltWertung (beschluss am : Datum) (ersetzt zustimmung nichtVorgeschlagen : Bool) : Wertung :=
  if Datum.lt am geltungsbeginn7a then .offen
  else if ersetzt || !zustimmung || nichtVorgeschlagen then .nein
  else if Datum.le am (Datum.plusMonate beschluss 24) then .offen
  else .nein

/-- Ausgewiesen: Ein Beschluss ohne Zustimmung der Lehrperson gilt nicht. -/
example : beschlussGiltWertung ⟨2025, 9, 1⟩ ⟨2025, 10, 1⟩ false false false = .nein := by decide

/-- Ausgewiesen: Ein Beschluss mit Zustimmung, im ersten Jahr, ist nicht ersetzt: `offen` (Mehrheit nicht geprüft). -/
example : beschlussGiltWertung ⟨2025, 9, 1⟩ ⟨2026, 1, 10⟩ false true false = .offen := by decide

/-- Ausgewiesen: Hat die Schulleitung Vorschläge gemacht und ist die Person nicht darunter, gilt der Beschluss nicht (`nein`). -/
example : beschlussGiltWertung ⟨2025, 9, 1⟩ ⟨2026, 1, 10⟩ false true true = .nein := by decide

/-- Ausgewiesen: Am zweiten Jahrestag ist der Beschluss noch `offen`; am folgenden Tag nicht mehr in Kraft (`nein`). -/
example : beschlussGiltWertung ⟨2025, 9, 1⟩ ⟨2027, 9, 1⟩ false true false = .offen := by decide

example : beschlussGiltWertung ⟨2025, 9, 1⟩ ⟨2027, 9, 2⟩ false true false = .nein := by decide

end AustrianLawLean.OoeLDHG

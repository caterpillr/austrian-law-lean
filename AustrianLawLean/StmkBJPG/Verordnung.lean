import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkische Berufsjägerprüfungs-Verordnung: Gesuch, Berufung, Wiederholung und Prüfungstaxe

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20000927, geltende Fassung am 31. Dezember 2026, CC BY 4.0.
§ 1 (`LST40034075`), § 4 (`LST40013886`), § 6 (`LST40013888`).

Zitate:
* **§ 1 Abs 1:** „Gesuche um Zulassung zur Berufsjägerprüfung sind schriftlich beim Amt der Steiermärkischen Landesregierung jeweils bis 1. Juni des Jahres, in dem die Prüfung abgelegt werden soll, mit folgenden Beilagen einzureichen:“ Geburtsurkunde, Nachweis der körperlichen und geistigen Eignung (amtsärztliches Gutachten oder eines Allgemeinmediziners), Auszug aus dem Strafregister, Staatsbürgerschaftsnachweis, Bestätigung über den ordnungsgemäßen Abschluss der Ausbildung und über die Teilnahme an einem Erste-Hilfe-Kurs.
* **§ 1 Abs 2 Satz 2:** „Gegen die Verweigerung der Zulassung ist eine binnen zwei Wochen beim Vorsitzenden der Prüfungskommission schriftlich einzubringende Berufung an die Landesregierung zulässig.“
* **§ 4 Abs 2 Satz 2:** „Die Prüfung kann nur einmal, und zwar frühestens nach Ablauf eines Jahres wiederholt werden.“
* **§ 6 Abs 1:** „Die Prüfungstaxe beträgt 15 €. Sie ist vor Beginn der Prüfung zu erlegen. Für die Wiederholungsprüfung ist die volle Prüfungstaxe zu entrichten.“
* **§ 6 Abs 3 Satz 1:** „Prüflinge, die während der Prüfung zurücktreten oder nach Zulassung von dieser ausgeschlossen werden, haben keinen Anspruch auf Ersatz der Prüfungstaxe.“

## Geltungsbeginn

§ 1 gilt in dieser Fassung seit 21. Februar 2025 (LGBl. Nr. 17/2025). Für Gesuche zu Prüfungen vor 2025 und Bescheide vor diesem Tag ist das Ergebnis `offen`. § 4 gilt seit 30. April 2005, § 6 seit 1. Jänner 2002.

Die Fristenunterbrechung im Frühjahr 2020 spielt keine Rolle: Gerechnet wird erst ab 21. Februar 2025.

## Rechtsprechung

Nicht abgefragt.

## Spannungen

### § 1 Abs 2: Berufung an die Landesregierung neben Art. 130 B-VG
**Art:** Novelle. **Wortlaut:** „binnen zwei Wochen … Berufung an die Landesregierung“. **Rechtsprechung:** keine abgefragt. **Modell:** Seit 2014 entscheiden über Beschwerden gegen Bescheide die Verwaltungsgerichte, und § 7 Abs 4 VwGVG gibt dafür vier Wochen. Ob die Verordnung den Weg und die kurze Frist noch vorschreibt, ist nicht geklärt: Bis zwei Wochen ist die Einbringung nach beiden Lesarten rechtzeitig, nach vier Wochen nach beiden verspätet, dazwischen `offen`.

## Annahmen

* Ein Ende auf einem Samstag, Sonntag oder Feiertag: § 33 Abs 2 AVG verschiebt es auf den nächsten Werktag. Ob die Regel für das Gesuch gilt, ist nicht belegt; zwischen dem gerechneten und dem verschobenen Tag ist `offen`.
* Die Berufungsfrist beginnt mit der Zustellung der Verweigerung (der Text nennt den Beginn nicht), deren Tag nicht mitzählt.
* „Ablauf eines Jahres“ (§ 4 Abs 2): am Jahrestag der nicht bestandenen Prüfung `offen`, ab dem Folgetag erlaubt.

## Nicht modelliert

* § 1 Abs 3 (Verlautbarung der Termine), § 1 Abs 2 Satz 1 (Entscheidung des Vorsitzenden), § 2 (Kommission), § 3 (Prüfungsstoff), § 4 Abs 1 und Abs 2 Satz 1 (Zeugnis, Bestätigung), § 5, § 6 Abs 2 (Einzahlungsnachweis).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 4, 6 Stmk. Berufsjägerprüfungs-Verordnung (Gesuch bis 1. Juni, Berufung, Wiederholung, Taxe) | `stmk_gesuch_grenze`, `stmk_berufung_grenzen`, `stmk_wiederholung`

namespace AustrianLawLean.StmkBJPG.Verordnung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Erster Tag der geltenden Fassung von § 1 (LGBl. Nr. 17/2025). -/
def fassungBeginn : Datum := ⟨2025, 2, 21⟩

/-- § 6 Abs 1 Satz 1: die Prüfungstaxe in Cent (15 €). -/
def pruefungstaxeCent : Nat := 1500

/-- § 1 Abs 1 Z 1 bis 6: liegen alle sechs Beilagen bei? -/
def beilagenVollstaendig (geburtsurkunde eignungsnachweis strafregister staatsbuergerschaft ausbildung ersteHilfe : Bool) : Bool :=
  geburtsurkunde && eignungsnachweis && strafregister && staatsbuergerschaft && ausbildung && ersteHilfe

/-- § 1 Abs 1: das Gesuch ist bis 1. Juni des Prüfungsjahres einzureichen. `eingang`: Tag der Einreichung. Nach dem 1. Juni, aber bis
zum nächsten Werktag (wenn der 1. Juni frei ist) `offen`, danach `nein`. Vor 2025 `offen`. -/
def gesuchRechtzeitig (pruefungsjahr : Nat) (eingang : Datum) : Wertung :=
  let stichtag : Datum := ⟨pruefungsjahr, 6, 1⟩
  if !Datum.le fassungBeginn stichtag then .offen
  else if Datum.le eingang stichtag then .ja
  else if Datum.le eingang (Fristende.fristendeAvg33 stichtag) then .offen
  else .nein

/-- § 1 Abs 2 Satz 2: Berufung gegen die Verweigerung der Zulassung. Bis zum Ende der zwei Wochen `ja`, nach dem Ende der vier Wochen
des § 7 Abs 4 VwGVG `nein`, dazwischen `offen` (siehe Spannungen). Vor der Zustellung und für Zustellungen vor 21. Februar 2025
`offen`. -/
def berufungRechtzeitig (zustellung eingang : Datum) : Wertung :=
  if !Datum.le fassungBeginn zustellung || !Datum.le zustellung eingang then .offen
  else if Datum.le eingang (Fristende.fristendeAvg33 (Datum.plusTage zustellung 14)) then .ja
  else if Datum.le eingang (Fristende.fristendeAvg33 (Datum.plusTage zustellung 28)) then .offen
  else .nein

/-- § 4 Abs 2 Satz 2: Wiederholung. `bisherNichtBestanden`: Zahl der nicht bestandenen Antritte; `letzter`: Tag des letzten.
Ohne Fehlversuch gibt es keine Wiederholung; nach dem zweiten keine mehr; nach dem ersten frühestens nach Ablauf eines Jahres. -/
def wiederholungZulaessig (bisherNichtBestanden : Nat) (letzter termin : Datum) : Wertung :=
  if bisherNichtBestanden != 1 then .nein
  else if Datum.lt (letzter.plusJahre 1) termin then .ja
  else if Datum.lt termin (letzter.plusJahre 1) then .nein
  else .offen

/-- § 6 Abs 1 Satz 1 und 2: wird der Antritt mit dem vollen Betrag vor Beginn belegt? Auch für die Wiederholung gilt die volle Taxe
(Satz 3). `erlegtVorBeginn`: Zahlung vor Beginn der Prüfung. -/
def taxeErlegt (cent : Nat) (erlegtVorBeginn : Bool) : Bool := decide (pruefungstaxeCent ≤ cent) && erlegtVorBeginn

/-- § 6 Abs 3 Satz 1: Rücktritt während der Prüfung oder Ausschluss nach Zulassung geben keinen Anspruch auf Ersatz (`nein`). Sonst
sagt die Verordnung nichts (`offen`). -/
def taxeErsatzanspruch (waehrendDerPruefungZurueckgetreten nachZulassungAusgeschlossen : Bool) : Wertung :=
  if waehrendDerPruefungZurueckgetreten || nachZulassungAusgeschlossen then .nein else .offen

/-- 2027 ist der 1. Juni ein Dienstag: bis dahin rechtzeitig, am 2. Juni verspätet. 2025 ist der 1. Juni ein Sonntag: am Montag offen.
Prüfungen 2024 sind nicht erfasst. -/
theorem stmk_gesuch_grenze :
    gesuchRechtzeitig 2027 ⟨2027, 6, 1⟩ = .ja ∧ gesuchRechtzeitig 2027 ⟨2027, 6, 2⟩ = .nein ∧
    gesuchRechtzeitig 2025 ⟨2025, 6, 2⟩ = .offen ∧ gesuchRechtzeitig 2025 ⟨2025, 6, 3⟩ = .nein ∧
    gesuchRechtzeitig 2024 ⟨2024, 1, 1⟩ = .offen := by decide +kernel

/-- Zustellung am Montag 1. März 2027: zwei Wochen bis 15. März, vier Wochen bis 29. März (Ostermontag), also bis 30. März. -/
theorem stmk_berufung_grenzen :
    berufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧ berufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    berufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .offen ∧ berufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = .offen ∧
    berufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein ∧ berufungRechtzeitig ⟨2025, 2, 20⟩ ⟨2025, 2, 21⟩ = .offen ∧
    berufungRechtzeitig ⟨2025, 2, 21⟩ ⟨2025, 2, 21⟩ = .ja := by decide +kernel

/-- Nach einem Fehlversuch am 10. Mai 2027: am 9. Mai 2028 noch nicht, am 10. Mai offen, am 11. Mai erlaubt; ohne oder nach zwei
Fehlversuchen nie. -/
theorem stmk_wiederholung :
    wiederholungZulaessig 1 ⟨2027, 5, 10⟩ ⟨2028, 5, 9⟩ = .nein ∧ wiederholungZulaessig 1 ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ = .offen ∧
    wiederholungZulaessig 1 ⟨2027, 5, 10⟩ ⟨2028, 5, 11⟩ = .ja ∧ wiederholungZulaessig 0 ⟨2027, 5, 10⟩ ⟨2030, 1, 1⟩ = .nein ∧
    wiederholungZulaessig 2 ⟨2027, 5, 10⟩ ⟨2030, 1, 1⟩ = .nein := by decide +kernel

/-- Taxe: 15 € vor Beginn; 14,99 € oder nach Beginn nicht. -/
theorem stmk_taxe :
    taxeErlegt 1500 true = true ∧ taxeErlegt 1499 true = false ∧ taxeErlegt 1500 false = false := by decide

/-- Kein Ersatz bei Rücktritt oder Ausschluss, sonst nicht geregelt. -/
theorem stmk_taxe_ersatz :
    taxeErsatzanspruch true false = .nein ∧ taxeErsatzanspruch false true = .nein ∧ taxeErsatzanspruch false false = .offen := by
  decide

/-- Alle sechs Beilagen; jede fehlende zählt. -/
theorem stmk_beilagen :
    beilagenVollstaendig true true true true true true = true ∧ beilagenVollstaendig false true true true true true = false ∧
    beilagenVollstaendig true false true true true true = false ∧ beilagenVollstaendig true true false true true true = false ∧
    beilagenVollstaendig true true true false true true = false ∧ beilagenVollstaendig true true true true false true = false ∧
    beilagenVollstaendig true true true true true false = false := by decide

/-- Zustellung am Mittwoch, 3. März 2027: zwei Wochen enden am 17. März, vier Wochen am 31. März. -/
theorem stmk_berufung_wochen :
    berufungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 17⟩ = .ja ∧
    berufungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 18⟩ = .offen ∧
    berufungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 31⟩ = .offen ∧
    berufungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 4, 1⟩ = .nein := by decide +kernel

end AustrianLawLean.StmkBJPG.Verordnung

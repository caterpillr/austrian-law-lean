import AustrianLawLean.SbgKBBG.Besuchspflicht
import AustrianLawLean.StmkKBBG.Besuchspflicht
import AustrianLawLean.BgldKBBG.Besuchspflicht

/-!
# Fragen: Besuchspflicht in der Kinderbetreuung (Salzburg, Steiermark, Burgenland)

Beispielfragen an die Module des Pakets Besuchspflicht (Salzburg § 22, Steiermark §§ 10, 36 bis 38, Burgenland §§ 16, 24).
Die Antworten gelten im Modell (siehe Dateikopf der Module, Lesarten und Geltungsbeginn). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kinderbetreuung

/-! ## Salzburg -/

open AustrianLawLean.SbgKBBG.Besuchspflicht in
/-- **Frage:** Muss ein Kind mit Hauptwohnsitz in Salzburg, das am 1. September 2020 geboren ist, ab September 2025 eine
Kinderbetreuungseinrichtung besuchen?
**Antwort:** Ja. Das Kind vollendet das fünfte Lebensjahr mit Ablauf des 31. August 2025 (§ 22 Abs 1); die Besuchspflicht
beginnt mit dem zweiten Montag im September 2025 (§ 22 Abs 3). So zählt der VwGH das Alter (95/08/0240, zu einem
anderen Gesetz); zu diesem Gesetz gibt es keine Entscheidung. Annahme: keine Befreiung nach Abs 5 oder 6. Die Pflicht kann auf Antrag auch in häuslicher Erziehung oder nach einer
Anzeige bei Tageseltern erfüllt werden (§ 22 Abs 2a, 2b). -/
theorem frage_sbg_1_september : pflicht musterKind = .beginntIn 2025 := by
  decide

open AustrianLawLean.SbgKBBG.Besuchspflicht in
/-- **Frage:** Muss ein Kind mit Hauptwohnsitz in Salzburg, das am 2. September 2020 geboren ist, schon im September 2025
besuchen?
**Antwort:** Offen. Nach Abs 1 vollendet es das fünfte Lebensjahr erst am 1. September 2025 und wäre ab 2026 pflichtig; nach
dem Wortlaut von Abs 3 („des Kalenderjahres, in dem das Kind das fünfte Lebensjahr vollendet hat“) beginnt die Pflicht 2025.
Näher liegt 2026, weil der Stichtag 31. August in
Abs 1 sonst keine Wirkung hätte; eindeutig sagt es das Gesetz nicht. -/
theorem frage_sbg_2_september : pflicht musterKindZweiterSeptember = .offen 2025 2026 := by
  decide

/-! ## Steiermark -/

open AustrianLawLean.StmkKBBG.Besuchspflicht in
/-- **Frage:** Ist ein Kind mit Hauptwohnsitz in der Steiermark, das am 1. September 2020 geboren ist, ab September 2025
im Betriebsjahr pflichtig?
**Antwort:** Ja. In der Steiermark zählt, wer das fünfte Lebensjahr zwischen 1. September 2024 und 31. August 2025 vollendet
(§ 36 Abs 1); die Pflicht beginnt dann mit dem zweiten Montag im September 2025. Das Lebensjahr endet am Tag vor dem Geburtstag.
So zählt der VwGH das Alter (95/08/0240, zu einem
anderen Gesetz); zu diesem Gesetz gibt es keine Entscheidung. Annahme: keine Ausnahme nach § 37. -/
theorem frage_stmk_1_september : pflicht musterKind = .beginntIn 2025 := by
  decide

open AustrianLawLean.StmkKBBG.Besuchspflicht in
/-- **Frage:** Reicht es in der Steiermark, wenn ein besuchspflichtiges Kind die Einrichtung nur an vier Tagen pro Woche für
insgesamt 20 Stunden besucht?
**Antwort:** Nein. § 38 Abs 1 verlangt in der Steiermark fünf Tage pro Woche. Anderes gilt, wenn eine Ausnahme bewilligt ist,
etwa für Tageseltern oder häusliche Erziehung (§ 37 Abs 1 Z 5 und 6). -/
theorem frage_stmk_vier_tage : umfang 4 20 = false := by
  decide

/-! ## Burgenland -/

open AustrianLawLean.BgldKBBG.Besuchspflicht in
/-- **Frage:** Ist ein Kind mit Hauptwohnsitz im Burgenland, das am 1. September 2020 geboren und im Folgejahr schulpflichtig
wird, im Kindergartenjahr 2025 besuchspflichtig?
**Antwort:** Ja. Das Kind hat das fünfte Lebensjahr mit Ablauf des 31. August 2025 vollendet (§ 24 Abs 4). So zählt der VwGH das Alter (95/08/0240, zu einem
anderen Gesetz); zu diesem Gesetz gibt es keine Entscheidung. Annahme: die
Schulpflicht im Folgejahr ist gegeben und keine Ausnahme nach Abs 6 ist bewilligt. -/
theorem frage_bgld_1_september : pflichtig musterKindErsterSeptember 2025 = true := by
  decide

open AustrianLawLean.BgldKBBG.Besuchspflicht in
/-- **Frage:** Muss ein Kind mit Hauptwohnsitz im Burgenland, das am 15. Oktober 2020 geboren ist und 2027 schulpflichtig wird,
schon im Kindergartenjahr 2025 besuchen?
**Antwort:** Nein. Das fünfte Lebensjahr ist erst mit Ablauf des 14. Oktober 2025 vollendet, also nach dem 31. August 2025; pflichtig ist
es im Kindergartenjahr 2026 (ab dem ersten Montag im September 2026, § 16 Abs 1). -/
theorem frage_bgld_15_oktober :
    pflichtig ⟨true, ⟨2020, 10, 15⟩, false, false⟩ 2025 = false ∧
    pflichtig ⟨true, ⟨2020, 10, 15⟩, true, false⟩ 2026 = true := by
  decide

open AustrianLawLean.BgldKBBG.Besuchspflicht in
/-- **Frage:** Genügt im Burgenland eine Festlegung der Besuchspflicht an vier Tagen pro Woche für 20 Stunden?
**Antwort:** Ja. § 24 Abs 9 verlangt mindestens vier Tage und mindestens 20 Stunden; das sind Untergrenzen. Ob mehr
festgelegt werden darf, prüft das Modell nicht. -/
theorem frage_bgld_umfang : umfangZulaessig 4 20 = true := by
  decide

end AustrianLawLean.Fragen.Kinderbetreuung

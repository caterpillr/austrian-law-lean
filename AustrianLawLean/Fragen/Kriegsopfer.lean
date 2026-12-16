import AustrianLawLean.KOVG.Minderung
import AustrianLawLean.KOVG.Rente
import AustrianLawLean.KOVG.RenteAllaussagen
import AustrianLawLean.OFG.Anspruch
import AustrianLawLean.OFG.Leistungen

/-!
# Fragen: Kriegsopferversorgung und Opferfürsorge

Beispielfragen an die Module `KOVG/Minderung.lean`, `KOVG/Rente.lean`, `KOVG/RenteAllaussagen.lean`, `OFG/Anspruch.lean` und `OFG/Leistungen.lean`.
Die Antworten gelten im Modell (siehe Dateikopf der Module, besonders die als Lesart markierten Stufenregeln und die
Lesart der Vermutung nach § 11 Abs 2 OFG). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kriegsopfer

/-! ## Kriegsopferversorgung und Opferfürsorge -/

open AustrianLawLean.KOVG.Rente in
/-- **Frage:** Im Kriegsdienst habe ich eine Gesundheitsschädigung erlitten, die als Dienstbeschädigung nach dem KOVG anerkannt
ist. Die Minderung der Erwerbsfähigkeit beträgt 15 vH. Bekomme ich deshalb Grundrente?
**Antwort:** Nein. Nach § 9 Abs 1 KOVG gilt 15 vH als Stufe 20 vH, aber diese Mitumfassung gilt nicht für den
Grundrentenanspruch; die Grundrente beginnt bei 20 vH (§ 7 Abs 1). -/
theorem frage_fuenfzehn_keine_grundrente : grundrentenProzent 15 = none := by decide

open AustrianLawLean.KOVG.Rente in
/-- **Frage:** Meine Minderung der Erwerbsfähigkeit ist als 30 vH festgestellt. Bekomme ich 20 Prozent der Grundrente für
erwerbsunfähige Schwerbeschädigte?
**Antwort:** Ja. Nach § 11 Abs 1 KOVG berechnet sich die Grundrente bei 30 vH aus 20 vH des Betrags für erwerbsunfähige
Schwerbeschädigte (der Betrag selbst ist hier nicht modelliert). -/
theorem frage_dreissig_zwanzig : grundrentenProzent 30 = some 20 := by decide

open AustrianLawLean.KOVG.Rente in
/-- **Frage:** Ich habe 70 vH Minderung der Erwerbsfähigkeit, ein anderer Beschädigter 80 vH. Heißt das 60 Prozent für mich
und 80 Prozent für ihn?
**Antwort:** Ja. Nach § 11 Abs 1 KOVG ist der Hundertsatz bei 70 vH 60 vH, bei 80 vH 80 vH. Der Sprung von 70 auf 80 vH ist
größer als die Schritte davor; das ist so im Gesetz angelegt. -/
theorem frage_siebzig_achtzig : prozentVon 70 = some 60 ∧ prozentVon 80 = some 80 := by decide

open AustrianLawLean.OFG.Anspruch in
/-- **Frage:** Ich war 1944 zehn Monate aus politischen Gründen in Haft, ohne besonders schwere körperliche oder seelische
Leiden. Bin ich deshalb als Opfer anerkannt?
**Antwort:** Ja, als Opfer der politischen Verfolgung nach § 1 Abs 2 lit b OFG (Verlust der Freiheit von mindestens drei
Monaten, wenn die Haft als Verfolgungsmaßnahme gilt). Als Kampfopfer nach
§ 1 Abs 1 lit e mit Amtsbescheinigung reichen zehn Monate ohne schwere Leiden nicht. -/
theorem frage_zehn_monate_haft :
    lit1e { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 10, schwereLeiden := .nein } = .nein ∧
    abs2b { beispielGesund with ereignis := ⟨1944, 1, 1⟩, freiheitsverlustMonate := 10 } = .ja := by
  decide

open AustrianLawLean.OFG.Leistungen in
/-- **Frage:** Ich bin 75 Jahre alt, habe eine Amtsbescheinigung als Opfer und meine Minderung ist mit 10 vH festgestellt.
Bekomme ich eine Opferrente?
**Antwort:** Ja. Nach § 11 Abs 2 OFG gilt ab Vollendung des 75. Lebensjahres eine Minderung von 30 vH zu meinen Gunsten
(Lesart: die Vermutung wirkt nur, wenn sie günstiger ist). Daraus folgt die Grundrente zu 20 Prozent. -/
theorem frage_fuenfundsiebzig_opferrente : opferrentenProzent 75 10 true = some 20 := by decide

open AustrianLawLean.KOVG.Rente in
open AustrianLawLean.Grundlagen in
/-- **Frage:** Ich bin ein schwerbeschädigter Mann, geboren am 14. 12. 1966, und werde im Dezember 2026 sechzig. Bekomme ich die
Erhöhung der Grundrente nach § 11 Abs 2 KOVG schon im Dezember 2026?
**Antwort:** Nein. Die Erhöhung gilt vom Ersten des Monats an, der auf die Vollendung des 60. Lebensjahres folgt, hier ab
1. 1. 2027 (Lesart: Das Lebensjahr ist mit Ablauf des Vortags des Geburtstags vollendet; im Modell gilt dasselbe für jedes gültige Geburtsdatum,
`RenteAllaussagen.erhoeht_iff`). -/
theorem frage_sechzig_dezember : erhoeht ⟨1966, 12, 14⟩ ⟨2026, 12, 31⟩ true true = false ∧
    erhoeht ⟨1966, 12, 14⟩ ⟨2027, 1, 1⟩ true true = true := by decide

open AustrianLawLean.KOVG.Rente in
open AustrianLawLean.Grundlagen in
/-- **Frage:** Ich bin eine schwerbeschädigte Frau, geboren am 29. 2. 1968. Ab wann bekomme ich die Erhöhung der Grundrente?
**Antwort:** Im Modell ab 1. 3. 2023: Das 55. Lebensjahr ist im Modell am 28. 2. 2023 vollendet (kein 29. Februar im Jahr 2023), die
Erhöhung gilt vom Ersten des folgenden Monats. Für einen Mann mit demselben Geburtsdatum begänne sie fünf Jahre später, am 1. 3. 2028
(`RenteAllaussagen.beginn_frau_fuenf_frueher`). Das ist die Lesart des Modells für den Schalttag (Geburtstag am 28. 2.); mit dem 1. 3. als Geburtstag und Vollendung mit Ablauf des Vortags ergibt sich dasselbe Datum. -/
theorem frage_frau_schalttag : erhoehungBeginn ⟨1968, 2, 29⟩ false = ⟨2023, 3, 1⟩ ∧
    erhoehungBeginn ⟨1968, 2, 29⟩ true = ⟨2028, 3, 1⟩ := by decide

open AustrianLawLean.KOVG.Rente in
/-- **Frage:** Ich habe 22 vH Minderung der Erwerbsfähigkeit. Welchen Hundertsatz der Grundrente bekomme ich?
**Antwort:** Offen: Das Modell kennt dafür keinen Hundertsatz (`none`), weil § 9 Abs 1 KOVG im Wortlaut nur den Wert fünf unter
einer Stufe mitumfasst; ob der VwGH (2001/09/0097) weiter aufrundet, ist eine Spannung (`KOVG/Minderung.lean`). Beschädigtenrente
als solche gibt es ab 20 vH (§ 7 Abs 1). -/
theorem frage_zweiundzwanzig_offen : grundrentenProzent 22 = none ∧
    AustrianLawLean.KOVG.Minderung.rentenAnspruch 22 = true := by decide

end AustrianLawLean.Fragen.Kriegsopfer

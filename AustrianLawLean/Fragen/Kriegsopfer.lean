import AustrianLawLean.KOVG.Minderung
import AustrianLawLean.KOVG.Rente
import AustrianLawLean.OFG.Anspruch
import AustrianLawLean.OFG.Leistungen

/-!
# Fragen: Kriegsopferversorgung und Opferfürsorge

Beispielfragen an die Module `KOVG/Minderung.lean`, `KOVG/Rente.lean`, `OFG/Anspruch.lean` und `OFG/Leistungen.lean`.
Die Antworten gelten im Modell (siehe Dateikopf der Module, besonders die als Lesart markierten Stufenregeln und die
Lesart der Vermutung nach § 11 Abs 2 OFG). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kriegsopfer

/-! ## Kriegsopferversorgung und Opferfürsorge -/

open AustrianLawLean.KOVG.Rente in
/-- **Frage:** Bei meinem Präsenzdienst habe ich eine Gesundheitsschädigung erlitten, die als Dienstbeschädigung anerkannt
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
Monaten, wenn die Haft als Verfolgungsmaßnahme gilt); dann gibt es einen Opferausweis (§ 4 Abs 3). Als Kampfopfer nach
§ 1 Abs 1 lit e mit Amtsbescheinigung reichen zehn Monate ohne schwere Leiden nicht. -/
theorem frage_zehn_monate_haft :
    lit1e { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 10, schwereLeiden := .nein } = .nein ∧
    anerkannt { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 10, freiheitsverlustMonate := 10, schwereLeiden := .nein } = .ja := by
  decide

open AustrianLawLean.OFG.Leistungen in
/-- **Frage:** Ich bin 75 Jahre alt, habe eine Amtsbescheinigung als Opfer und meine Minderung ist mit 10 vH festgestellt.
Bekomme ich eine Opferrente?
**Antwort:** Ja. Nach § 11 Abs 2 OFG gilt ab Vollendung des 75. Lebensjahres eine Minderung von 30 vH zu meinen Gunsten
(Lesart: die Vermutung wirkt nur, wenn sie günstiger ist). Daraus folgt die Grundrente zu 20 Prozent. -/
theorem frage_fuenfundsiebzig_opferrente : opferrentenProzent 75 10 true = some 20 := by decide

end AustrianLawLean.Fragen.Kriegsopfer

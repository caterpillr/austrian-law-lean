import AustrianLawLean.KOVG.Leistungsbetrag
import AustrianLawLean.KOVG.Pflegezulage
import AustrianLawLean.KOVG.Schwerstbeschaedigt
import AustrianLawLean.KOVG.Zusatzrente
import AustrianLawLean.KOVG.Minderung
import AustrianLawLean.KOVG.Rente
import AustrianLawLean.KOVG.RenteAllaussagen
import AustrianLawLean.OFG.Anspruch
import AustrianLawLean.OFG.Leistungen

/-!
# Fragen: Kriegsopferversorgung und Opferfürsorge

Beispielfragen an die Module `KOVG/Minderung.lean`, `KOVG/Rente.lean`, `KOVG/RenteAllaussagen.lean`, `KOVG/Leistungsbetrag.lean`, `KOVG/Zusatzrente.lean`,
`KOVG/Pflegezulage.lean`, `KOVG/Schwerstbeschaedigt.lean`, `OFG/Anspruch.lean` und `OFG/Leistungen.lean`.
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

open AustrianLawLean.KOVG.Leistungsbetrag in
/-- **Frage:** Ich bin ein schwerbeschädigter Mann, geboren am 14. 12. 1966, beziehe seit 2000 eine Grundrente und werde im
Dezember 2026 sechzig. Bekommt meine Grundrente ab Jänner 2027 die Erhöhung nach § 11 Abs 2 KOVG?
**Antwort:** Nein. Seit 1. 2. 2017 erfolgen keine Erhöhungen der Zulage zur Grundrente nach § 11 Abs 2 und 3 mehr
(§ 113j Abs 1 Z 4; nach den Materialien gilt das für eine zuerkannte Grundrente). -/
theorem frage_sechzig_dezember : erhoehtAbs2 ⟨1966, 12, 14⟩ ⟨2000, 1, 1⟩ ⟨2027, 1, 1⟩ true (some ⟨2000, 1, 1⟩) = false := by decide

open AustrianLawLean.KOVG.Leistungsbetrag in
/-- **Frage:** Ich bin eine schwerbeschädigte Frau, geboren am 29. 2. 1968, und habe die Grundrente seit 2000. Bekomme ich
die Erhöhung nach § 11 Abs 2 KOVG, deren Voraussetzungen mit 55 (ab 1. 3. 2023) erfüllt wären?
**Antwort:** Nein (§ 113j Abs 1 Z 4: keine Erhöhungen mehr seit 1. 2. 2017). Anders, wenn Ihnen die Grundrente erstmals
ab dem 1. 3. 2023 oder später zuerkannt wird und die Erhöhung bei Ihnen noch nie angewendet wurde: Dann gebührt sie
(§ 113j Abs 1 Z 6). -/
theorem frage_frau_schalttag : erhoehtAbs2 ⟨1968, 2, 29⟩ ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ false (some ⟨2000, 1, 1⟩) = false ∧
    erhoehtAbs2 ⟨1968, 2, 29⟩ ⟨2024, 1, 1⟩ ⟨2026, 1, 1⟩ false (some ⟨2024, 1, 1⟩) = true := by decide

open AustrianLawLean.KOVG.Rente in
/-- **Frage:** Ich habe 22 vH Minderung der Erwerbsfähigkeit. Welchen Hundertsatz der Grundrente bekomme ich?
**Antwort:** Offen: Das Modell kennt dafür keinen Hundertsatz (`none`), weil § 9 Abs 1 KOVG im Wortlaut nur den Wert fünf unter
einer Stufe mitumfasst; ob der VwGH (2001/09/0097) weiter aufrundet, ist eine Spannung (`KOVG/Minderung.lean`). Beschädigtenrente
als solche gibt es ab 20 vH (§ 7 Abs 1). -/
theorem frage_zweiundzwanzig_offen : grundrentenProzent 22 = none ∧
    AustrianLawLean.KOVG.Minderung.rentenAnspruch 22 = true := by decide

open AustrianLawLean.KOVG.Leistungsbetrag in
/-- **Frage:** Ich beziehe seit Jahren eine Beschädigtenrente nach dem KOVG. Kann ich heute noch eine Zusatzrente
beantragen?
**Antwort:** Nein. Wer schon Ansprüche geltend gemacht hat, kann seit 1. 2. 2017 sonstige Rentenleistungen nicht mehr
beantragen (§ 113j Abs 1 Z 5). -/
theorem frage_zusatzrente_nachtraeglich : antragMoeglich .zusatzrente true ⟨2026, 12, 25⟩ = false := by decide

open AustrianLawLean.KOVG.Leistungsbetrag in
/-- **Frage:** Mein Zustand hat sich verschlechtert. Kann ich noch eine Pflegezulage beantragen?
**Antwort:** Ja. Anträge auf Pflege- und Blindenzulage, Grundrente und Diätkostenzuschuss bleiben möglich (§ 113j Abs 1
Z 5 Satz 1); ob die Voraussetzungen des § 18 vorliegen, ist damit nicht gesagt. -/
theorem frage_pflege_noch : antragMoeglich .pflegeOderBlindenzulage true ⟨2026, 12, 25⟩ = true := by decide

open AustrianLawLean.KOVG.Pflegezulage in
/-- **Frage:** Mir fehlen beide Oberarme (Exartikulation). Die Verluste stammen von der
Dienstbeschädigung, ein weiteres Leiden gibt es nicht. Muss für die Pflegezulage noch geprüft werden, ob ich hilflos
bin, und wie hoch ist sie 2026 bei neuer Zuerkennung?
**Antwort:** Nein. Die Aufzählung des § 18 Abs 3 gilt ohne Rücksicht auf die Auswirkungen auf die Hilflosigkeit (VwGH
95/09/0120): Stufe IV, 2 575,30 € monatlich (BGBl. II Nr. 247/2025). -/
theorem frage_pflege_drei :
    AustrianLawLean.KOVG.Pflegezulage.pflegeGliedmassen ⟨2026, 1, 1⟩ 3 false = some .IV ∧
    pflegezulageCent ⟨2026, 1, 1⟩ .IV = some 257530 := by decide

open AustrianLawLean.KOVG.Schwerstbeschaedigt in
/-- **Frage:** Ich beantrage erstmals Leistungen, bin erwerbsunfähig und beziehe weder Pflege- noch Blindenzulage; meine
    Dienstbeschädigungen ergeben zusammen die Summe 125. Bekomme ich die Schwerstbeschädigtenzulage?
**Antwort:** Offen. Das Gesetz verlangt, dass die Summe 130 erreicht, erklärt aber § 9 Abs 1 (Mitumfassung des um fünf
geringeren Werts) für entsprechend anwendbar, ohne zu sagen, ob auf die Summe. -/
theorem frage_summe_125 : anspruch ⟨2026, 1, 1⟩ true [100, 25] 0 .keiner = some .offen := by decide

open AustrianLawLean.KOVG.Zusatzrente in
/-- **Frage:** Mein Sohn ist 20, kann sich wegen seines ernsthaft betriebenen Studiums noch nicht selbst erhalten und ist
nicht verheiratet. Gibt es für ihn im Erstantrag noch eine Familienzulage?
**Antwort:** Ja, wenn Sie schwerbeschädigt sind und Anspruch auf eine Zusatzrente haben. Für Kinder gebührt sie bis 18, mit Ausbildung sinngemäß nach § 41 Abs 1 Z 1 bis längstens 27 (§ 17
Abs 1 KOVG). -/
theorem frage_student_zwanzig : familienzulageKind ⟨2006, 3, 1⟩ ⟨2026, 12, 25⟩ true false false = some .ja := by decide

end AustrianLawLean.Fragen.Kriegsopfer

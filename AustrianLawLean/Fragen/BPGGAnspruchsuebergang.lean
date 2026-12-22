import AustrianLawLean.BPGG.AnspruchsuebergangNachlassAllaussagen

/-!
# Fragen: Pflegegeld, Übergang an Dritte, Vorschuss in der Familienhospizkarenz und Tod des Pflegebedürftigen

Beispielfragen an `BPGG/AnspruchsuebergangNachlassAllaussagen.lean` (und damit an `BPGG/AnspruchsuebergangNachlass.lean`). Die Antworten gelten im Modell
(siehe Dateikopf der Module), mit den Beträgen 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BPGGAnspruchsuebergang

open AustrianLawLean.BPGG.AnspruchsuebergangNachlass
open AustrianLawLean.BPGG.AnspruchsuebergangNachlassAllaussagen
open AustrianLawLean.BPGG.Pflegegeld (betrag betraege2026 Stufe)

/-- **Frage:** Der Pflegegeld-Entscheidungsträger macht den Übergang einer anrechenbaren Leistung geltend. Kann er mehr an sich ziehen, als die Leistung das Pflegegeld
gemindert hat?
**Antwort:** Nein. Der Übergang ist nie größer als die Minderung des Pflegegeldes und nie größer als der nachzuzahlende Betrag (§ 14a Abs 1 BPGG); der Rest der Nachzahlung
bleibt im Modell dem Bezieher (Folgerung, § 14a sagt dazu nichts). Annahme: Der Übergang wurde rechtzeitig geltend gemacht (sonst geht nichts über). -/
theorem frage_uebergang_nie_mehr :
    (∀ g m n, uebergang14a g m n ≤ m ∧ uebergang14a g m n ≤ n) ∧ uebergang14a true 9000 8000 = 8000 := by
  refine ⟨fun g m n => ⟨uebergang14a_le_minderung g m n, uebergang14a_le_nachzuzahlen g m n⟩, ?_⟩
  decide

/-- **Frage:** Mein Vater hat schon Pflegegeld der Stufe 4 und wird von mir in der Familienhospizkarenz gepflegt; er beantragt in einem laufenden Verfahren einen Vorschuss nach § 18a BPGG.
Hat er Anspruch auf einen Mindestbetrag als Vorschuss, auch wenn er daneben keine anrechenbare Leistung bezieht?
**Antwort:** Offen. Das Gesetz verlangt Vorschüsse „mindestens in Höhe des Pflegegeldes der Stufe 4“ und sagt, das zuerkannte Pflegegeld sei „zu berücksichtigen“, nicht wie. Im Modell (Lesart: Abzug
des Zuerkannten) ist der Mindestvorschuss null; ein höherer Vorschuss ist damit nicht ausgeschlossen (§ 18a Abs 3: ‚mindestens‘). Ohne Abzug stünde ihm der Betrag der Stufe 4 zu (nicht modelliert). Der Mindestvorschuss ist bei zuerkannter Stufe 3 bis 7 der Betrag der Stufe 4 abzüglich des Zuerkannten und der anrechenbaren Leistungen; bei Stufe 4
und höher ist das zuerkannte Pflegegeld schon so hoch, dass nichts bleibt (2026, jede anrechenbare Leistung). Annahme: Die Lesart des Modells, dass das Zuerkannte abgezogen
wird; das Gesetz sagt nur, es sei zu „berücksichtigen“. Bei Stufe 3 beträgt der Mindestvorschuss 295,90 Euro (abzüglich der anrechenbaren Leistung). -/
theorem frage_vorschuss_stufe_4 :
    (∀ a, mindestvorschuss betraege2026 .s4 (betrag betraege2026 .s4) a = 0) ∧
    mindestvorschuss betraege2026 .s3 (betrag betraege2026 .s3) 0 = 29590 := by
  refine ⟨fun a => mindestvorschuss_2026_ab_stufe_4 .s4 (by decide) a, ?_⟩
  decide

/-- **Frage:** Meine Mutter ist gestorben. Ich habe sie überwiegend und unentgeltlich gepflegt, mein Bruder, der sich nur an den Kosten beteiligt hat, hat ebenfalls rechtzeitig einen Antrag auf das offene
Pflegegeld gestellt. Bekommen wir beide es?
**Antwort:** Nein, im Modell bekomme ich es allein. Wer als natürliche Person überwiegend ohne angemessenes Entgelt gepflegt hat (Z 1), geht den anderen Berechtigten vor (§ 19 Abs 1 BPGG), und sein
Antrag genügt; weitere Anträge ändern nichts (`berechtigte_z1_vorrang`). Nicht geprüft ist der Vorrang der Personen in Familienhospizkarenz (§ 18a Abs 5). Annahmen: Es gibt nur eine solche Person, und der Antrag ist binnen sechs Monaten nach dem Tod gestellt. Hätte ich nicht beantragt, gibt das Modell `offen`, weil
das Ausgangsmodul diesen Fall nicht entscheidet. Nach dem Wortlaut liegt der Nachlass nahe (Beteiligte teilen nur, wenn ein Überwiegen nicht vorliegt; dann wäre Abs 2 anzuwenden); diese Lesart ist nicht modelliert. -/
theorem frage_pflegender_allein :
    berechtigte [person 1 true true false true true, person 2 true false false true true] = .personen [1] ∧
    berechtigte [person 1 true true false true false, person 2 true false false true true] = .offen := by
  decide

end AustrianLawLean.Fragen.BPGGAnspruchsuebergang

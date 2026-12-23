import AustrianLawLean.Grundlagen.Fristende

/-!
# Regelmäßige Überprüfung: Stichtag, Abstand und drei Monate Überschreitung

Die Aufzugsgesetze von Wien, Kärnten und Tirol und die Aufzugsverordnungen von Oberösterreich und Niederösterreich rechnen
gleich: Die Überprüfung richtet sich nach einem Stichtag, die Abstände dürfen um höchstens drei Monate überschritten
werden, der Stichtag bleibt dabei unberührt. Die Zitate und die Abstände stehen in den Modulen der Länder.

## Ende an einem freien Tag (offen; Art 5 EuFrÜb nur als Analogie)

Die Gesetzestexte ordnen nicht an, was gilt, wenn das Ende auf einen freien Tag fällt. Das Ergebnis dort ist `offen`
(`Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`): „ja“ bis zum rechnerischen Ende, „nein“ erst nach dem
verschobenen Ende, dazwischen „offen“.

Art 5 EuFrÜb (Zitat in `Grundlagen/Fristende`) verlängert eine Frist, vor deren Ablauf eine Handlung vorzunehmen ist, bis zum
nächsten Werktag. Der VwGH wendet ihn auf materiell-rechtliche Fristen an:
* VwGH 96/08/0261 (30. Mai 2001): »Auf die gemäß § 34 Abs. 2 ASVG zu vereinbarende materiell-rechtliche Frist kommt Art. 5 des
  Europäischen Übereinkommens über die Berechnung von Fristen, BGBl. Nr. 254/1983, zur Anwendung«.
* VwGH 95/18/0786 (14. Dezember 1995): bei einer materiell-rechtlichen Frist »kommt zwar nicht die nur für
  verfahrensrechtliche Fristen geltende Bestimmung des § 33 Abs. 2 AVG, wohl aber Art. 5 des Europäischen Übereinkommens über die
  Berechnung von Fristen«.

Beide Entscheidungen betreffen andere Fristen (Beitragsnachweis, Verlängerungsantrag). Die Übertragung auf die Prüffrist ist
eine **Analogie**; das Modell stützt darauf keine Antwort. Art 5 nennt Samstage, Sonntage und gesetzliche Feiertage, nicht den
Karfreitag und nicht den 24. Dezember.
-/

namespace AustrianLawLean.Grundlagen.Pruefabstand

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Überschreitung der Frist: höchstens drei Monate. -/
def toleranzMonate : Nat := 3

/-- Der `k`-te Stichtag nach dem ersten, bei einem Abstand von `monate` Monaten: gerechnet vom ersten Stichtag, nicht vom Tag
    der Überprüfung (Lesart, damit eine Klemmung am Monatsende nicht weiterwirkt). -/
def naechsterStichtag (erster : Datum) (monate k : Nat) : Datum :=
  erster.plusMonate (k * monate)

/-- Ist eine Überprüfung am Tag `tag` zum fälligen Stichtag noch rechtzeitig: bis drei Monate danach „ja“, nach dem auf den
    nächsten Werktag verschobenen Ende „nein“, dazwischen `offen`. -/
def rechtzeitigZumStichtag (stichtag tag : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (stichtag.plusMonate toleranzMonate) tag

/-- Bis zum rechnerischen Ende der Überschreitung ergibt sich nie „nein“, für jeden Stichtag und jeden Tag. -/
theorem nie_nein_bis_zum_rechnerischen_ende (s t : Datum) (h : t.toTag ≤ (s.plusMonate toleranzMonate).toTag) :
    rechtzeitigZumStichtag s t ≠ .nein := by
  unfold rechtzeitigZumStichtag rechtzeitigMitOderOhneVerschiebung Ende.aus Ende.rechtzeitig
  split
  · rename_i x he
    split at he
    · cases he; simp [Wertung.ofBool, h]
    · cases he
  · rename_i f sp he
    split at he
    · cases he
    · cases he; simp [h]

example : rechtzeitigZumStichtag ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ ≠ .nein :=
  nie_nein_bis_zum_rechnerischen_ende ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ (by decide +kernel)

/-- Ende am Karfreitag (26. März 2027): am Tag selbst rechtzeitig, die Tage danach offen. -/
example : rechtzeitigZumStichtag ⟨2026, 12, 26⟩ ⟨2027, 3, 26⟩ = .ja := by decide +kernel
example : rechtzeitigZumStichtag ⟨2026, 12, 26⟩ ⟨2027, 3, 29⟩ = .offen := by decide +kernel

/-- Der zweite Folgestichtag bei sechs Monaten liegt ein Jahr nach dem ersten. -/
example : naechsterStichtag ⟨2026, 8, 31⟩ 6 2 = ⟨2027, 8, 31⟩ := by decide

end AustrianLawLean.Grundlagen.Pruefabstand

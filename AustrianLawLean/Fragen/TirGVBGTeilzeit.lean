import AustrianLawLean.TirGVBG.Mehrleistung
import AustrianLawLean.TirGVBG.Herabsetzung
import AustrianLawLean.TirGVBG.Zuwendungen

/-!
# Fragen: Teilzeit, Überstunden und Zuwendungen für Gemeindebedienstete in Tirol

Beispielfragen an die Module zum Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Vertragsbedienstete der Tiroler Gemeinden
außer Innsbruck und der Gemeindeverbände). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft.
Siehe README.
-/

-- Modultabelle: G-VBG 2012 Tirol: elf Fragen zu Überstunden, Teilzeit, Sonderzahlung, Jubiläum, Treueabgeltung und Sterbegeld | `frage_tir_sonntag_zeitausgleich`, `frage_tir_altersteilzeit_2027`

namespace AustrianLawLean.Fragen.TirGVBGTeilzeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TirGVBG

/-- **Frage:** Ich arbeite bei einer Tiroler Gemeinde. Bekomme ich für Sonntagsüberstunden Zeitausgleich? **Antwort:** Nein, nach § 29 Abs 4 des Tiroler G-VBG sind Überstunden an Sonn- und Feiertagen nicht durch Freizeit
auszugleichen; sie werden abgegolten. Das gilt für Überstunden seit 2022; für Ärztinnen und Ärzte an Krankenanstalten gilt Abs 4 nicht. -/
theorem frage_tir_sonntag_zeitausgleich :
    Mehrleistung.artMoeglich ⟨2026, 12, 27⟩ .keiner true .freizeit15 = some false ∧
      Mehrleistung.artMoeglich ⟨2026, 12, 27⟩ .keiner true .abgeltung = some true := by decide

/-- **Frage:** Ich habe in einer Tiroler Gemeinde ohne Anordnung länger gearbeitet und das erst zehn Tage später schriftlich
gemeldet. Ich war nicht verhindert. Zählt das als Überstunde? **Antwort:** Nein, in Tirol müssen Sie die Überstunden spätestens innerhalb einer Woche melden (§ 29 Abs 1 lit d G-VBG).
Länger dürfen Sie nur brauchen, wenn Sie ohne eigenes Verschulden verhindert waren, und das waren Sie nicht. -/
theorem frage_tir_meldung_zu_spaet :
    Mehrleistung.meldungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 12⟩ 0 = some .nein ∧
      Mehrleistung.gleichgehalten
        { gleitzeit := false, nichtErreichbar := .ja, unverzueglich := .ja, unvermeidbar := .ja } .nein = .nein := by
  decide +kernel

/-- **Frage:** Kann ich 2027 in einer Tiroler Gemeinde viereinhalb Jahre Altersteilzeit vereinbaren? **Antwort:** Nein, viereinhalb Jahre gibt es in Tirol nur bei Beginn 2026. Bei Beginn 2027 sind es höchstens vier Jahre,
und nur, wenn Sie am Ende das Regelpensionsalter erreichen (§ 32a Abs 1a G-VBG). -/
theorem frage_tir_altersteilzeit_2027 :
    Herabsetzung.hoechstdauerMonate ⟨2027, 3, 1⟩ true = some 48 ∧ Herabsetzung.hoechstdauerMonate ⟨2027, 3, 1⟩ false = some 36 ∧
      Herabsetzung.altersteilzeit ⟨2027, 3, 1⟩ Herabsetzung.musterAlter = some .nein := by decide

/-- **Frage:** Ich pflege meine Mutter mit Pflegegeld der Stufe 2; sie ist nicht dement. Habe ich Anspruch auf Pflegeteilzeit bei
meiner Tiroler Gemeinde? **Antwort:** Nein, in Tirol verlangt § 32c Abs 1 G-VBG Stufe 3. Bei Demenz oder Minderjährigkeit genügt jede Stufe. -/
theorem frage_tir_pflegestufe2 :
    Herabsetzung.pflege ⟨2026, 12, 27⟩ { Herabsetzung.musterPflege with stufe := 2 } = some .nein := by decide

/-- **Frage:** Mein Kind wird bald acht. Kann ich meine Herabsetzung für die Betreuung bei der Tiroler Gemeinde bis zum achten
Geburtstag selbst laufen lassen? **Antwort:** Nein, im Tiroler Gemeindedienst läuft sie längstens bis zum Ablauf des achten Lebensjahres, also bis zum
Tag vor dem achten Geburtstag (§ 32 Abs 2 G-VBG; Geburtstag hier 10. Mai 2028). Für behinderte Kinder mit erhöhter Familienbeihilfe
gilt diese Grenze nicht. -/
theorem frage_tir_kind_achter_geburtstag :
    Herabsetzung.kind ⟨2026, 4, 1⟩ { Herabsetzung.musterKind with ende := ⟨2028, 5, 10⟩ } = some .nein ∧
      Herabsetzung.kind ⟨2026, 4, 1⟩ Herabsetzung.musterKind = some .ja := by decide +kernel

/-- **Frage:** Ich will ab Oktober 2026 für eine Weiterbildung meine 40 Stunden bei der Tiroler Gemeinde auf 30 senken. Geht das bei
einer Zusage der Gemeinde? **Antwort:** Ja, das geht, wenn die Tiroler Gemeinde zustimmt; einen Anspruch darauf haben Sie nicht. Sie müssen ein Jahr
dort sein, seit sechs Monaten gleich viel arbeiten und mehr als geringfügig verdienen. Die Weiterbildung muss passen, und es dürfen keine
wichtigen dienstlichen Interessen entgegenstehen. Nötig sind eine schriftliche Vereinbarung für vier Monate bis zwei Jahre und keine
laufende Pensionsteilzeit. Hatten Sie schon einmal Bildungsteilzeit, müssen seit deren Antritt vier Jahre vorbei sein (§ 32d G-VBG). -/
theorem frage_tir_bildungsteilzeit :
    Herabsetzung.bildungsteilzeit ⟨2026, 10, 1⟩ Herabsetzung.musterBildung = some .ja := by decide +kernel

/-- **Frage:** Ich habe 40 Dienstjahre und gehe in Pension. Kann die Tiroler Gemeinde mir die Jubiläumszuwendung für 45 Jahre
geben? **Antwort:** Ja, beim Ausscheiden nach mindestens 40 Dienstjahren kann die Tiroler Gemeinde Ihnen 100 Prozent von Monatsentgelt und
Kinderzulage zahlen (§ 65 Abs 1 G-VBG). Ob Sie beim Ausscheiden nach 40 Jahren einen Anspruch darauf haben, ist offen. -/
theorem frage_tir_jubilaeum_40 :
    Zuwendungen.jubilaeumsProzent ⟨2026, 12, 1⟩ 40 true = some 100 ∧
      Zuwendungen.jubilaeumsProzent ⟨2026, 12, 1⟩ 39 true = some 0 ∧
      Zuwendungen.jubilaeumsAnspruch ⟨2026, 12, 1⟩ 40 true .nein = some .offen := by decide

/-- **Frage:** Meine Tiroler Gemeinde sagt, die Jubiläumszuwendung zum 35. Dienstjubiläum sei nur eine „Kann“-Leistung. Darf sie
sie mir einfach verweigern? **Antwort:** Nein, der Oberste Gerichtshof (8 ObA 67/12d) lässt das bei Tiroler Gemeinden grundsätzlich nur zu, wenn objektive
Gründe einen Vertrauensverlust rechtfertigen, der Sie der Belohnung unwürdig macht. -/
theorem frage_tir_jubilaeum_kann :
    Zuwendungen.jubilaeumsAnspruch ⟨2026, 12, 1⟩ 35 false .nein = some .ja ∧
      Zuwendungen.jubilaeumsAnspruch ⟨2026, 12, 1⟩ 35 false .ja = some .nein := by decide

/-- **Frage:** Ich habe meine Alterspension um 50 Monate hinausgeschoben und kündige jetzt bei der Tiroler Gemeinde. Bekomme ich 340
Prozent Treueabgeltung? Ich bin so lange im Dienst geblieben. **Antwort:** Nein, die Tiroler Treueabgeltung beträgt höchstens 300 Prozent des Gehalts der Gehaltsstufe 2 der Dienstklasse V
(§ 65a G-VBG; bei Teilzeit nur der Anteil, § 49). Das erreichen Sie schon nach 42 Monaten; das gilt für Beendigungen seit 2026. -/
theorem frage_tir_treueabgeltung :
    Zuwendungen.treueProzent ⟨2026, 12, 31⟩ 50 50 true = some 300 ∧ Zuwendungen.treueProzent ⟨2026, 12, 31⟩ 42 42 true = some 300 := by
  decide

/-- **Frage:** Ich habe am 16. September bei einer Tiroler Gemeinde angefangen. Bekomme ich das ganze Monatsentgelt für September?
**Antwort:** Nein, in Tirol bekommen Sie nur den Anteil nach Kalendertagen, hier die Hälfte von 30 Tagen (§ 50 Abs 4 G-VBG). Dass
durch die Tage des Monats geteilt wird, ist eine Lesart. -/
theorem frage_tir_september :
    Zuwendungen.monatsanteil 300000 2026 9 ⟨2026, 9, 16⟩ ⟨2030, 1, 1⟩ = some 150000 := by decide +kernel

/-- **Frage:** Bekommt meine Lebensgefährtin das Sterbegeld, wenn ich als Vertragsbediensteter einer Tiroler Gemeinde sterbe und
keine Kinder habe? **Antwort:** Ja, in Tirol steht sie seit 2025 neben Ehegatten und eingetragenen Partnern (§ 99 G-VBG). Wie hoch das Sterbegeld ist, sagt
diese Antwort nicht. -/
theorem frage_tir_sterbegeld :
    Zuwendungen.sterbegeld ⟨2026, 12, 27⟩ true false = some .partner := by decide

end AustrianLawLean.Fragen.TirGVBGTeilzeit

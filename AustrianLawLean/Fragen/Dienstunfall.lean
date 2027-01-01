import AustrianLawLean.BKUVG.Dienstunfall
import AustrianLawLean.BKUVG.Versehrtenrente
import AustrianLawLean.BKUVG.UvHinterbliebene

/-!
# Fragen: Dienstunfall in der Beamten-Unfallversicherung (B-KUVG)

Beispielfragen an die Modelle zu §§ 90, 101, 113 und 114 B-KUVG (Stand 1. Jänner 2027). Gemeint sind Personen, die nach dem B-KUVG unfallversichert sind.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Dienstunfall

open AustrianLawLean.BKUVG.Dienstunfall
open AustrianLawLean.Grundlagen

/-! ## Wann ein Unfall ein Dienstunfall ist -/

/-- **Frage:** Sie sind Beamtin in Österreich und bringen auf dem Weg zum Dienst Ihr Kind in den Kindergarten. Dabei verunglücken Sie. Ist das ein Dienstunfall?
    **Antwort:** Ja, wenn Sie für das Kind die Aufsichtspflicht haben (§ 90 Abs 2 Z 9 B-KUVG). Geschützt ist nur der Weg zum oder vom Dienst, auf dem Sie das Kind bringen oder abholen, nicht ein eigener Weg an einem freien Tag. -/
theorem frage_beamte_kindergartenweg : beurteilung { musterUnfall with kinderweg := true, aufsichtspflicht := true } = .dienstunfall .kinderwegAbs2Z9 := by decide

/-- **Frage:** Sie arbeiten in Österreich im Bundesdienst und stürzen auf dem Weg zum Arzt, den Sie dem Dienstgeber nicht angekündigt haben. Ist das ein Dienstunfall?
    **Antwort:** Nein, dieser Weg ist nur geschützt, wenn Sie den Besuch vorher bekanntgegeben haben (§ 90 Abs 2 Z 2 B-KUVG). Anders ist es bei einer Untersuchung, zu der Sie Gesetz, Versicherungsanstalt oder Dienstgeber verpflichten. Andere Gründe für den Schutz sind hier ausgeschlossen. -/
theorem frage_beamte_arztweg : beurteilung { musterUnfall with wegZuArzt := true } = .keinDienstunfall := by decide

/-- **Frage:** Sie arbeiten in Österreich zu Hause und stürzen in Ihrer Wohnung, als Sie etwas Privates erledigen. Ist das ein Dienstunfall?
    **Antwort:** Nein, in der eigenen Wohnung kommt es darauf an, dass Sie ausschließlich dienstlich handeln (OGH RS0133633). Anders kann es beim Weg zur Befriedigung eines lebenswichtigen Bedürfnisses sein. -/
theorem frage_homeoffice_privat : beurteilung { musterUnfall with inWohnung := true } = .keinDienstunfall := by decide

/-! ## Rente -/

/-- **Frage:** Nach einem Dienstunfall in Österreich ist Ihre Erwerbsfähigkeit um 15 Prozent gemindert. Bekommen Sie eine Versehrtenrente?
    **Antwort:** Nein, allein nicht, denn die Minderung muss mindestens 20 Prozent erreichen und über drei Monate hinaus andauern (§ 101 B-KUVG). Mit weiteren Schädigungen kann eine Gesamtrente in Betracht kommen (§ 108). -/
theorem frage_fuenfzehn_prozent (bgl kinder : Nat) :
    BKUVG.Versehrtenrente.entscheidung bgl 15 kinder true false = .keineRente .minderungZuGering := by
  simp [BKUVG.Versehrtenrente.entscheidung, BKUVG.Versehrtenrente.schwelle]

/-! ## Hinterbliebene -/

/-- **Frage:** Sie haben in Österreich erst nach dem Dienstunfall geheiratet, und Ihr Partner stirbt im ersten Ehejahr. Aus der Ehe gibt es kein Kind. Bekommen Sie eine Witwenrente aus der Unfallversicherung?
    **Antwort:** Nein, diese Ehe nach dem Unfall schließt den Anspruch im ersten Jahr aus (§ 114 B-KUVG). Mit einem gemeinsamen Kind wäre es anders. Stirbt Ihr Partner genau am ersten Hochzeitstag, ist die Frage offen. -/
theorem frage_ehe_nach_unfall :
    BKUVG.UvHinterbliebene.ausgeschlossen (.z 1) ⟨2026, 1, 10⟩ ⟨2026, 6, 1⟩ ⟨2027, 5, 31⟩ false = Wertung.Wertung.ja := by decide

/-- **Frage:** Ihr früherer Ehegatte, der Ihnen Unterhalt zahlen musste, ist am 12. Jänner 2027 in Österreich an den Folgen eines Dienstunfalls gestorben. Sie stellen den Antrag erst am 15. Juni 2027. Ab wann gebührt die Rente?
    **Antwort:** Erst ab 1. Juli 2027, weil der Antrag später als drei Monate nach dem Tod kommt (§ 113 Abs 2 B-KUVG). Die drei Monate endeten am 12. April 2027. Ohne Antrag gibt es die Rente nicht. -/
theorem frage_beamte_antrag_spaet :
    BKUVG.UvHinterbliebene.anfallBeiVerspaetung Fristende.Regel.zivilrecht Fristende.kalender2026 ⟨2027, 1, 12⟩ (some ⟨2027, 6, 15⟩) =
      some ⟨2027, 7, 1⟩ := by decide +kernel

end AustrianLawLean.Fragen.Dienstunfall

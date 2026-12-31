import AustrianLawLean.TirGlBG.Verfahren
import AustrianLawLean.BgldGlBG.Verfahren
import AustrianLawLean.KtnLGlBG.Verfahren
import AustrianLawLean.Grundlagen.LandesWebzugang

/-!
# Fragen: Gleichbehandlung im Landes- und Gemeindedienst (Tirol, Burgenland, Kärnten) und barrierefreie Websites

Beispielfragen an `TirGlBG/Verfahren.lean`, `BgldGlBG/Verfahren.lean`, `KtnLGlBG/Verfahren.lean` und
`Grundlagen/LandesWebzugang.lean`. Die Antworten setzen voraus, was die Frage als feststehend schildert. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.GleichbehandlungVerfahren

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.LandesWebzugang

/-- **Frage:** Sie sind Vertragsbedienstete des Landes Tirol und wären ohne Diskriminierung aufgestiegen, was 500 Euro mehr im Monat gebracht hätte. Bekommen Sie mindestens drei Monatsdifferenzen ersetzt?
    **Antwort:** Ja, mindestens 1.500 Euro, dazu eine Entschädigung für die persönliche Beeinträchtigung. Klagen Sie bei Gericht binnen sechs Monaten; die Frist läuft ab Ablauf des Tages, an dem Sie von der Ablehnung erfahren haben. Ein Schlichtungs- oder Kommissionsverfahren hemmt sie. Danach ist der Anspruch in der Regel verfristet (§§ 16 und 23 Abs 3 und 11 Tir. GlBG). -/
theorem frage_tirol_aufstieg :
    AustrianLawLean.TirGlBG.aufstiegErsatzTir .waereAufgestiegen 450000 400000 =
      some (.mindestens 150000) ∧
    AustrianLawLean.TirGlBG.vertragAufstiegRechtzeitigTir ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ .nein = some .ja := by
  decide +kernel

/-- **Frage:** Sie haben sich in Kärnten um eine höhere Planstelle beworben, wurden diskriminiert, aber jemand anderes war besser geeignet; die Differenz wären 500 Euro im Monat. Ist Ihr Ersatz auf drei Monate begrenzt?
    **Antwort:** Nein, 1.500 Euro (drei Monatsdifferenzen) sind das Mindeste. Die Frist ist sechs Monate ab Ablauf des Tages, an dem Sie von der Ablehnung erfahren haben: Vertragsbedienstete klagen bei Gericht, Beamtinnen und Beamte stellen den Antrag bei der Dienstbehörde. Danach ist es zu spät, außer ein Verfahren bei der Kommission hat die Frist gehemmt; bringen Sie den Antrag rechtzeitig ein (§ 22 Abs 2 Z 2, § 23 Abs 2 Z 2, § 32 Abs 2 Z 1 und § 33 K-LGlBG 2022). -/
theorem frage_kaernten_aufstieg :
    AustrianLawLean.KtnLGlBG.aufstiegErsatzKtn .bessereEignungAnderer 450000 400000 = some (.mindestens 150000) := by
  decide

/-- **Frage:** Sie sind Beamtin im Land Kärnten, und die Belästigung durch einen Kollegen hat am 2. März 2026 aufgehört. Können Sie im April 2027 noch Ansprüche geltend machen, ohne dass vorher ein Antrag auf ein Gutachten der Gleichbehandlungskommission gestellt wurde und die Kommission nicht von sich aus tätig war?
    **Antwort:** Nicht nach dem Kärntner Landes-Gleichbehandlungsgesetz 2022. Dafür gilt ein Jahr ab dem Ende der Belästigung (§ 34 K-LGlBG 2022), außer ein Verfahren hat die Frist gehemmt. Lassen Sie prüfen, ob andere Ansprüche offen sind, etwa nach dem ABGB gegen den Kollegen. -/
theorem frage_kaernten_belaestigung :
    AustrianLawLean.KtnLGlBG.beamtenRechtzeitigKtn .belaestigung ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 4, 1⟩ .nein =
      some .nein := by
  decide +kernel

/-- **Frage:** Sie sind Beamter im Burgenland, die Belästigung hat im November 2026 aufgehört. Sind zwei Jahre später noch Ansprüche möglich?
    **Antwort:** Ja, drei Jahre ab dem Ende der Belästigung (§ 32 Abs 9 Bgld. GADG). Ansprüche gegen das Land beantragen Sie bei der Dienstbehörde, Ansprüche gegen die belästigende Person klagen Sie bei Gericht ein, jeweils vor Fristablauf. -/
theorem frage_burgenland_belaestigung :
    AustrianLawLean.BgldGlBG.beamtenRechtzeitigBgld .belaestigung ⟨2026, 11, 2⟩ ⟨2026, 11, 2⟩ ⟨2028, 11, 2⟩ .nein =
      some .ja := by
  decide +kernel

/-- **Frage:** Sie arbeiten im Burgenland und wurden belästigt, haben davon aber erst drei Monate später erfahren. Können Sie drei Jahre und einen Monat nach der Belästigung noch die Gleichbehandlungskommission anrufen, wenn kein Verfahren die Frist gehemmt hat?
    **Antwort:** Das ist offen: Das Gesetz sagt „binnen drei Jahren“, aber nicht, ab wann. Stellen Sie den Antrag so bald wie möglich. Weist die Kommission ihn zurück, lassen Sie prüfen, ob andere Wege offen sind (§ 50 Abs 4 Bgld. GADG). -/
theorem frage_burgenland_kommission :
    AustrianLawLean.BgldGlBG.antragKommissionBgld (.belaestigung (some ⟨2026, 10, 5⟩)) ⟨2026, 10, 5⟩ ⟨2027, 1, 5⟩ ⟨2029, 11, 5⟩ .nein =
      some .offen := by
  decide +kernel

/-- **Frage:** Sie arbeiten im Landesdienst in Tirol und haben am 2. Juli 2026 von einer Verletzung des Gleichbehandlungsgebots erfahren. Kommt ein Antrag an die Gleichbehandlungskommission am 4. Jänner 2027 noch rechtzeitig?
    **Antwort:** Ja. Die sechs Monate enden an einem Samstag, daher zählt noch der folgende Montag (§ 42 Abs 2 Tir. GlBG; § 33 Abs 2 AVG, den § 43 Abs 1 für das Verfahren vor der Kommission anordnet). -/
theorem frage_tirol_kommission :
    AustrianLawLean.TirGlBG.antragKommissionTir .gebot ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ ⟨2027, 1, 4⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Sie haben als Bedienstete in Tirol am 11. Jänner 2027 eine Auskunft über die Entgelthöhen verlangt. Darf sich der Dienstgeber bis Mitte März Zeit lassen?
    **Antwort:** Nein. Die Auskunft ist binnen vier Wochen schriftlich zu geben (§ 11b Abs 2 Tir. GlBG). -/
theorem frage_tirol_auskunft :
    AustrianLawLean.TirGlBG.auskunftRechtzeitigTir .auskunft ⟨2027, 1, 11⟩ ⟨2027, 3, 15⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Sie arbeiten bei einer Gemeinde in Tirol mit 80 Bediensteten. Muss sie einen Bericht über das Entgeltgefälle zwischen Frauen und Männern erstellen?
    **Antwort:** Nein. Gemeinden mit weniger als 100 Bediensteten sind von der Berichtspflicht ausgenommen (§ 56 lit d Tir. GlBG). -/
theorem frage_tirol_bericht (jahr : Nat) :
    AustrianLawLean.TirGlBG.berichtPflichtTir (.gemeinde 80) jahr = .keiner :=
  AustrianLawLean.TirGlBG.kein_bericht_unter_100_tirol 80 jahr (by decide)

/-- **Frage:** Sie finden auf der Website eines Horts im Burgenland ein Dokument, das nicht barrierefrei ist und nichts mit der Online-Verwaltung zu tun hat. Muss der Hort es barrierefrei machen?
    **Antwort:** Nein. Inhalte von Horten sind im Burgenland ausgenommen, in Kärnten und Tirol gilt diese Ausnahme für Horte nicht (§ 59 Abs 1 Z 9 Bgld. GADG). -/
theorem frage_hort_website (d : Datum) :
    ausgenommen .burgenland { beispielInhalt d with einrichtung := .hort } = .ja ∧
    ausgenommen .kaernten { beispielInhalt d with einrichtung := .hort } = .nein ∧
    ausgenommen .tirol { beispielInhalt d with einrichtung := .hort } = .nein :=
  hort_nur_im_burgenland_ausgenommen d

/-- **Frage:** Sie melden einer Gemeinde in Kärnten, dass ihre Website nicht barrierefrei ist. Muss sie Ihnen binnen vier Wochen antworten?
    **Antwort:** Nein. In Kärnten hat sie dafür zwei Monate; vier Wochen sind es im Burgenland (§ 48 Abs 2 K-LGlBG 2022). -/
theorem frage_kaernten_website :
    antwortEnde .kaernten ⟨2027, 1, 4⟩ = ⟨2027, 3, 4⟩ ∧ antwortEnde .burgenland ⟨2027, 1, 4⟩ = ⟨2027, 2, 1⟩ := by
  decide +kernel

end AustrianLawLean.Fragen.GleichbehandlungVerfahren

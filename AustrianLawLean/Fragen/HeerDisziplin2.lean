import AustrianLawLean.HDG.Disziplinarstrafen
import AustrianLawLean.HDG.Rechtsmittel
import AustrianLawLean.HDG.Fuehrungsblatt

/-!
# Fragen: Bundesheer, Disziplinarstrafen und Rechtsmittel

Beispielfragen an die Module `HDG.Disziplinarstrafen`, `HDG.Rechtsmittel` und `HDG.Fuehrungsblatt` (Fassung am 31. Dezember 2026, bei Taten und Fristen ab 2027 mit dem Wehrdienstreformgesetz).
Die Fassungsgrenzen stehen in den Köpfen der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HeerDisziplin2

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.HDG.Disziplinarstrafen AustrianLawLean.HDG.Rechtsmittel AustrianLawLean.HDG.Fuehrungsblatt

/-- **Frage:** Sie sind beim Bundesheer in Österreich im Grundwehrdienst, und gegen Sie ist am 4. Jänner 2027 eine
    Disziplinarverfügung zugestellt worden. Sie gehören nicht dem Miliz- oder Reservestand an und haben nicht verzichtet. Reicht ein
    Einspruch am 11. Jänner 2027?
    **Antwort:** Ja. Die Einspruchsfrist beträgt eine Woche (§ 66 Abs 1 HDG 2014); am 12. Jänner wäre es zu spät. -/
theorem frage_einspruch_woche :
    einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ false none = .ja ∧
      einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ false none = .nein := by
  decide +kernel

/-- **Frage:** Sie haben in Österreich beim Bundesheer nach einer Disziplinarverfügung am 4. Jänner 2027 ausdrücklich auf den
    Einspruch verzichtet. Können Sie es sich am nächsten Tag anders überlegen?
    **Antwort:** Nein. Nach einem ausdrücklichen Verzicht ist der Einspruch nicht mehr zulässig (§ 66 Abs 1a HDG 2014). -/
theorem frage_einspruch_verzicht :
    einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 6⟩ false (some ⟨2027, 1, 5⟩) = .nein := by decide +kernel

/-- **Frage:** Ein Disziplinarerkenntnis Ihres Disziplinarkommandanten beim Bundesheer in Österreich wurde Ihnen am Freitag, 26. Februar 2027 zugestellt und Sie
    waren bei seiner Fällung im Milizstand. Ist die Beschwerde am Dienstag nach Ostern, dem 30. März 2027, noch rechtzeitig?
    **Antwort:** Ja. Im Milizstand beträgt die Frist vier Wochen; sie endete am Karfreitag und verlängert sich deshalb bis nach
    Ostern (§ 65 Abs 1 HDG 2014, § 33 Abs 2 AVG). -/
theorem frage_beschwerde_karfreitag :
    beschwerdeRechtzeitig false ⟨2027, 2, 26⟩ ⟨2027, 2, 26⟩ ⟨2027, 3, 30⟩ true = .ja := by decide +kernel

/-- **Frage:** Gegen Sie als Grundwehrdiener in Österreich wurde außerhalb eines Einsatzes 2027 ein Ausgangsverbot von drei vollen Tagen
    verhängt, das bis zur Entlassung nicht vollstreckt werden kann. Wird die Ersatzgeldstrafe höher als die höchste mögliche Geldbuße?
    **Antwort:** Ja. Sie beträgt 25 Prozent der Bemessungsgrundlage, die Geldbuße höchstens 15 Prozent (§§ 47 Abs 1, 50 Abs 4 HDG 2014).
    Dabei ist angenommen, dass alle drei Tage voll entzogen waren und nicht vollstreckt werden. -/
theorem frage_ersatz_drei_tage :
    ersatzgeldstrafe ⟨2027, 1, 5⟩ .grundwehr (.ausgangVoll 3) 100000 = some 25000 := by decide

/-- **Frage:** Müssen Sie in Österreich als Soldat für ein Disziplinarverfahren vor dem Kommandanten einen Kostenbeitrag zahlen?
    **Antwort:** Nein. Einen Kostenbeitrag gibt es nur im Senatsverfahren oder vor dem Bundesverwaltungsgericht gegen ein
    Erkenntnis der Bundesdisziplinarbehörde (§ 38 Abs 1 HDG 2014). -/
theorem frage_kosten_kommandant :
    kostenbeitrag ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ .kommandant .geldbusse 20000 = some 0 := by decide

/-- **Frage:** Die Bundesdisziplinarbehörde in Österreich verhängt für eine Tat vom Jänner 2027 eine Geldstrafe von 8.000 Euro gegen
    Sie. Kostet Sie das Verfahren höchstens 500 Euro?
    **Antwort:** Nein, nicht unbedingt. Der Kostenbeitrag an den Bund beträgt 10 Prozent der Strafe, höchstens 500 Euro (§ 38 Abs 1
    HDG 2014), aber einen selbst gewählten Verteidiger zahlen Sie zusätzlich (§ 38 Abs 3). -/
theorem frage_kosten_senat :
    kostenbeitrag ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ .senat .geldstrafe 800000 = some 50000 ∧
      verteidigerkosten false = .beschuldigter := by decide

/-- **Frage:** Darf in Österreich ein Soldat mit öffentlich-rechtlichem Dienstverhältnis außerhalb eines Einsatzes entlassen werden, obwohl eine hohe
    Geldstrafe für die Pflichtverletzung ausreichen würde?
    **Antwort:** Nein. Die Entlassung kommt nur in Betracht, wenn auch die höchste Geldstrafe nicht ausreicht (§§ 6 und 51 HDG 2014,
    VwGH Ra 2024/09/0033). -/
theorem frage_heerdisziplin2_entlassung : entlassungZulaessig false true .nein = .nein := by decide

/-- **Frage:** Bleibt eine Geldbuße beim Bundesheer in Österreich, rechtskräftig seit 2. März 2026 und bezahlt, für immer in Ihrem
    Führungsblatt?
    **Antwort:** Nein. Das Blatt ist nach Ablauf eines Jahres zu vernichten, hier ab 3. März 2027 (§ 8 Abs 2 HDG 2014). -/
theorem frage_fuehrungsblatt :
    zuVernichten ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ .geldbusse true = .ja := by decide +kernel

end AustrianLawLean.Fragen.HeerDisziplin2

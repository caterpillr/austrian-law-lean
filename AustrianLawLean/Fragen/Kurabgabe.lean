import AustrianLawLean.LandesAbg.KurabgabeBefreiung

/-!
# Fragen: steiermärkische Kurabgabe (§ 2 Kurabgabegesetz 1980)

**Keine Rechtsauskunft. Siehe README.**
-/

namespace AustrianLawLean.Fragen.Kurabgabe

open AustrianLawLean.LandesAbg.KurabgabeBefreiung

/-- **Frage:** Sie machen im Juli 2026 eine Kur in einem Kurort in der Steiermark und gehen ins Thermalbad, aber nie in den Kurpark. Sind Sie deshalb von der steirischen Kurabgabe befreit?
    **Antwort:** Nein. In der Steiermark befreit es nicht, wenn Sie nur einzelne Einrichtungen nicht benützen. Befreit ist, wer nachweist, dass er die Einrichtungen des Kurorts insgesamt nicht benützt. Bei einem Satz von 80 Cent zahlen Sie hier die vollen 80 Cent je Nacht. -/
theorem frage_nur_kurpark :
    kurabgabeNacht { beispielGast with nachweisNichtbenuetzung := .nein } 80 ⟨2026, 7, 2⟩ = .abgabe 8000 := by
  decide +kernel

/-- **Frage:** Die Pensionsversicherung übernimmt die gesamten Kosten Ihrer Kur in der Steiermark, Sie leisten nur die gesetzliche Zuzahlung und wohnen im Kurheim. Zahlen Sie weniger Kurabgabe?
    **Antwort:** Ja. In der Steiermark zahlen Sie dann um 20 % weniger, und die Zuzahlung schadet nicht. Bei einem Satz von 80 Cent sind das 64 Cent je Nacht. Ein bloßer Zuschuss der Versicherung reicht dagegen nicht. -/
theorem frage_zuzahlung :
    kurabgabeNacht { beispielGast with kostentraeger := .gesamteKosten, imHeim := true } 80 ⟨2026, 7, 2⟩ = .abgabe 6400 ∧
    kurabgabeNacht { beispielGast with kostentraeger := .zuschuss, imHeim := true } 80 ⟨2026, 7, 2⟩ = .abgabe 8000 := by
  decide +kernel

/-- **Frage:** Sie arbeiten als Saisonkraft in einem Hotel eines steirischen Kurorts und gehen nach der Arbeit ins Kurbad. Müssen Sie die steirische Kurabgabe zahlen?
    **Antwort:** Offen. Beruflich im Kurort Beschäftigte sind in der Steiermark ausgenommen, wenn sie die Anlagen nicht benützen. Ob die Ausnahme auch gilt, wenn Sie die Anlagen benützen, lässt der Gesetzestext unklar. -/
theorem frage_saisonkraft :
    kurabgabeNacht { beispielGast with beruflichImKurort := true } 80 ⟨2026, 7, 2⟩ = .offen ∧
    kurabgabeNacht { beispielGast with beruflichImKurort := true, benuetztAnlagenNicht := .ja } 80 ⟨2026, 7, 2⟩ = .befreit := by
  decide +kernel

/-- **Frage:** Ihr Vater ist Kriegsbeschädigter mit mindestens 50 % Minderung der Erwerbsfähigkeit. Muss er in einem Kurort in der Steiermark Kurabgabe zahlen?
    **Antwort:** Nein. In der Steiermark ist er davon ausgenommen, auch ohne Nachweis, dass er die Anlagen nicht benützt. -/
theorem frage_kriegsbeschaedigt :
    kurabgabeNacht { beispielGast with kriegsbeschaedigungProzent := 50, nachweisNichtbenuetzung := .offen } 80 ⟨2026, 7, 2⟩ = .befreit := by
  decide +kernel

/-- **Frage:** Sie wohnen seit dem 1. Juli 2026 in einer Pension in einem Kurort in der Steiermark und bleiben länger als ein Jahr. Zahlen Sie auch im zweiten Jahr Kurabgabe?
    **Antwort:** Nein. Ab Beginn des zweiten Jahres sind Sie in der Steiermark ausgenommen. Die Nächte davor bleiben abgabepflichtig. Die erste freie Nacht ist hier die auf den 1. Juli 2027. -/
theorem frage_laenger_als_ein_jahr :
    kurabgabeNacht beispielGast 80 ⟨2027, 6, 30⟩ = .abgabe 8000 ∧ kurabgabeNacht beispielGast 80 ⟨2027, 7, 1⟩ = .befreit := by
  decide +kernel

end AustrianLawLean.Fragen.Kurabgabe

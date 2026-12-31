import AustrianLawLean.VbgPflegeheimG.Anzeige

/-!
# Fragen: Pflegeheime in Vorarlberg (Anzeigen nach dem Pflegeheimgesetz)

Beispielfragen an das Modul zum Vorarlberger Pflegeheimgesetz (§§ 15, 16, 19). Die Antworten gelten im Modell (Annahmen im Dateikopf
von `VbgPflegeheimG/Anzeige.lean`). Wo der Text offen lässt, ist die Antwort „Das ist offen“. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VbgPflegeheimG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VbgPflegeheimG.Anzeige

/-- **Frage:** Sie planen in Vorarlberg ein Pflegeheim und haben die vollständige Anzeige am 31. März 2027 eingereicht. Dürfen Sie
    am 1. April 2027 mit dem Bau beginnen?
    **Antwort:** Nein. Vor Ablauf der zwei Monate dürfen Sie ohne schriftliche Erklärung der Landesregierung nicht beginnen (§ 15 Abs 3). -/
theorem frage_bau_vor_ablauf :
    baubeginn (untersagungsEndeOffen ⟨2027, 3, 31⟩) none false (⟨2027, 4, 1⟩ : Datum).toTag = .nein := by
  decide +kernel

/-- **Frage:** Sie haben in Vorarlberg am 31. März 2027 die vollständige Anzeige für ein Pflegeheim eingereicht, und die Landesregierung erklärt Ihnen am 20. April 2027 schriftlich, dass keine Untersagungsgründe
    bestehen. Dürfen Sie am 20. April mit dem Bau beginnen?
    **Antwort:** Ja, ab dem Tag der Erklärung (§ 15 Abs 3). Am 19. April wäre es noch nicht erlaubt. Die Baubewilligung und die Pläne
    werden davon nicht berührt; sie sind nach dem Baugesetz zu prüfen. -/
theorem frage_bau_mit_erklaerung :
    baubeginn (untersagungsEndeOffen ⟨2027, 3, 31⟩) (some (⟨2027, 4, 20⟩ : Datum).toTag) false (⟨2027, 4, 20⟩ : Datum).toTag = .ja ∧
      baubeginn (untersagungsEndeOffen ⟨2027, 3, 31⟩) (some (⟨2027, 4, 20⟩ : Datum).toTag) false (⟨2027, 4, 19⟩ : Datum).toTag = .nein := by
  decide +kernel

/-- **Frage:** Sie verpachten Ihr Pflegeheim in Vorarlberg an einen anderen Träger. Müssen Sie das anzeigen?
    **Antwort:** Ja, die Verpachtung ist anzuzeigen, als Anzeige der Betriebsaufnahme und nicht der Errichtung. Wer die Anzeige
    einbringt, ist nicht ausdrücklich gesagt; sinngemäß ist es, wer das Heim betreiben will. Auch wer verpachtet, muss auf das
    Verfahren achten, denn ohne das erforderliche Verfahren zu verpachten ist strafbar (§ 16 Abs 4, § 18 Abs 1 lit b). -/
theorem frage_verpachtung :
    pflichtZu15 .verpachtung = .nein ∧ pflichtZu16 .verpachtung = .ja := by
  decide

/-- **Frage:** Sie bauen in Vorarlberg an einem bestehenden Pflegeheim an. Ist das anzuzeigen?
    **Antwort:** Ja, außer der Zubau ist bloß geringfügig (§ 15 Abs 4 und § 16 Abs 4). Ob er das ist, hängt vom Einzelfall ab. -/
theorem frage_zubau :
    pflichtZu15 (.zuUmbau .ja) = .nein ∧ pflichtZu15 (.zuUmbau .nein) = .ja ∧
      pflichtZu16 (.zuUmbau .ja) = .nein ∧ pflichtZu16 (.zuUmbau .nein) = .ja := by
  decide

/-- **Frage:** In Vorarlberg hat die Behörde auf Ihre vollständige Anzeige vom 31. März 2027 nicht innerhalb von zwei Monaten reagiert. Dürfen Sie
    dann ab dem 1. Juni 2027 beginnen?
    **Antwort:** Das ist offen. Das Gesetz erlaubt den Beginn nach Ablauf nicht ausdrücklich. Dass es vom Beginn „bereits vor
    Ablauf“ spricht, legt nahe, dass Sie danach beginnen dürfen und die Behörde nicht mehr untersagen kann (§ 15 Abs 3). -/
theorem frage_schweigen_offen :
    untersagungNoch (untersagungsEndeOffen ⟨2027, 3, 31⟩) (⟨2027, 6, 1⟩ : Datum).toTag = .nein ∧
      baubeginn (untersagungsEndeOffen ⟨2027, 3, 31⟩) none false (⟨2027, 6, 1⟩ : Datum).toTag = .offen := by
  decide +kernel

end AustrianLawLean.Fragen.VbgPflegeheimG

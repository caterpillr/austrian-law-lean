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
    **Antwort:** Nein. Beginnen dürfen Sie erst, wenn die Landesregierung schriftlich erklärt, dass keine Untersagungsgründe bestehen,
    oder die zwei Monate abgelaufen sind; ob danach der Beginn sicher erlaubt ist, sagt das Gesetz nicht ausdrücklich. Die
    Baubewilligung brauchen Sie daneben (§ 15 Abs 3). -/
theorem frage_bau_vor_ablauf :
    baubeginn (untersagungsEndeOffen ⟨2027, 3, 31⟩) none false (⟨2027, 4, 1⟩ : Datum).toTag = .nein := by
  decide +kernel

/-- **Frage:** Sie verpachten Ihr Pflegeheim in Vorarlberg an einen anderen Träger. Müssen Sie das anzeigen?
    **Antwort:** Ja, die Verpachtung ist bei der Landesregierung anzuzeigen, als Anzeige der Betriebsaufnahme und nicht der Errichtung. Wer die Anzeige
    einbringt, ist nicht ausdrücklich gesagt; sinngemäß ist es, wer das Heim betreiben will. Auch wer verpachtet, muss auf das
    Verfahren achten, denn ohne das erforderliche Verfahren zu verpachten ist strafbar (§ 16 Abs 4, § 18 Abs 1 lit b). -/
theorem frage_verpachtung :
    pflichtZu15 .verpachtung = .nein ∧ pflichtZu16 .verpachtung = .ja := by
  decide

end AustrianLawLean.Fragen.VbgPflegeheimG

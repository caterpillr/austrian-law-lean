import AustrianLawLean.KrntHeizG.Begriffe
import AustrianLawLean.KrntHeizG.Ueberpruefung
import AustrianLawLean.KrntHeizG.Verordnung

/-!
# Fragen: Kärntner Heizungsanlagen (K-HeizG)

Beispielfragen an die Module `KrntHeizG.Begriffe`, `KrntHeizG.Ueberpruefung` und `KrntHeizG.Verordnung`. Die Antworten gelten in der Fassung in
Kraft am 31. Dezember 2026. Mehr zu den Lesarten steht in den Köpfen der beiden Module.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KrntHeizG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.KrntHeizG.Begriffe AustrianLawLean.KrntHeizG.Ueberpruefung AustrianLawLean.KrntHeizG.Verordnung

/-- **Frage:** Sie betreiben in Kärnten zwei Heizkessel mit je 600 kW Brennstoffwärmeleistung, die über einen gemeinsamen
Schornstein abgeleitet werden. Gelten sie als eine mittelgroße Feuerungsanlage?
    **Antwort:** Nein. Zusammengerechnet werden nur Anlagen, die selbst mittelgroß sind, also jede ab 1 Megawatt. Zwei Anlagen
    ab 1 Megawatt an einem gemeinsamen Schornstein gelten dagegen als eine, wenn sie gleichzeitig betrieben werden, nicht zu den
    Altanlagen gehören, nicht schon Betriebsvorschriften des Bundes unterliegen und zusammen unter 50 Megawatt bleiben
    (§ 20a Abs 1 und § 3 Z 38a K-HeizG). -/
theorem frage_zwei_kessel :
    kombiniertMittelgross true .offen true .keineAltanlage false [600, 600] = .nein ∧
      kombiniertMittelgross true .offen true .keineAltanlage false [1000, 1000] = .ja ∧
      mittelgross 600 = false := by
  decide

/-- **Frage:** In Kärnten hat Ihr Heizkessel 5 MW Brennstoffwärmeleistung. Wie oft muss er überprüft werden?
    **Antwort:** Umfassend alle drei Jahre, in den anderen Jahren jährlich einfach (§ 21 K-HeizG, §§ 15 und 16 K-HeizVO).
    Das gilt nicht, wenn er Betriebsvorschriften des Bundes unterliegt, etwa als Teil einer gewerblichen Anlage. Ausgenommen sind
    auch Anlagen in Objekten ohne öffentlichen Stromanschluss, wenn er nur mit unverhältnismäßig hohem Aufwand herzustellen
    wäre, und bestehende Anlagen, bei denen eine Messöffnung nur mit
    unverhältnismäßigem Aufwand möglich wäre (§ 14 Abs 1 K-HeizVO). -/
theorem frage_fuenf_mw :
    wiederkehrend ⟨2027, 3, 1⟩ false 5000 = some .alleDreiJahre ∧
      wiederkehrend ⟨2027, 3, 1⟩ true 5000 = some .abschnittGiltNicht ∧
      ueberpruefung ⟨2027, 3, 1⟩ false .feuerungsanlage 4500 5000 .fest false false false false
        = some (.pflicht true 1 (some 3)) := by
  decide +kernel

/-- **Frage:** In Kärnten hat Ihr Holzkessel 300 kW. Muss er überprüft werden?
    **Antwort:** Ja: eine Abgasmessung innerhalb von vier Wochen nach der Inbetriebnahme und danach jedes Jahr (§§ 14 und 15
    K-HeizVO). Mit nicht standardisierten biogenen Brennstoffen ist die erste Prüfung eine umfassende. Ausgenommen sind Kaminöfen
    und andere Einzelraumheizgeräte, Lagen, in denen ein öffentlicher Stromanschluss fehlt und nur
    mit unverhältnismäßig hohem Aufwand möglich wäre, und bestehende Anlagen, bei denen eine Messöffnung nur mit
    unverhältnismäßigem Aufwand möglich wäre. Unterliegt der Kessel Betriebsvorschriften des Bundes, gilt das Landesrecht hier
    nicht. -/
theorem frage_300_kw :
    ueberpruefung ⟨2027, 3, 1⟩ false .feuerungsanlage 300 330 .fest true false false false = some (.pflicht false 1 none) ∧
      ueberpruefung ⟨2027, 3, 1⟩ false .feuerungsanlage 300 330 .nichtStandardisiertBiogen true false false false
        = some (.pflicht true 1 none) ∧
      ueberpruefung ⟨2027, 3, 1⟩ false .einzelraumheizgeraet 300 330 .fest true false false false = some .ausgenommen := by
  decide +kernel

end AustrianLawLean.Fragen.KrntHeizG

import AustrianLawLean.GemeindeAbg.GemeindegrundbenuetzungAllaussagen

/-!
# Fragen: Kärntner Gemeindegrund-Benützungsabgabe (K-GGBG)

Beispielfragen an das Modul `GemeindeAbg.GemeindegrundbenuetzungAllaussagen` (und `GemeindeAbg.Gemeindegrundbenuetzung`). Die Antworten gelten im Modell
(siehe Dateikopf der Module; Beträge in Cent, Sätze in Promille). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gemeindegrundabgabe

open GemeindeAbg.Gemeindegrundbenuetzung GemeindeAbg.GemeindegrundbenuetzungAllaussagen in
/-- **Frage:** Eine Kärntner Gemeinde möchte von ihrem Stadtwerk 6,1 v.H. der Nettoerlöse als Abgabe für die Leitungen im Gemeindegrund verlangen. Geht das?
    **Antwort:** Nein: Der Hundertsatz darf 6 v.H. der Bemessungsgrundlage jährlich nicht überschreiten (§ 2 Abs 1 K-GGBG); 6,1 v.H. sind 61 Promille, die Grenze liegt bei
    60 Promille. Bei Nettoerlösen von 10 Euro (1000 Cent) ergäben 61 Promille 61 Cent, mehr als 6 v.H. (60 Cent). Das gilt für jeden Satz über 60 Promille und jedes positive Vielfache von 10 Euro
    als Nettoerlös (Satz `abgabe_ueber_rahmen`). -/
theorem frage_satz_ueber_sechs_prozent :
    imRahmen (some 61) = some false ∧ 6 * 1000 < 100 * abgabe 61 1000 := by
  decide

open GemeindeAbg.Gemeindegrundbenuetzung GemeindeAbg.GemeindegrundbenuetzungAllaussagen in
/-- **Frage:** Das Stadtwerk und die Gemeinde vereinbaren statt eines Satzes eine Pauschale von 125 000 Euro im Jahr. Die Nettoerlöse im Gemeindegebiet betragen 2 Mio. Euro. Ist das zulässig?
    **Antwort:** Offen im Wortlaut, im Modell Nein: „Pauschalvereinbarungen sind zulässig“ (§ 2 Abs 1 K-GGBG), die Obergrenze von 6 v.H. nennt das Gesetz aber nur für den „Hundertsatz“. Als Lesart des Moduls
    gilt sie auch für die Pauschale; dann ist der Höchstbetrag 6 v.H. von 2 Mio. Euro, also 120 000 Euro (derselbe Betrag wie bei einem Satz von 60 Promille, Satz `pauschale_gdw_hoechstabgabe`). 125 000 Euro
    wären darüber, 120 000 Euro gerade noch im Rahmen. -/
theorem frage_pauschale :
    pauschaleImRahmen 12500000 200000000 = false ∧ pauschaleImRahmen 12000000 200000000 = true ∧
    abgabe hoechstsatzPromille 200000000 = 12000000 := by
  decide

open GemeindeAbg.Gemeindegrundbenuetzung GemeindeAbg.GemeindegrundbenuetzungAllaussagen in
/-- **Frage:** Die Gemeinde hält 50 v.H. an einem Wasserversorgungsunternehmen. Darf sie die Abgabe erheben? Und bei 51 v.H.?
    **Antwort:** Bei genau 50 v.H. Nein, bei 51 v.H. Ja: Als Gemeindeunternehmen gelten Unternehmen, an denen die Gemeinde „mit mehr als 50 vH der Anteile bzw. des Kapitals beteiligt ist“ (§ 1 Abs 1 K-GGBG).
    Für ein nicht gemeindeeigenes Unternehmen der Versorgung oder des Verkehrs liegt die Grenze im Modell bei 501 Promille (Satz `erfasst_beteiligung_scharf`); ein eigener Betrieb ist ohne Rücksicht auf eine
    Beteiligung erfasst. -/
theorem frage_beteiligung :
    erfasst .versorgung false 500 = false ∧ erfasst .versorgung false 510 = true ∧ erfasst .versorgung false 501 = true := by
  decide

end AustrianLawLean.Fragen.Gemeindegrundabgabe

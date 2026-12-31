import AustrianLawLean.BgldRPG.Solaranlagen
import AustrianLawLean.BgldRPG.Einkaufszentren
import AustrianLawLean.BgldRPG.Speicher
import AustrianLawLean.BgldRPG.Bausperre

/-!
# Fragen: Raumplanung im Burgenland (Solar, Supermärkte, Speicher, Bausperre)

Beispielfragen an die Module zum Burgenländischen Raumplanungsgesetz 2019. Die Antworten gelten unter den Annahmen der Module
(siehe deren Dateiköpfe). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.RaumplanungBurgenland

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung.Wertung

open BgldRPG.Solaranlagen in
/-- **Frage:** Sie wohnen im Burgenland und wollen 40 m² Photovoltaik im Hausgarten aufstellen, weil auf dem Dach kein Platz ist. Die
    Anlage dient dem Strom für Ihr Haus, die Fläche liegt in keiner Eignungszone und war auch nicht schon vorher für solche Anlagen
    gewidmet (§ 56 Abs 12). Dürfen Sie das?
    **Antwort:** Nein. Auf einer Freifläche ohne Eignungszone sind auf Wohngrundstücken höchstens 35 m² Modulfläche erlaubt; auf
    Betriebs- und Industriegebieten sind es 200 m² (§ 22d Abs 2 Z 3 Bgld. RPG 2019). -/
theorem solar_im_garten :
    pruefe { musterHausgarten with modulflaecheDm2 := 4000 } = .unzulaessig ∧ pruefe musterHausgarten = .keinHindernis := by
  decide +kernel

open BgldRPG.Solaranlagen in
/-- **Frage:** Ihr Betrieb im Burgenland will eine Photovoltaikanlage in einer Eignungszone errichten, die Strom direkt an die Werkshalle
    liefert, die auf Betriebsgebiet liegt. Genügt es, wenn 70 Prozent der Erzeugung für den Betrieb vorgesehen sind?
    **Antwort:** Ja, was diesen Anteil betrifft. Die Fläche der Anlage selbst muss außerdem als Betriebs-
    oder Industriegebiet in der Zone liegen, sie muss per Direktleitung angeschlossen sein und in räumlichem und
    funktionellem Zusammenhang mit dem Betrieb stehen; ob das hier der Fall ist, ist eine Wertung (§ 22d Abs 5 Bgld. RPG 2019). -/
theorem eigenversorgung_siebzig :
    eigenversorgung ⟨2027, 1, 1⟩ .betriebsstaette true .betriebsgebiet true 70 100 .ja = some .ja
      ∧ eigenversorgung ⟨2027, 1, 1⟩ .betriebsstaette true .betriebsgebiet true 69 100 .ja = some .nein := by decide +kernel

open BgldRPG.Einkaufszentren in
/-- **Frage:** Ihre Bewilligung für einen Supermarkt im Burgenland ist am 4. März 2027 rechtskräftig geworden. Müssen Sie irgendwann zu bauen beginnen?
    **Antwort:** Ja. Die Bewilligung erlischt, wenn nicht binnen zwei Jahren nach Rechtskraft begonnen wird. Eine Verlängerung ist in
    begründeten Fällen möglich; eine Beschwerde an den Verwaltungsgerichtshof oder Verfassungsgerichtshof unterbricht die Frist
    (§ 22b Abs 14 Bgld. RPG 2019). -/
theorem baubeginn :
    baubeginnRechtzeitig ⟨2027, 3, 4⟩ ⟨2029, 3, 6⟩ none none = .nein
      ∧ baubeginnRechtzeitig ⟨2027, 3, 4⟩ ⟨2029, 3, 6⟩ (some ⟨2029, 6, 1⟩) none = .ja := by decide +kernel

open BgldRPG.Speicher in
/-- **Frage:** Sie wollen im Burgenland einen Batteriespeicher mit 20 MWh für sich allein auf der grünen Wiese aufstellen, die nicht schon
    entsprechend gewidmet war. Genügt eine Speicher-Eignungszone?
    **Antwort:** Nein. Bis einschließlich 25 MWh braucht es zusätzlich die Grünflächen-Sonderwidmung mit dem Zusatz Batteriespeicher
    (§ 22h Abs 4 Bgld. RPG 2019). -/
theorem kleiner_speicher_braucht_widmung :
    zulaessig { musterSpeicher with art := .standAlone, inSpeicherZone := true } = .unzulaessig
      ∧ zulaessig { musterSpeicher with art := .standAlone, inSpeicherZone := true, gruenMitZusatzSpeicher := true } = .keinHindernis := by
  decide +kernel

open BgldRPG.Speicher in
/-- **Frage:** Ihr im November 2026 errichteter Speicher auf einer Wiese im Burgenland steht seit drei Jahren still, und Sie können nicht glaubhaft machen, dass er wieder
    in Betrieb geht. Müssen Sie ihn abbauen?
    **Antwort:** Ja. Nach mehr als zwei Jahren ohne Betrieb gilt der Betrieb als dauernd eingestellt, die Behörde stellt den Rückbau mit
    Bescheid fest und setzt eine Frist (§ 22i Abs 2 Bgld. RPG 2019). -/
theorem stillstand_drei_jahre :
    speicherEingestellt ⟨2030, 3, 1⟩ ⟨2026, 11, 1⟩ ⟨2027, 3, 1⟩ .nein = some .ja := by decide +kernel

open BgldRPG.Bausperre in
/-- **Frage:** Ihre Gemeinde im Burgenland hat am 1. März 2027 eine befristete Bausperre erlassen und nicht verlängert, ein neuer Plan ist
    nicht in Kraft. Steht die Sperre Ihrer Baubewilligung am 2. März 2029 noch entgegen?
    **Antwort:** Nein. Die Bausperre verliert spätestens zwei Jahre nach ihrer Erlassung die Wirksamkeit, wenn sie nicht um ein Jahr
    verlängert wurde (§ 52 Abs 2 Bgld. RPG 2019). -/
theorem bausperre_abgelaufen :
    wirksam musterSperre ⟨2029, 3, 1⟩ = some true ∧ wirksam musterSperre ⟨2029, 3, 2⟩ = some false := by decide +kernel

open BgldRPG.Bausperre in
/-- **Frage:** Der neue Flächenwidmungsplan Ihrer burgenländischen Gemeinde wurde am 1. März 2027 kundgemacht und nimmt Ihnen die
    Bebaubarkeit Ihres Grundstücks. Bis wann müssen Sie die Entschädigung beantragen?
    **Antwort:** Binnen einem Jahr nach der Kundmachung, hier bis 1. März 2028. Danach ist der Antrag zu spät. Ob Ihnen eine
    Entschädigung zusteht, hängt von weiteren Voraussetzungen ab, etwa einer unbilligen Härte (§ 53 Bgld. RPG 2019). -/
theorem entschaedigung_antrag :
    antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧ antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.Fragen.RaumplanungBurgenland

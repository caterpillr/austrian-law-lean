import AustrianLawLean.StVO.HaltenParken
import AustrianLawLean.StVO.Kurzparkzone
import AustrianLawLean.StVO.Schutzweg
import AustrianLawLean.StVO.Strafen

/-!
# Fragen: Parken, Halten und Schutzweg

Beispielfragen an die Module `StVO.HaltenParken` (§§ 23, 24 StVO), `StVO.Kurzparkzone` (§ 25 StVO), `StVO.Schutzweg` (§ 9 Abs 2 StVO) und `StVO.Strafen` (§ 99 StVO). Die Antworten gelten im Modell (siehe die Dateiköpfe); die Wertungen
(zum Beispiel, ob eine Einfahrt äußerlich erkennbar ist) sind Parameter des Sachverhalts. Die Gebühr in einer gebührenpflichtigen Zone regelt das Landesrecht (zum Beispiel `WrParkG.Parkometer`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Parken

open AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich parke vor einer fremden Garageneinfahrt, nur kurz; die Hauseigentümerin hat es mir erlaubt. Ist das zulässig?
    **Antwort:** Nein, wenn die Einfahrt äußerlich als solche erkennbar ist (zum Beispiel Haustor, abgesenkter Randstein): Das Parken vor Haus- und Grundstückseinfahrten ist verboten (§ 24 Abs 3 lit b StVO), und die Erlaubnis der Berechtigten ändert daran nichts (VwGH 90/02/0038). Das Verbot gilt für den allein Berechtigten nicht (im Modell `nein`). Hielte ich nur kurz (Halten), träfe lit b nicht
    zu; dann gilt aber § 23 Abs 3: Ich muss im Fahrzeug bleiben und beim Herannahen eines Fahrzeugs, das einfahren will, unverzüglich freimachen. -/
theorem frage_einfahrt :
    let fremd : StVO.HaltenParken.Einfahrt := { lage := .vor, aeussereMerkmale := ja, alleinBerechtigt := false, erlaubnisDesBerechtigten := true }
    StVO.HaltenParken.parkenVorEinfahrt fremd = ja ∧ StVO.HaltenParken.parkenVorEinfahrt { fremd with alleinBerechtigt := true } = nein ∧
    StVO.HaltenParken.parkenVorEinfahrt { fremd with aeussereMerkmale := offen } = offen ∧
    StVO.HaltenParken.haltenVorEinfahrtVerletzt true true ja = nein ∧ StVO.HaltenParken.haltenVorEinfahrtVerletzt false false ja = ja := by
  decide

open AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich habe in einer Kurzparkzone (90 Minuten) mit meinem Auto weder Parkschein noch Parkscheibe angebracht. Was droht mir?
    **Antwort:** Im Modell sind die Pflichten nach § 25 Abs 3 StVO und § 2 Abs 1 Z 1 der Kurzparkzonen-Überwachungsverordnung verletzt (kein Kurzparknachweis, `Kurzparkzone.pruefe`; angenommen: Die Zone ist gehörig kundgemacht, das Fahrzeug mehrspurig). Der Strafrahmen wäre der des § 99 Abs 3 lit a StVO (bis 726 Euro). Ob eine Verwaltungsübertretung vorliegt, hängt von § 99 Abs 6 lit d ab: Ist die Handlung auch **abgabenrechtlich** strafbar (Parkometerabgabe,
    Landesrecht), liegt keine Verwaltungsübertretung nach der StVO vor; ob das zutrifft, sagt das Modul nicht (Ergebnis `offen`, nicht „straflos“). Nur wenn die Abgabenstrafbarkeit verneint wird, bleibt der Rahmen. Die Parkgebühr selbst bleibt Landesrecht. -/
theorem frage_kurzparkzone_ohne_parkschein :
    let zone : StVO.Kurzparkzone.Zone := { zeichenAnAllenEinUndAusfahrten := ja, hoechstdauerMin := 90 }
    let vorgang : StVO.Kurzparkzone.Abstellvorgang :=
      { mehrspurig := true, gebuehrenpflichtigeZone := false, gebuehrFuerVorgang := false, nachweis := none, ankunftMin := 600, eingestelltMin := 0, entferntMin := 660 }
    StVO.Kurzparkzone.pruefe zone vorgang = .verletzt .keinNachweis ∧
    StVO.Strafen.strafrahmen (.tat .abs3litA) { StVO.Strafen.Abs6.alleNein with parkscheinVerstoss := ja, abgabenrechtlichStrafbar := ja } = .keineVerwaltungsuebertretung .litD ∧
    StVO.Strafen.strafrahmen (.tat .abs3litA) { StVO.Strafen.Abs6.alleNein with parkscheinVerstoss := ja, abgabenrechtlichStrafbar := offen } = .offen ∧
    StVO.Strafen.strafrahmen (.tat .abs3litA) { StVO.Strafen.Abs6.alleNein with parkscheinVerstoss := ja, abgabenrechtlichStrafbar := nein } = .rahmen ⟨0, 72600, 0, 336⟩ := by
  decide

open AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Darf ich kurz auf dem Schutzweg halten, um jemanden aussteigen zu lassen?
    **Antwort:** Nein. Auf dem Schutzweg ist das Halten und Parken verboten (§ 24 Abs 1 lit c StVO); davor gilt dasselbe bis 5 m (der Wortlaut sagt „5 m vor“; genau 5 m ist ein Randfall), wenn der Schutzweg nicht durch Lichtzeichen geregelt ist (499 cm: verboten; genau 500 cm: im Modell `offen`; 501 cm: nicht). Ein kurzes Halten zum Aussteigen nimmt § 24 Abs 2a nur für das Halteverbot der lit e, Ladezonen und Taxistandplätze aus, nicht für lit c. Der Strafrahmen ist der des § 99 Abs 3 lit a StVO (bis 726 Euro), sofern die Verhältnisse nicht besonders gefährlich sind (sonst Abs 2 lit c, ab 36 Euro; im Beispiel `besondersGefaehrlich = nein`); behindere oder gefährde ich dabei vorschriftsmäßig gehende Fußgänger, kommt Abs 2c in Betracht (ab 72 Euro). -/
theorem frage_halten_schutzweg :
    StVO.HaltenParken.pruefe .halten (StVO.HaltenParken.lageNur .abs1c ja) = .verboten .abs1c ∧
    StVO.HaltenParken.schutzwegBereich (some 0) false = ja ∧ StVO.HaltenParken.schutzwegBereich (some 499) false = ja ∧
    StVO.HaltenParken.schutzwegBereich (some 500) false = offen ∧ StVO.HaltenParken.schutzwegBereich (some 501) false = nein ∧
    StVO.Strafen.strafrahmen (StVO.Strafen.zuordnungParken .abs1c nein nein) StVO.Strafen.Abs6.alleNein = .rahmen ⟨0, 72600, 0, 336⟩ := by
  decide

open AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Darf ich mit meinem Pkw (1 500 kg) auf dem Gehsteig parken, damit die Fahrbahn frei bleibt?
    **Antwort:** Nein, wenn keine Bodenmarkierung das Aufstellen auf dem Gehsteig vorsieht (§ 8 Abs 4 StVO, VwGH-Rechtssätze zum Gehsteigparken). Sieht eine Bodenmarkierung es vor, ist es im Modell bis 3 500 kg nach § 23 Abs 2 Satz 4 StVO nicht verboten (**Lesart**: der Wortlaut des § 8 Abs 4 nennt dafür keine Ausnahme; andere Verbote sind nicht geprüft); über 3 500 kg verboten. Ob die Fußgänger
    dabei erheblich behindert werden (§ 24 Abs 1 lit o), ist eine eigene Wertung. -/
theorem frage_gehsteig :
    StVO.HaltenParken.gehsteigAufstellen nein 1500 = .verbotenAbs8Abs4 ∧ StVO.HaltenParken.gehsteigAufstellen ja 1500 = .zulaessigNachAbs2Satz4 ∧
    StVO.HaltenParken.gehsteigAufstellen ja 3500 = .zulaessigNachAbs2Satz4 ∧ StVO.HaltenParken.gehsteigAufstellen ja 3501 = .verbotenGewicht ∧
    StVO.HaltenParken.gehsteigAufstellen offen 1500 = .offen := by
  decide

open AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ein Fußgänger steht am Schutzweg und will queren, ich komme mit 30 km/h. Muss ich anhalten?
    **Antwort:** Ja, wenn ich ihn durch Weiterfahren am Überqueren hindern oder gefährden würde (§ 9 Abs 2 StVO; ich nehme an, dass er den Schutzweg „vorschriftsmäßig“ benützt, so § 99 Abs 2c Z 1); ein Verzicht des Fußgängers entbindet mich nur, wenn sein Verhalten völlig unmissverständlich ist (OGH RS0073449). Gefährde ich ihn, ist der Rahmen der Abs 2c Z 1 (ab 72 Euro bis 2 180 Euro); steht nicht fest, ob er gefährdet oder behindert wurde,
    bleibt das Ergebnis `offen`. -/
theorem frage_schutzweg_anhalten :
    StVO.Schutzweg.pflicht false .schutzweg .fussgaenger ja ja nein .sonstiges = .anhalten ∧
    StVO.Schutzweg.pflicht false .schutzweg .fussgaenger ja ja nein .klaresHandzeichen = .keinAnhaltenNoetig ∧
    StVO.Strafen.strafrahmen (StVO.Strafen.zuordnungSchutzweg false ja ja nein nein) StVO.Strafen.Abs6.alleNein = .rahmen ⟨7200, 218000, 24, 1008⟩ ∧
    StVO.Strafen.strafrahmen (StVO.Strafen.zuordnungSchutzweg false ja offen offen nein) StVO.Strafen.Abs6.alleNein = .offen := by
  decide

end AustrianLawLean.Fragen.Parken

import AustrianLawLean.Pruefungen.Mietvertragscheck

/-!
# Fragen: Mietvertrags-Check

Beispielfragen an Prüfung 10 (`Pruefungen.Mietvertragscheck`). Die Antworten gelten im Modell (siehe
Dateikopf der Prüfung). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Mietvertragscheck

open Pruefungen.Mietvertragscheck

/-! ## Vier Jahre Befristung, je nach Abschlusstag -/

/-- **Frage:** Ich habe eine Wohnung in Wien von einer Hausverwaltung GmbH auf vier Jahre befristet
    gemietet, zum Altbau-Richtwertzins. Der Vertrag wurde am 15. Dezember 2025 geschlossen. Ein Freund
    hat denselben Vertrag am 15. Jänner 2026 geschlossen. Ist die Befristung wirksam?
    **Antwort:** Bei dir ja, bei deinem Freund nein: Für Verträge, die ab dem 1. Jänner 2026 geschlossen
    werden, braucht die Befristung bei einer unternehmerischen Vermieterin mindestens fünf Jahre
    (§ 29 Abs 1 Z 3 lit b MRG, § 49k Abs 4 MRG); bei deinem Vertrag gilt noch die alte Fassung mit drei
    Jahren. Der Vertrag deines Freundes gilt als unbefristet (§ 29 Abs 3 lit a MRG). -/
theorem vier_jahre_vor_und_nach_dem_stichtag :
    let vertrag (tag : Grundlagen.Datum) : Vertrag :=
      { abschluss := tag, vermieterUnternehmer := true, mieterVerbraucher := true
        mietobjekt := some "Wien, Altbau", dauer := some (.befristet 48 true 12 3) }
    befristungWirksam (vertrag ⟨2025, 12, 15⟩) = true ∧
    befristungWirksam (vertrag ⟨2026, 1, 15⟩) = false ∧
    Mangel.befristungZuKurz ∈ maengel (vertrag ⟨2026, 1, 15⟩) := by
  decide

/-! ## Der Mietzins bei zu kurzer Befristung -/

/-- **Frage:** Mein Vertrag über eine Altbauwohnung in Wien (60 m², Kategorie A) wurde am 1. März 2026
    auf vier Jahre befristet. Ich zahle 600 Euro im Monat. Gilt der Abschlag von 25 vH für befristete
    Verträge?
    **Antwort:** Nach der Lesart im Modell nein: Die Befristung wirkt nicht, der Vertrag gilt als
    unbefristet (§ 29 Abs 3 lit a MRG), also gilt der Höchstzins ohne Abschlag (634,20 Euro im Beispiel),
    und 600 Euro liegen darunter. Gegen die Befristung allein bleibt der Befund zur Dauer. Eine
    Entscheidung dazu wurde nicht gefunden (siehe Spannungen im Dateikopf der Prüfung); nach der anderen
    Lesart wäre der Höchstzins 475,65 Euro und 600 Euro zu viel. Die Fristen zur Geltendmachung laufen dagegen
    auch bei der nicht durchsetzbaren Befristung wie bei einer befristeten (OGH 5Ob211/22y). -/
theorem befristungsabschlag_nur_bei_wirksamer_befristung :
    let vertrag : Vertrag :=
      { abschluss := ⟨2026, 3, 1⟩, vermieterUnternehmer := true, mieterVerbraucher := true
        mietobjekt := some "Wien, Top 12", zins := zinsAltbauWien 60000
        dauer := some (.befristet 48 true 12 3) }
    maengel vertrag = [.befristungZuKurz] := by
  decide

/-! ## Das Formular mit vierzehn Befunden -/

/-- **Frage:** Mein Formularvertrag (Hausverwaltung GmbH, Wien, Altbau, März 2026) verlangt 680 Euro
    Zins, 48 Monate Befristung mit 24 Monaten Kündigungsverzicht, eine unverzinste Kaution und mehr. Wie
    viele Klauseln sind zu beanstanden?
    **Antwort:** Im Beispielformular (`beispielVertrag`) meldet der Prüfer vierzehn Befunde aus zwölf der
    fünfzehn Klauseln, darunter den zu hohen Zins (§ 16 Abs 8 MRG), die zu kurze Befristung und die
    verbotene Ablöse. Angenommen (Wertungen des Prüfers im Beispielformular): Klausel 14 ist intransparent
    (§ 6 Abs 3 KSchG, `intransparent := .ja`) und die starre Ausmalpflicht benachteiligt gröblich (§ 879 Abs 3
    ABGB, `ausmalenGroeblich := .ja`). Der zulässige Mustervertrag (`musterVertrag`, unter der Annahme
    `intransparent := .nein`) hat keinen Befund. -/
theorem formular_vierzehn_befunde :
    (befunde beispielVertrag).length = 14 ∧ befunde musterVertrag = [] := by
  decide

/-! ## Frist für die Rückforderung -/

/-- **Frage:** Ich habe am 1. März 2026 unzulässig 480 Euro für die Errichtung meines Mietvertrags
    gezahlt. Bis wann kann ich das Geld zurückfordern?
    **Antwort:** Nach dem Wortlaut des § 27 Abs 3 Satz 3 MRG verjährt der Anspruch auf Leistungen entgegen
    Abs 1 in zehn Jahren, gerechnet ab der Zahlung (die Kosten der Vertragserrichtung gelten nach RS0112440 als
    rückforderbar; eine Entscheidung, die die Frist dafür nennt, wurde nicht gefunden: Lesart). Im Beispiel
    (Zahlung am Tag des Abschlusses) endet die Frist am 1. März 2036 (ohne Hemmung; das Datum steht im
    Prüfbericht, `bericht`). -/
theorem vertragserrichtung_zehn_jahre :
    let vertrag := { musterVertrag with vertragserrichtungCent := 48000 }
    (maengel vertrag = [.vertragserrichtungskosten]) ∧
    (fristen vertrag .vertragserrichtungskosten).map (·.jahre) = [10] := by
  decide

/-! ## Die Beispiele der Prüfungen 2 und 9 -/

/-- **Frage:** Findet der Mietvertrags-Check zumindest alles, was die beiden Einzelprüfungen für den
    Mietvertrag (Prüfung 2) und für den Mietzins (Prüfung 9) finden?
    **Antwort:** Ja: Die Beispiele der beiden Prüfungen kommen mit denselben Mängeln heraus, und ein
    Mangel aus Prüfung 2 oder 9 fehlt nie in der Gesamtprüfung (`abwaerts_p2`, `abwaerts_p9`).
    Angenommen (Wertung des Prüfers, im Beispiel mit `ja` entschieden): Die starre Ausmalpflicht benachteiligt gröblich
    (§ 879 Abs 3 ABGB); ohne diese Entscheidung bliebe die Gröblichkeit offen und der Mangel `ausmalpflichtNichtig` würde nicht gemeldet. -/
theorem einzelpruefungen_nichts_uebersehen :
    maengel { musterVertrag with zins := zinsAltbauWien 65000 } = [.hauptmietzinsUeberHoechstzins] ∧
    maengel { musterVertrag with thermeAufMieter := true, vertragserrichtungCent := 30000,
                                 ausmalen := .pauschalBeiRueckgabe,
                                 wertungen := { musterVertrag.wertungen with ausmalenGroeblich := .ja } } =
      [.thermeUeberwaelzung, .vertragserrichtungskosten, .ausmalpflichtNichtig] := by
  decide

end AustrianLawLean.Fragen.Mietvertragscheck

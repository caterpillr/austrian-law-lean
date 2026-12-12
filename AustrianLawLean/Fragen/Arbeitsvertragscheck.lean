import AustrianLawLean.Pruefungen.Arbeitsvertragscheck

/-!
# Fragen: Arbeitsvertrags-Check

Beispielfragen an Prüfung 11 (`Pruefungen.Arbeitsvertragscheck`). Die Antworten gelten im Modell (siehe
Dateikopf der Prüfung). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Arbeitsvertragscheck

open Pruefungen.Arbeitsvertragscheck

/-! ## Konkurrenzklausel über zwei Jahre -/

/-- **Frage:** Ich bin Angestellte mit 5 200 Euro brutto im Monat. In meinem Arbeitsvertrag (geschlossen am
    2. Februar 2026) steht, dass ich zwei Jahre nach Ende des Arbeitsverhältnisses nicht im Geschäftszweig der
    Arbeitgeberin tätig sein darf; bei einem Verstoß zahle ich 40 800 Euro (zwölf Nettomonatsentgelte,
    netto 3 400 Euro). Ist das zulässig?
    **Antwort:** Nein, in zwei Punkten. Die Klausel ist nur für ein Jahr wirksam (§ 36 Abs 1 Z 2 AngG; OGH
    RS0029953: im Übrigen teilnichtig), und die Konventionalstrafe ist nur bis zum Sechsfachen des
    Nettomonatsentgelts wirksam (§ 37 Abs 3 AngG), hier also bis 20 400 Euro. Das Entgelt liegt über dem
    Zwanzigfachen der Höchstbeitragsgrundlage (4 620 Euro), die Entgeltgrenze steht der Klausel also nicht
    entgegen. Der Prüfer meldet genau diese zwei Mängel (Annahme: Die Klausel erschwert das Fortkommen nicht unbillig,
    `unbilligeErschwerung := nein`; das ist eine Wertung, bei `offen` bliebe die Wirksamkeit offen und die Strafe
    ungeprüft). -/
theorem konkurrenz_zwei_jahre :
    let vertrag : Vertrag :=
      { musterVertrag with
        konkurrenz := some { imGeschaeftszweig := true, dauerMonate := 24, strafeCent := some 4080000, unbilligeErschwerung := .nein } }
    maengel vertrag = [.konkurrenzUeberEinJahr, .konkurrenzStrafe] := by
  decide

/-! ## Überstunden mit dem Gehalt abgegolten -/

/-- **Frage:** In meinem Arbeitsvertrag steht „5 200 Euro brutto im Monat; damit sind alle Überstunden
    abgegolten“, ein Grundgehalt steht nicht drin. Ich habe den Vertrag am 2. Februar 2026 geschlossen, eine
    Kollegin am 31. Dezember 2015. Macht das einen Unterschied?
    **Antwort:** Ja. Für Verträge ab dem 1. Jänner 2016 hat die Arbeitnehmerin bei einer Gesamtsumme ohne
    betragsmäßig angeführtes Grundgehalt zwingend Anspruch auf das Ist-Grundgehalt samt branchen- und
    ortsüblichen Überzahlungen (§ 2g AVRAG). Der Prüfer meldet bei dir diesen Mangel und, weil das
    Grundgehalt im Dienstzettel fehlt, auch den unvollständigen Dienstzettel (§ 2 Abs 2 Z 9 AVRAG, Fassung ab
    28. 3. 2024). Beim Vertrag der Kollegin gilt § 2g noch nicht, er hat keinen Mangel. Ob die Gesamtsumme
    die tatsächlichen Überstunden deckt, prüft der Prüfer nicht. -/
theorem allin_ohne_grundgehalt :
    let vertrag (tag : Grundlagen.Datum) : Vertrag :=
      { musterVertrag with abschluss := tag, beginn := tag, allIn := true, grundgehaltCent := none }
    maengel (vertrag ⟨2026, 2, 2⟩) = [.allInOhneGrundgehalt, .dienstzettelUnvollstaendig] ∧
    maengel (vertrag ⟨2015, 12, 31⟩) = [] := by
  decide

/-! ## Probezeit von drei Monaten -/

/-- **Frage:** Im Vertrag steht eine Probezeit von drei Monaten. Ist das zulässig, bei einer Angestellten und
    bei einem Arbeiter?
    **Antwort:** Nein, bei beiden nicht. Für Angestellte kann ein Dienstverhältnis auf Probe „nur für die
    Höchstdauer eines Monats“ vereinbart werden (§ 19 Abs 2 AngG), für Arbeiter lässt § 1158 Abs 2 ABGB die
    jederzeitige Lösung „während des ersten Monates“ zu (Wortlaut; eine ausdrückliche Höchstdauer nennt er
    nicht, der Bericht weist darauf hin). Der Prüfer meldet in beiden Fällen den Mangel `probezeitZuLang`.
    Was mit der überschießenden Zeit geschieht, ist eine Lesart (siehe Spannungen im Dateikopf der Prüfung). -/
theorem probezeit_drei_monate :
    maengel { musterVertrag with probezeitMonate := some 3 } = [.probezeitZuLang] ∧
    maengel { musterVertrag with art := .arbeiter, probezeitMonate := some 3 } = [.probezeitZuLang] := by
  decide

/-! ## Das Formular mit fünfzehn Befunden -/

/-- **Frage:** Mein Formularvertrag (Nordlicht Handels GmbH, Februar 2026) hat Probezeit, Kündigungsfrist,
    Konkurrenzklausel, Ausbildungskosten, Pauschalentgelt, Urlaub, Arbeitszeit, Verfallsfrist und einen
    unvollständigen Dienstzettel. Wie viele Befunde gibt es?
    **Antwort:** Im Beispielformular (`beispielVertrag`) meldet der Prüfer fünfzehn Befunde aus acht der
    vierzehn Klauseln; der zulässige Mustervertrag (`musterVertrag`) hat keinen. Beim selben Formular mit dem
    Abschlusstag 28. Dezember 2015 (`beispielAlt`) sind es zwölf. -/
theorem formular_fuenfzehn_befunde :
    (befunde beispielVertrag).length = 15 ∧ befunde musterVertrag = [] ∧
    (befunde beispielAlt).length = 12 := by
  decide

end AustrianLawLean.Fragen.Arbeitsvertragscheck

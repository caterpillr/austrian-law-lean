import AustrianLawLean.StmkSG.Sammlung
import AustrianLawLean.SbgSG.Sammlung
import AustrianLawLean.TirSG.Sammlung
import AustrianLawLean.KtnSG.Sammlung
import AustrianLawLean.WrSG.Sammlung
import AustrianLawLean.VbgSG.Sammlung

/-!
# Fragen: Sammlungen in den Ländern (Steiermark, Salzburg, Tirol, Kärnten, Wien, Vorarlberg)

Beispielfragen an die Module der sechs Sammlungsgesetze. Die Antworten gelten im Modell (siehe Dateikopf der Module), mit den dort
genannten Annahmen zur Zählweise. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Sammlungen

/-! ## Steiermark -/

/-- **Frage:** Ich möchte in Graz auf der Straße ohne Bewilligung Geld für einen guten Zweck sammeln. Darf ich das?
    **Antwort:** Nein, eine öffentliche Sammlung ohne Bewilligung ist nach dem Steiermärkischen Sammlungsgesetz nicht zulässig
    (§ 1). Das Modell nimmt an, dass die Sammlung nicht unter eine Ausnahme nach § 3 fällt und nicht in einer Dienststelle stattfindet. -/
theorem frage_stmk_ohne_bewilligung : AustrianLawLean.StmkSG.Sammlung.verbotFrei ⟨true, false, false, false⟩ = .nein := by
  decide

/-- **Frage:** Mein Sohn ist 15 Jahre alt und möchte bei einer Straßensammlung am Vormittag helfen. Darf er als Sammler mitmachen?
    **Antwort:** Ja, vom Alter her: ab zwölf Jahren ist das in der Steiermark möglich, wenn es eine Straßensammlung am Tag ist (§ 5 Abs 4).
    Ein Elfjähriger darf dagegen nie als Sammler eingesetzt werden. Vertrauenswürdigkeit und Legitimation
    (§ 5 Abs 3) sind nicht geprüft. -/
theorem frage_stmk_sammler_fuenfzehn : AustrianLawLean.StmkSG.Sammlung.sammlerAltersOk 15 true true = true ∧
    AustrianLawLean.StmkSG.Sammlung.sammlerAltersOk 11 true true = false := by
  decide

/-! ## Salzburg -/

/-- **Frage:** Ich will während der Salzburger Festspiele in der Stadt Salzburg eine Sammlung durchführen und habe dafür eine
    Bewilligung. Reicht das?
    **Antwort:** Nein, solange kein Bescheid der Landesregierung nach § 7 Abs 4 vorliegt. Während der Festspiele darf in der Stadt
    keine öffentliche Sammlung bewilligt oder abgehalten werden (§ 7 Abs 2). -/
theorem frage_sbg_festspiele : AustrianLawLean.SbgSG.Sammlung.verbotFrei ⟨true, false, true, true, false, false, false, false, false, .offen⟩ = .nein := by
  decide

/-- **Frage:** Ich will eine Sammlung nach § 3 Abs 2 in Salzburg 13 Tage vor Beginn anzeigen. Ist das rechtzeitig?
    **Antwort:** Nein, wenn der 14. Tag vor Beginn ein Werktag war: die Anzeige muss zwei Wochen vor Beginn erfolgen (das Modell
    zählt 14 Tage, Lesart). War er ein Sonntag, lässt das Modell die Antwort offen. -/
theorem frage_sbg_anzeige : AustrianLawLean.SbgSG.Sammlung.anzeigeRechtzeitig 13 0 = .nein ∧
    AustrianLawLean.SbgSG.Sammlung.anzeigeRechtzeitig 13 1 = .offen := by
  decide

/-! ## Tirol -/

/-- **Frage:** Ich habe in Innsbruck eine Sammlung öffentlich angekündigt, bevor die Bewilligung rechtskräftig war, und bekomme sie
    danach. War damit alles in Ordnung?
    **Antwort:** Nein, die Ankündigung vor Rechtskraft war verboten (§ 2 Abs 2 lit a). Die später bewilligte Sammlung selbst steht
    dem Gesetz im Modell nicht entgegen. -/
theorem frage_tir_ankuendigung : AustrianLawLean.TirSG.Sammlung.ankuendigungVerboten ⟨true, false, true, false, true⟩ = true ∧
    AustrianLawLean.TirSG.Sammlung.verbotFrei ⟨true, false, true, false, true⟩ = .ja := by
  decide

/-- **Frage:** Ich verkaufe in Tirol Kerzen und schreibe dazu, dass ein Teil des Erlöses für einen gemeinnützigen Zweck ist. Darf ich das?
    **Antwort:** Nein, wenn nicht der gesamte Erlös nach Abzug der Kosten dem Zweck zufließt (§ 2 Abs 2 lit b). -/
theorem frage_tir_warenhinweis : AustrianLawLean.TirSG.Sammlung.warenhinweisZulaessig true false = false := by
  decide

/-! ## Kärnten -/

/-- **Frage:** Ein Verein wirbt auf der Straße um Mitglieder, und es ist nicht klar, ob es um dauerhafte Mitgliedschaft oder um Geld
    geht. Ist das eine Sammlung nach dem Kärntner Sammlungsgesetz?
    **Antwort:** Offen. Ob eine Vereinsaufforderung eine Sammlung ist, hängt an einer Wertung nach § 1 Abs 4; das Modell lässt sie
    offen. Zum ähnlichen niederösterreichischen Gesetz hat der VwGH (13. 2. 1991, 90/01/0217) eine Werbung von ‚Förderern‘, die nur auf jährliche
    Zahlungen zielte, als bewilligungspflichtige Sammlung angesehen. -/
theorem frage_ktn_verein : AustrianLawLean.KtnSG.Sammlung.istSammlung ⟨false, .offen, false, false, false⟩ = .offen := by
  decide

/-- **Frage:** Ich will in Kärnten eine Sammlung beantragen, und der Beginn ist 27 Tage nach Antragstellung. Reicht die Frist?
    **Antwort:** Nein, wenn der 28. Tag vor Beginn ein Werktag war: der Antrag muss spätestens vier Wochen vor Beginn eingebracht
    werden (§ 3 Abs 1; das Modell zählt 28 Tage, Lesart). -/
theorem frage_ktn_antragsfrist : AustrianLawLean.KtnSG.Sammlung.antragRechtzeitig 27 0 = .nein := by
  decide

/-! ## Wien -/

/-- **Frage:** Meine letzte Straßensammlung in Wien ist noch nicht abgerechnet bzw. die Abrechnung noch nicht zur Kenntnis genommen.
    Durfte mir der Magistrat trotzdem die nächste bewilligen?
    **Antwort:** Nein, vor Kenntnisnahme der Abrechnung darf die Bewilligung nicht erteilt werden (§ 6 Abs 3, Lesart: gemeint ist
    die Abrechnung der früheren Sammlung). Ob eine trotzdem erteilte Bewilligung unwirksam ist, regelt der Text nicht. -/
theorem frage_wien_abrechnung : AustrianLawLean.WrSG.Sammlung.bewilligungRechtswidrig ⟨true, false, true, .strasse, true⟩ = true := by
  decide

/-- **Frage:** Ein Sammelbuch bei bekannten Wohltätern: Ist die Kenntnisnahme der letzten Abrechnung auch hier Voraussetzung der
    Bewilligung?
    **Antwort:** Nein, diese Form ist von § 6 Abs 3 nicht erfasst. Die Pflicht zur Rechnungslegung (§ 6 Abs 1) bleibt. -/
theorem frage_wien_sammelbuch : AustrianLawLean.WrSG.Sammlung.abrechnungVerlangt .bekannteWohltaeter = false := by
  decide

/-! ## Vorarlberg -/

/-- **Frage:** Ein Vorarlberger Verein organisiert in Bayern eine Sammlung und leitet sie von Bregenz aus. Braucht er dafür eine
    Bewilligung?
    **Antwort:** Ja, er braucht eine Bewilligung, auch wenn die Sammlung außerhalb des Landes stattfindet, sofern sie vom Land aus
    veranlasst und geleitet wird (§ 1 Abs 2). Ohne Bewilligung ist sie nicht zulässig. -/
theorem frage_vbg_ausland : AustrianLawLean.VbgSG.Sammlung.bewilligungspflichtig ⟨true, false, false, true, false⟩ = true ∧
    AustrianLawLean.VbgSG.Sammlung.verbotFrei ⟨true, false, false, true, false⟩ = .nein := by
  decide

/-- **Frage:** Darf ein Dreizehnjähriger bei einer bewilligten Sammlung in Vorarlberg Geld einsammeln?
    **Antwort:** Nein, wenn die Bewilligung die Vorgabe des Mindestalters von vierzehn Jahren enthält (§ 5 Abs 2 lit c). Das Modell
    bildet nur den Vergleich der Altersjahre ab. -/
theorem frage_vbg_mindestalter : AustrianLawLean.VbgSG.Sammlung.sammlerAlterVorgabeErfuellt 13 = false := by
  decide

end AustrianLawLean.Fragen.Sammlungen

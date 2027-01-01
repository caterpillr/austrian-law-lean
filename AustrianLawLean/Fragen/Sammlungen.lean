import AustrianLawLean.Grundlagen.Sammlungsrecht
import AustrianLawLean.StmkSG.Sammlung
import AustrianLawLean.SbgSG.Sammlung
import AustrianLawLean.TirSG.Sammlung
import AustrianLawLean.KtnSG.Sammlung
import AustrianLawLean.WrSG.Sammlung
import AustrianLawLean.VbgSG.Sammlung

/-!
# Fragen: Sammlungen in den Ländern (Steiermark, Salzburg, Tirol, Kärnten, Wien, Vorarlberg)

Beispielfragen an die Module der sechs Sammlungsgesetze. Die Antworten gelten im Modell (siehe Dateikopf der Module) für Sachverhalte ab
dem Geltungsbeginn der gebrauchten Fassungen, mit den dort genannten Annahmen zur Zählweise. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Sammlungen

open AustrianLawLean.Grundlagen (Bundesland)
open AustrianLawLean.Grundlagen.Sammlungsrecht (netzaufrufBewilligungsfrei)

/-! ## Steiermark -/

/-- **Frage:** Ich möchte im Mai 2027 in Graz auf der Straße ohne Bewilligung Geld für einen guten Zweck sammeln. Darf ich das?
    **Antwort:** Nein, eine öffentliche Sammlung ohne Bewilligung ist nach dem Steiermärkischen Sammlungsgesetz nicht zulässig
    (§ 1). Das Modell nimmt an, dass die Sammlung nicht unter eine Ausnahme nach § 3 fällt und nicht in einer Dienststelle stattfindet. -/
theorem frage_stmk_ohne_bewilligung :
    AustrianLawLean.StmkSG.Sammlung.verbotFrei ⟨2027, 5, 3⟩ ⟨true, false, false, false⟩ = some .nein := by
  decide

/-- **Frage:** Mein Sohn ist 15 Jahre alt und möchte im Mai 2027 bei einer Straßensammlung am Vormittag helfen. Darf er als Sammler
    mitmachen?
    **Antwort:** Ja, vom Alter her: ab zwölf Jahren ist das in der Steiermark möglich, wenn es eine Straßensammlung am Tag ist (§ 5 Abs 4).
    Ein Elfjähriger darf dagegen nie als Sammler eingesetzt werden. Vertrauenswürdigkeit und Legitimation
    (§ 5 Abs 3) sind nicht geprüft. -/
theorem frage_stmk_sammler_fuenfzehn : AustrianLawLean.StmkSG.Sammlung.sammlerAltersOk ⟨2027, 5, 3⟩ 15 true true = some true ∧
    AustrianLawLean.StmkSG.Sammlung.sammlerAltersOk ⟨2027, 5, 3⟩ 11 true true = some false := by
  decide

/-! ## Salzburg -/

/-- **Frage:** Ich will während der Salzburger Festspiele 2027 in der Stadt Salzburg eine Sammlung durchführen und habe dafür eine
    Bewilligung. Reicht das?
    **Antwort:** Nein, solange kein Bescheid der Landesregierung nach § 7 Abs 4 vorliegt. Während der Festspiele darf in der Stadt
    keine öffentliche Sammlung bewilligt oder abgehalten werden (§ 7 Abs 2). -/
theorem frage_sbg_festspiele : AustrianLawLean.SbgSG.Sammlung.verbotFrei ⟨2027, 8, 2⟩
    ⟨true, false, true, true, false, false, false, false, false, false, .offen⟩ = some .nein := by
  decide

/-- **Frage:** Eine Partei oder eine Rettungsorganisation will in Salzburg ab 14. 6. 2027 sammeln und nicht nur bei einem
    begrenzten Personenkreis. Kommt die Anzeige am 1. 6. 2027 noch rechtzeitig?
    **Antwort:** Nein, der vierzehnte Tag vor Beginn war Montag, der 31. 5. (§ 3 Abs 2, das Modell zählt 14 Tage, Lesart). Ist der
    vierzehnte Tag ein Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, ist die Anzeige sicher rechtzeitig bis zum letzten Tag
    davor, der keiner davon ist; danach bis einschließlich des vierzehnten Tages ist es offen. -/
theorem frage_sbg_anzeige : AustrianLawLean.SbgSG.Sammlung.anzeigeRechtzeitig ⟨2027, 6, 14⟩ ⟨2027, 6, 1⟩ = some .nein ∧
    AustrianLawLean.SbgSG.Sammlung.anzeigeRechtzeitig ⟨2027, 6, 13⟩ ⟨2027, 5, 30⟩ = some .offen := by
  decide

/-! ## Tirol -/

/-- **Frage:** Ich habe in Innsbruck eine Sammlung öffentlich angekündigt, bevor die Bewilligung rechtskräftig war, und bekomme sie
    danach. War damit alles in Ordnung?
    **Antwort:** Nein, die Ankündigung vor Rechtskraft war verboten (§ 2 Abs 2 lit a). Die später bewilligte Sammlung selbst steht
    dem Gesetz im Modell nicht entgegen. -/
theorem frage_tir_ankuendigung :
    AustrianLawLean.TirSG.Sammlung.ankuendigungVerboten ⟨2027, 5, 3⟩ ⟨true, false, true, false, true⟩ = some true ∧
    AustrianLawLean.TirSG.Sammlung.verbotFrei ⟨2027, 6, 1⟩ ⟨true, false, true, false, true⟩ = some .ja := by
  decide

/-- **Frage:** Ich verkaufe in Tirol Kerzen und schreibe dazu, dass ein Teil des Erlöses für einen gemeinnützigen Zweck ist. Darf ich das?
    **Antwort:** Nein, wenn nicht der gesamte Erlös nach Abzug der Kosten dem Zweck zufließt (§ 2 Abs 2 lit b). -/
theorem frage_tir_warenhinweis :
    AustrianLawLean.TirSG.Sammlung.warenhinweisZulaessig ⟨2027, 5, 3⟩ true false = some false := by
  decide

/-! ## Kärnten -/

/-- **Frage:** Ein Verein wirbt in Kärnten auf der Straße um Mitglieder, und es ist nicht klar, ob es um dauerhafte Mitgliedschaft
    oder um Geld geht. Darf er das ohne Sammlungsbewilligung?
    **Antwort:** Offen. Ob eine Vereinsaufforderung eine Sammlung ist, hängt an einer Wertung nach § 1 Abs 4. Zum ähnlichen
    niederösterreichischen Gesetz hat der VwGH (13. 2. 1991, 90/01/0217) eine Werbung von ‚Förderern‘, die nur auf jährliche
    Zahlungen zielte, als bewilligungspflichtige Sammlung angesehen. -/
theorem frage_ktn_verein :
    AustrianLawLean.KtnSG.Sammlung.verbotFrei ⟨2027, 5, 3⟩ ⟨false, .offen, false, false, false⟩ = some .offen := by
  decide

/-- **Frage:** Ich will in Kärnten ab 28. 6. 2027 sammeln und bringe den Antrag am 1. 6. 2027 ein. Reicht die Frist?
    **Antwort:** Nein, der 28. Tag vor Beginn war Montag, der 31. 5.: der Antrag muss spätestens vier Wochen vor Beginn eingebracht
    werden (§ 3 Abs 1; das Modell zählt 28 Tage, Lesart). -/
theorem frage_ktn_antragsfrist :
    AustrianLawLean.KtnSG.Sammlung.antragRechtzeitig ⟨2027, 6, 28⟩ ⟨2027, 6, 1⟩ = some .nein := by
  decide

/-! ## Wien -/

/-- **Frage:** Meine letzte Sammlung in Wien ist noch nicht abgerechnet bzw. die Abrechnung noch nicht zur Kenntnis genommen.
    Durfte mir der Magistrat im Mai 2027 trotzdem die nächste Straßensammlung bewilligen?
    **Antwort:** Nein, vor Kenntnisnahme der Abrechnung darf die Bewilligung nicht erteilt werden (§ 6 Abs 3, Lesart: gemeint ist
    die Abrechnung der früheren Sammlung desselben Veranstalters). Ob eine trotzdem erteilte Bewilligung unwirksam ist, regelt der
    Text nicht. -/
theorem frage_wien_abrechnung :
    AustrianLawLean.WrSG.Sammlung.bewilligungRechtswidrig ⟨2027, 5, 3⟩ ⟨true, false, true, .strasse, true⟩ = some true := by
  decide

/-- **Frage:** Ein Sammelbuch bei bekannten Wohltätern: Macht die ausstehende Abrechnung einer früheren Sammlung die Bewilligung
    nach § 6 Abs 3 rechtswidrig?
    **Antwort:** Nein, diese Form ist von § 6 Abs 3 nicht erfasst. Die Pflicht zur Rechnungslegung (§ 6 Abs 1) bleibt. -/
theorem frage_wien_sammelbuch : AustrianLawLean.WrSG.Sammlung.bewilligungRechtswidrig ⟨2027, 5, 3⟩
    ⟨true, false, true, .bekannteWohltaeter, true⟩ = some false := by
  decide

/-! ## Vorarlberg -/

/-- **Frage:** Ein Vorarlberger Verein organisiert in Bayern eine Sammlung und leitet sie von Bregenz aus. Braucht er dafür eine
    Bewilligung?
    **Antwort:** Ja, er braucht eine Bewilligung, auch wenn die Sammlung außerhalb des Landes stattfindet, sofern sie vom Land aus
    veranlasst und geleitet wird (§ 1 Abs 2). Ohne Bewilligung ist sie nicht zulässig. -/
theorem frage_vbg_ausland :
    AustrianLawLean.VbgSG.Sammlung.bewilligungspflichtig ⟨2027, 5, 3⟩ ⟨true, false, false, true, false⟩ = some true ∧
    AustrianLawLean.VbgSG.Sammlung.verbotFrei ⟨2027, 5, 3⟩ ⟨true, false, false, true, false⟩ = some .nein := by
  decide

/-- **Frage:** Darf ein Dreizehnjähriger bei einer im Mai 2027 bewilligten Sammlung in Vorarlberg Geld einsammeln?
    **Antwort:** Nein, wenn die Bewilligung die Vorgabe des Mindestalters von vierzehn Jahren enthält (§ 5 Abs 2 lit c). Das Modell
    bildet nur den Vergleich der Altersjahre ab. -/
theorem frage_vbg_mindestalter :
    AustrianLawLean.VbgSG.Sammlung.sammlerAlterVorgabeErfuellt ⟨2027, 5, 3⟩ 13 = some false := by
  decide

/-! ## Aufruf im Internet -/

/-- **Frage:** Darf ich ohne Bewilligung auf meiner Website um Spenden auf mein Konto bitten?
    **Antwort:** Offen, das hängt vom Land ab. In Kärnten (§ 2 lit d K-SG) und Wien (§ 1 Abs 3) sagt es der Text: ein Aufruf im
    Internet braucht keine Bewilligung. In Oberösterreich ist ein Aufruf auf Ihrer Website keine Sammlung, weil nur das Sammeln von Haus
    zu Haus oder von Person zu Person erfasst ist. Die Gesetze der Steiermark, Tirols und Vorarlbergs nennen Versand, Presse oder Rundfunk,
    aber kein Internet, Salzburg erfasst jede schriftliche Aufforderung und nennt das Internet nicht: dort lässt das Modell die
    Frage offen. -/
theorem frage_netzaufruf : netzaufrufBewilligungsfrei .kaernten = some .ja ∧ netzaufrufBewilligungsfrei .wien = some .ja ∧
    netzaufrufBewilligungsfrei .oberoesterreich = some .ja ∧ netzaufrufBewilligungsfrei .steiermark = some .offen ∧ netzaufrufBewilligungsfrei .salzburg = some .offen ∧
    netzaufrufBewilligungsfrei .tirol = some .offen ∧ netzaufrufBewilligungsfrei .vorarlberg = some .offen := by
  decide

end AustrianLawLean.Fragen.Sammlungen

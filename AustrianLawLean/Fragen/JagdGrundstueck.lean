import AustrianLawLean.JagdFischerei.Uebersicht

/-!
# Fragen: Jagd auf dem eigenen Grund und Gastkarten beim Fischen

Beispielfragen an die Module zum Ruhen der Jagd, zur Meldefrist und zur burgenländischen Fischergastkarte. Die Antworten gelten
im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JagdGrundstueck

open AustrianLawLean.JagdFischerei.Grundstueck

/-- **Frage:** Mein Grundstück in Niederösterreich ist fest eingezäunt, Rehe kommen aber durch. Kann ich das Ruhen der Jagd
    beantragen?
    **Antwort:** Nein, nach § 17 Abs 2 NÖ Jagdgesetz nicht: Die Einfriedung muss schalenwilddicht sein. Ist sie das, verfügt die
    Behörde das Ruhen auf Antrag, allerdings erst auf die Dauer der nächstfolgenden Jagdperiode. -/
theorem frage_noe_zaun_undicht :
    NOeJagdG.Grund.ruhen { leer with fest := true, nurDurchTore := true, schalenwilddicht := false } = .keines ∧
      NOeJagdG.Grund.ruhen { leer with fest := true, nurDurchTore := true, schalenwilddicht := true } = .aufAntrag ∧
      NOeJagdG.Grund.antragWirktAb = .naechsteJagdperiode := by
  decide

/-- **Frage:** Ich habe in Salzburg meine Wiese fest eingezäunt. Muss ich bei der Behörde etwas beantragen, damit dort nicht
    gejagt wird?
    **Antwort:** Nein, bei der Behörde nicht: Das Ruhen beginnt, sobald Sie dem Jagdinhaber mitteilen, dass Sie die Jagd dort
    nicht gestatten (§ 10 Abs 2 Salzburger Jagdgesetz). Ein gewöhnlicher Weidezaun genügt dafür nicht. -/
theorem frage_sbg_verstaendigung :
    SbgJagdG.Grund.ruhen { leer with fest := true, nurDurchTore := true } = .nachVerstaendigung ∧
      SbgJagdG.Grund.ruhen { leer with fest := true, nurDurchTore := true, nurWeidezaun := true } = .keines := by
  decide

/-- **Frage:** Wild hat in Oberösterreich mein Feld beschädigt, ich habe es vor vier Wochen bemerkt und noch nichts gemeldet. Bin
    ich zu spät?
    **Antwort:** Vermutlich ja: Der Anspruch ist unverzüglich, spätestens drei Wochen nach Bekanntwerden bei der jagdausübungsberechtigten
    Person geltend zu machen (§ 67 Abs 2 Oö. Jagdgesetz). Eine Ausnahme steht in Satz 2: War niemand erreichbar, kann man binnen einer
    weiteren Woche beim Bürgermeister melden. Vier Wochen liegen auch dann an der Grenze oder darüber. Der Satz prüft nur die Zahlen:
    drei Wochen plus eine sind vier. -/
theorem frage_ooe_vier_wochen : OoeJagdG.Grund.meldefristTage + 7 = 4 * 7 ∧ OoeJagdG.Grund.meldefristTage < 4 * 7 := by decide

/-- **Frage:** Ich habe noch nirgends eine Fischereikarte und möchte im Burgenland eine Gastkarte. Bekomme ich sie?
    **Antwort:** Nein: Die Gastkarte darf nur an Personen gehen, die eine gültige Karte eines anderen Bundeslandes oder eine
    gleichwertige Berechtigung eines EU-Staates haben (§ 27 Abs 1 Bgld. FischG 2022). Unter Begleitung und Aufsicht einer
    volljährigen Person mit Karte, die jederzeit eingreifen kann, dürfen Sie mitfischen (§ 25 Abs 5). Zum Erlaubnisschein (Lizenz)
    fragen Sie vorher den Fischereiausübungsberechtigten; in seiner Gegenwart braucht es keinen (§ 25 Abs 4). -/
theorem frage_bgld_gast_ohne_karte :
    BgldFischG.Karte.gastkarteAusgeschlossen false = true ∧ BgldFischG.Karte.ohneKarteUnterAufsicht true true true = true ∧
      BgldFischG.Karte.ohneKarteUnterAufsicht true true false = false := by
  decide

end AustrianLawLean.Fragen.JagdGrundstueck

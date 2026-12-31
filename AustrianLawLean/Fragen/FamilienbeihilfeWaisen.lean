import AustrianLawLean.FLAG.WaisenVolljaehrig

/-!
# Fragen zur Familienbeihilfe für erwachsene Waisen und Kinder ohne Unterhalt der Eltern

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FamilienbeihilfeWaisen

open AustrianLawLean.FLAG
open AustrianLawLean.FLAG.WaisenVolljaehrig

/-- **Frage:** Ihre Eltern sind gestorben, Sie sind 21, studieren im zweiten Jahr und haben den Leistungsnachweis. Bekommen Sie
    die Familienbeihilfe selbst?

    **Antwort:** Ja, wenn Sie in Österreich leben, niemand sonst sie für Sie bekommt, Ihnen kein Ehegatte Unterhalt schuldet und
    Sie in der Studienzeit sind (§ 6 Abs 1 und 2 lit a FLAG). -/
example : anspruch musterLage musterWaise musterPerson (.ausbildung musterStudium) = some .ja := by decide

/-- **Frage:** Ihre Eltern leben, zahlen Ihnen aber nicht den überwiegenden Unterhalt. Können Sie mit 21 im Studium die
    Familienbeihilfe selbst bekommen?

    **Antwort:** Ja, unter denselben Voraussetzungen wie eine Vollwaise, solange nicht die öffentliche Hand Ihren Unterhalt ganz
    trägt (§ 6 Abs 5 FLAG). -/
example : anspruch musterLage { musterWaise with vater := .lebtBekannt, mutter := .lebtBekannt } musterPerson (.ausbildung musterStudium)
    = some .ja := by decide

/-- **Frage:** Ihre Eltern sind gestorben, Sie können sich wegen einer Behinderung, die vor 21 eingetreten ist, dauernd nicht selbst erhalten, führen einen
    eigenen Haushalt, und Ihr Unterhalt wird ganz aus der Sozialhilfe bezahlt. Gibt es trotzdem Familienbeihilfe?

    **Antwort:** Ja, ohne Altersgrenze, wenn die übrigen Voraussetzungen erfüllt sind (§ 6 Abs 2 lit d und Abs 5 FLAG). -/
example :
    anspruch ⟨.amGeburtstag, ⟨1986, 3, 15⟩, ⟨2026, 12, 1⟩, false⟩ { musterWaise with unterhaltGanzOeffentlich := true }
      musterBehindert (.erwerbsunfaehig ⟨⟨⟨2005, 6, 1⟩, false, .ja⟩, .ja⟩) = some .ja := by decide

/-- **Frage:** Und wenn Sie in derselben Lage keinen eigenen Haushalt führen, etwa in einer Einrichtung wohnen, die ganz die
    öffentliche Hand bezahlt?

    **Antwort:** Nein, dann gibt es nach § 6 Abs 2 lit d FLAG keinen eigenen Anspruch. Tragen Sie selbst etwas zum Unterhalt bei,
    ist er nicht ganz öffentlich getragen und das Ergebnis ein anderes. -/
example :
    anspruch ⟨.amGeburtstag, ⟨1986, 3, 15⟩, ⟨2026, 12, 1⟩, false⟩ { musterWaise with unterhaltGanzOeffentlich := true }
      musterBehindert (.erwerbsunfaehig ⟨⟨⟨2005, 6, 1⟩, false, .ja⟩, .nein⟩) = some .nein := by decide

/-- **Frage:** Sie sind Vollwaise, 21 und machen ein Freiwilliges Sozialjahr. Zählt das?

    **Antwort:** Ja, bis 24, wie bei Kindern mit Eltern (§ 6 Abs 2 lit k FLAG). -/
example : anspruch musterLage musterWaise musterPerson (.freiwilligendienst (.dienst .sozialjahr)) = some .ja := by decide

/-- **Frage:** Sie sind Vollwaise, haben am 20. Juni 2026 die Schule abgeschlossen und wollen nicht weiterlernen. Gibt es die
    Familienbeihilfe im November 2026?

    **Antwort:** Nein, aus dem Buchstaben für die Zeit nach der Schule nicht: Ohne weitere Ausbildung reicht er nur vier Monate
    nach dem Abschluss. Wer die Ausbildung zum frühestmöglichen Zeitpunkt später beginnt, ist anders zu beurteilen
    (§ 6 Abs 2 lit b FLAG). -/
example :
    anspruch { musterLage with stichtag := ⟨2026, 11, 1⟩ } musterWaise musterPerson (.nachSchule (some ⟨2026, 6, 20⟩) .keine)
      = some .nein := by decide

end AustrianLawLean.Fragen.FamilienbeihilfeWaisen

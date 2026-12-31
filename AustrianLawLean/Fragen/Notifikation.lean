import AustrianLawLean.BgldNotifG.Stillhaltefrist
import AustrianLawLean.StmkNotifG.Stillhaltefrist

/-!
# Fragen: Notifikation technischer Vorschriften in Burgenland und der Steiermark

Beispielfragen an die Module `BgldNotifG` (Burgenländisches Notifikationsgesetz, § 4) und `StmkNotifG`
(Steiermärkisches Notifikationsgesetz 2017, §§ 4 und 5). Die Antworten gelten im Modell (siehe Dateikopf der
Module): Frist ab dem Eingang bei der Europäischen Kommission, ohne Ausnahme nach dem Gesetz, mit der Lesart zum
Ende an einem Feiertag. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Notifikation

open AustrianLawLean.BgldNotifG AustrianLawLean.StmkNotifG

/-- **Frage:** Das Land Burgenland hat eine technische Vorschrift am 15. Jänner 2027 bei der Europäischen Kommission notifiziert. Darf die Landesregierung sie am 14. April 2027 erlassen?
    **Antwort:** Nein. Ohne Verlängerung läuft die Dreimonatsfrist bis zum 15. April 2027 (§ 4 Abs 1 Bgld. Notifikationsgesetz). -/
theorem frage_bgld_vor_ablauf :
    erlassenZulaessig beispielGrundfrist ⟨2027, 4, 14⟩ = .nein := by
  decide

/-- **Frage:** Im Burgenland wurde am 15. Februar 2027 notifiziert, und die Kommission hat keine Verlängerung ausgelöst. Darf die Vorschrift am 16. Mai 2027 erlassen werden, einem Sonntag?
    **Antwort:** Das ist offen. Das Ende fällt auf den Samstag, 15. Mai 2027, und der Pfingstmontag (17. Mai 2027) ist frei. Ob die Frist dann bis zum Dienstag, 18. Mai 2027, läuft, sagt das Gesetz nicht (§ 4 Abs 1). -/
theorem frage_bgld_pfingsten :
    erlassenZulaessig beispielSamstagPfingsten ⟨2027, 5, 16⟩ = .offen := by
  decide

/-- **Frage:** Das Burgenland hat am 15. Jänner 2027 notifiziert. Die Kommission hat innerhalb der Dreimonatsfrist ihre Absicht zu einer eigenen Regelung bekanntgegeben und am 1. Juni 2027 darauf verzichtet; eine ausführliche Stellungnahme gibt es nicht. Darf die Vorschrift am 2. Juni 2027 erlassen werden, wenn keine Ausnahme nach § 4 Abs 4 vorliegt?
    **Antwort:** Ja. Die Mitteilung beendet die Frist vorzeitig (§ 4 Abs 3 Bgld. Notifikationsgesetz); der Tag der Mitteilung selbst ist offen. -/
theorem frage_bgld_vorzeitig :
    erlassenZulaessig beispielVorzeitig ⟨2027, 6, 2⟩ = .ja := by
  decide

/-- **Frage:** Die Steiermark hat einen Entwurf am 15. Jänner 2027 notifiziert, eine ausführliche Stellungnahme zum freien Warenverkehr ist innerhalb von drei Monaten eingegangen. Darf der Landtag den Entwurf am 14. Juli 2027 beschließen?
    **Antwort:** Nein. Die Frist beträgt dann sechs Monate und endet am 15. Juli 2027 (§ 5 Abs 1 Z 2 lit a Steiermärkisches Notifikationsgesetz 2017). Ob ein Beschluss am 15. Juli selbst zulässig ist, ist offen. -/
theorem frage_stmk_warenstellungnahme :
    beschlussZulaessig StmkNotifG.beispielWarenStellungnahme ⟨2027, 7, 14⟩ = .nein := by
  decide

/-- **Frage:** Ein Entwurf in der Steiermark wurde vor dem 4. Juli 2017 notifiziert. Darf der Landtag ihn nach dem Stillhalt von 2017 beschließen?
    **Antwort:** Das ist offen. Für ältere Notifikationen galt das Steiermärkische Notifikationsgesetz 1998, das hier nicht gelesen ist; § 9 und § 10 des Gesetzes von 2017 regeln nur Inkrafttreten und Außerkrafttreten, keine Übergangsregel. -/
theorem frage_stmk_altes_recht :
    beschlussZulaessig StmkNotifG.beispielAlteFassung ⟨2017, 6, 1⟩ = .offen := by
  decide

end AustrianLawLean.Fragen.Notifikation

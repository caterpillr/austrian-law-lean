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

/-- **Frage:** Sie warten im Burgenland auf eine neue technische Vorschrift, die am 15. Jänner 2027 bei der Europäischen Kommission notifiziert wurde. Darf die Landesregierung sie am 14. April 2027 erlassen?
    **Antwort:** Nein. Ohne Verlängerung läuft die Dreimonatsfrist bis zum 15. April 2027 (§ 4 Abs 1 Bgld. Notifikationsgesetz). -/
theorem frage_bgld_vor_ablauf :
    erlassenZulaessig beispielGrundfrist ⟨2027, 4, 14⟩ = .nein := by
  decide

/-- **Frage:** Sie verfolgen einen steirischen Gesetzesentwurf, der am 15. Jänner 2027 notifiziert wurde. Innerhalb von drei Monaten ging eine ausführliche Stellungnahme zum freien Warenverkehr ein. Darf der Landtag den Entwurf am 14. Juli 2027 beschließen?
    **Antwort:** Nein. Die Frist beträgt dann sechs Monate und endet am 15. Juli 2027 (§ 5 Abs 1 Z 2 lit a Steiermärkisches Notifikationsgesetz 2017). Ob ein Beschluss am 15. Juli selbst zulässig ist, ist offen. -/
theorem frage_stmk_warenstellungnahme :
    beschlussZulaessig StmkNotifG.beispielWarenStellungnahme ⟨2027, 7, 14⟩ = .nein := by
  decide

end AustrianLawLean.Fragen.Notifikation

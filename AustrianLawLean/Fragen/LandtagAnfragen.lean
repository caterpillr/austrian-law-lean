import AustrianLawLean.KLTGO.Anfragen
import AustrianLawLean.SLTGOG.Anfragen
import AustrianLawLean.StmkLTGO.Anfragen

/-!
# Fragen: Anfragen und Fristen in Landtagen (Kärnten, Salzburg, Steiermark)

Beispielfragen an die Module `KLTGO.Anfragen`, `SLTGOG.Anfragen` und `StmkLTGO.Anfragen` (Geschäftsordnungen laut RIS-Text vom
30. 12. 2026). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandtagAnfragen

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sie fragen als Mitglied des Kärntner Landtages schriftlich beim Landesrat nach, und die Anfrage wird ihm am 2. März
    2026 schriftlich mitgeteilt. Seine Antwort kommt am 3. April: Ist sie noch rechtzeitig?
    **Antwort:** Nein. Er hat innerhalb eines Monats ab der schriftlichen Mitteilung schriftlich zu antworten, also bis
    2. April. Haben Sie eine mündliche Antwort verlangt und ist in diesem Monat eine Sitzung, antwortet er stattdessen dort
    mündlich, wenn er nicht verhindert ist (§ 22 Abs 6 K-LTGO). -/
theorem frage_kaernten_anfrage_antwortfrist :
    KLTGO.Anfragen.schriftlichRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = some .nein ∧
    KLTGO.Anfragen.schriftlichRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Sie verlangen als Mitglied des Kärntner Landtages am Donnerstag, dem 2. April 2026, Einsicht in einen Akt. Die Einsicht
    wird Ihnen am Mittwoch, dem 15. April, gewährt: War das rechtzeitig?
    **Antwort:** Ja. Die Einsicht ist innerhalb von acht Tagen zu gewähren, Samstage, Sonn- und Feiertage zählen nicht, und der
    Ostermontag ist ein Feiertag (§ 24a Abs 3 K-LTGO). -/
theorem frage_kaernten_akteneinsicht :
    KLTGO.Anfragen.einsichtRechtzeitig ⟨2026, 4, 2⟩ ⟨2026, 4, 15⟩ = some true := by
  decide +kernel

/-- **Frage:** Sie richten im Salzburger Landtag eine schriftliche Anfrage an die Landesregierung, und der Landeshauptmann
    überträgt die Beantwortung an ein anderes Regierungsmitglied; sie wird am 2. März 2026 zugestellt. Kommt die Antwort am 20. April noch rechtzeitig?
    **Antwort:** Ja. Die Frist beträgt sechs Wochen und verlängert sich bei einer solchen Übertragung um eine Woche
    (§ 77 Abs 1 LTGOG). -/
theorem frage_salzburg_uebertragene_anfrage :
    SLTGOG.Anfragen.antwortRechtzeitig true ⟨2026, 3, 2⟩ ⟨2026, 4, 20⟩ = some .ja ∧
    SLTGOG.Anfragen.antwortRechtzeitig true ⟨2026, 3, 2⟩ ⟨2026, 4, 21⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Ihre Anfrage an die Salzburger Landesregierung wurde übertragen, am 2. März 2026 zugestellt und nicht beantwortet.
    Eine Präsidialkonferenz findet nicht statt. Sie bringen am 14. April um 10 Uhr das Verlangen nach einem Verweis für das Regierungsmitglied zur Sitzung am 16. April ein: Geht
    das schon?
    **Antwort:** Offen. Der Verweis knüpft an die Frist des ersten Satzes (sechs Wochen) an, die Verlängerung um eine Woche steht im
    zweiten; der Text sagt nicht, welche gilt (§ 77 Abs 1 und 1a LTGOG). -/
theorem frage_salzburg_verweis_bei_uebertragung :
    SLTGOG.Anfragen.verweisVerlangbar true false false false ⟨2026, 3, 2⟩ ⟨2026, 4, 16⟩ ⟨2026, 4, 14⟩ 600 none = some .offen := by
  decide +kernel

/-- **Frage:** Im steirischen Landtag redet ein Regierungsmitglied in der Aktuellen Stunde 15 Minuten. Verlängert sich die Stunde
    dadurch?
    **Antwort:** Nein. Erst wenn die Regierung insgesamt mehr als 15 Minuten spricht, verlängert sich die Redezeit um das, was darüber
    liegt (§ 71 Abs 4 GeoLT 2005). Der Text nennt die Gesamtredezeit; das Modell liest sie als Dauer der Stunde. -/
theorem frage_steiermark_aktuelle_stunde :
    StmkLTGO.Anfragen.aktuelleStundeDauer false 15 = 60 ∧ StmkLTGO.Anfragen.aktuelleStundeDauer false 20 = 65 := by
  decide

/-- **Frage:** Die Antwort auf Ihre Anfrage im steirischen Landtag wird am Mittwoch, dem 25. März 2026, veröffentlicht. Können Sie die
    Besprechung noch am Mittwoch, dem 1. April, verlangen?
    **Antwort:** Offen. Das Verlangen ist binnen fünf Werktagen einzubringen, und der Text sagt nicht, ob der Samstag dazuzählt: Zählt
    er, war der 31. März der letzte Tag, sonst der 1. April (§ 67 Abs 2 GeoLT 2005). -/
theorem frage_steiermark_besprechung_samstag :
    StmkLTGO.Anfragen.besprechungRechtzeitig ⟨2026, 3, 25⟩ ⟨2026, 4, 1⟩ = some .offen := by
  decide +kernel

end AustrianLawLean.Fragen.LandtagAnfragen

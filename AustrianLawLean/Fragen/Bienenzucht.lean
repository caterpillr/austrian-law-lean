import AustrianLawLean.NOeBZG.Abstand
import AustrianLawLean.NOeBZG.Wanderung
import AustrianLawLean.NOeBZG.Schutzgebiet
import AustrianLawLean.BgldBelegstellen.Schutzgebiet

/-!
# Fragen: Bienenstände, Wanderbienen und Belegstellen (Niederösterreich und Burgenland)

Beispielfragen an die Module `NOeBZG/*` (NÖ Bienenzuchtgesetz, LGBl. 6320-5) und `BgldBelegstellen/Schutzgebiet`
(Verordnungen über die Schutzgebiete zweier Belegstellen im Burgenland). Die Antworten gelten im Modell, mit den
Lesarten aus den Dateiköpfen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bienenzucht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sie möchten in Niederösterreich Ihren Wanderbienenstand 150 m (Luftlinie) von einem anderen Bienenstand
    aufstellen. Ist das erlaubt?
    **Antwort:** Nein, es sei denn, alle Inhaber benachbarter Bienenstände haben einer Abweichung zugestimmt. Ohne diese
    Zustimmung gilt der Mindestabstand von 200 m (§ 7 Abs 1 und 2 NÖ Bienenzuchtgesetz). -/
theorem frage_bienen_noe_wanderstand_150m :
    AustrianLawLean.NOeBZG.Abstand.wanderstandAbstandGenuegt 150 false = false ∧
    AustrianLawLean.NOeBZG.Abstand.wanderstandAbstandGenuegt 150 true = true := by
  decide

/-- **Frage:** Genügt in Niederösterreich eine Meldung am Freitag, 7. Mai 2027, wenn Ihr Wanderbienenstand ab Samstag,
    8. Mai 2027, aufgestellt werden soll?
    **Antwort:** Nein: Die Meldung muss mindestens fünf Tage vor der Zuwanderung erfolgen. Am Montag, 3. Mai 2027, schriftlich
    gemeldet, genügt sie (§ 8 Abs 1 NÖ Bienenzuchtgesetz). -/
theorem frage_bienen_noe_wanderung_meldung :
    AustrianLawLean.NOeBZG.Wanderung.meldefristW ⟨2027, 5, 3⟩ ⟨2027, 5, 8⟩ = some .ja ∧
    AustrianLawLean.NOeBZG.Wanderung.meldefristW ⟨2027, 5, 7⟩ ⟨2027, 5, 8⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Sie haben in Niederösterreich am Montag, 3. Mai 2027, Ihre Zuwanderung schriftlich gemeldet. Der Platz liegt
    nicht im Schutzgebiet einer Reinzuchtbelegstelle. Gilt die Aufstellung als bewilligt, wenn bis Montag, 10. Mai 2027, keine
    Untersagung gekommen ist?
    **Antwort:** Ja: Wird die Aufstellung nicht innerhalb von drei Werktagen nach der Meldung untersagt, gilt sie als bewilligt.
    Hier sind das Dienstag, Mittwoch und Freitag, 7. Mai 2027 (Donnerstag, 6. Mai, ist Feiertag). Wurde sie in dieser Frist
    untersagt, gilt sie nicht als bewilligt. Das gilt nicht im Schutzgebiet einer Reinzuchtbelegstelle, und Zustimmung und
    Haftpflichtversicherung brauchen Sie trotzdem (§§ 6, 8 Abs 3 und 10 Abs 4 NÖ Bienenzuchtgesetz). -/
theorem frage_bienen_noe_wanderung_bewilligt :
    AustrianLawLean.NOeBZG.Wanderung.zuwanderungBewilligt false ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ none = .ja ∧
    AustrianLawLean.NOeBZG.Wanderung.zuwanderungBewilligt false ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ (some ⟨2027, 5, 7⟩) = .nein ∧
    AustrianLawLean.NOeBZG.Wanderung.zuwanderungBewilligt true ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ none = .nein := by
  decide +kernel

/-- **Frage:** Sie betreiben in Niederösterreich eine Reinzuchtbelegstelle. Genügen 10 Vatervölker, wenn 120 Königinnen
    gleichzeitig begattet werden?
    **Antwort:** Nein, es sind 15: Für je angefangene 50 Königinnen sind 5 Vatervölker aufzustellen, mindestens aber 10 während
    der Betriebszeit. Zu wenige Vatervölker sind eine Verwaltungsübertretung (§§ 10 Abs 3 und 12 Abs 1 Z 11 NÖ
    Bienenzuchtgesetz). -/
theorem frage_bienen_noe_vatervoelker_120 :
    AustrianLawLean.NOeBZG.Schutzgebiet.vatervoelker 120 true = 15 ∧
    AustrianLawLean.NOeBZG.Schutzgebiet.vatervoelker 120 false = 15 := by
  decide

/-- **Frage:** Dürfen Sie im Burgenland eine neue Wanderung zu einem Platz beginnen, der im Schutzgebiet der Belegstelle
    Mitterpullendorf liegt (höchstens 5 km Luftlinie vom Standort der Belegstelle)?
    **Antwort:** Nein: Neue Wanderungen in das Schutzgebiet sind unzulässig. Wandervölker, die bei Inkrafttreten der Verordnung
    dort standen, müssen mit dem Ende der Tracht abziehen. Wer gegen das Verbot verstößt, kann mit bis zu 220 Euro bestraft werden,
    ersatzweise Arrest bis zu zwei Wochen (§ 2 Z 1 der Verordnung über das Schutzgebiet der Belegstelle Mitterpullendorf; §§ 17
    Abs 2 und 19 Abs 1 Burgenländisches Bienenzuchtgesetz). -/
theorem frage_bienen_bgld_neue_wanderung :
    AustrianLawLean.BgldBelegstellen.Schutzgebiet.imSchutzgebiet 5000 = true ∧
    AustrianLawLean.BgldBelegstellen.Schutzgebiet.neueWanderungVerboten true = true ∧
    AustrianLawLean.BgldBelegstellen.Schutzgebiet.wandervolkMussAbziehen true false = some true ∧
    AustrianLawLean.BgldBelegstellen.Schutzgebiet.strafeWanderverbot ⟨2027, 4, 1⟩ = some ⟨220, 2⟩ := by
  decide +kernel

end AustrianLawLean.Fragen.Bienenzucht

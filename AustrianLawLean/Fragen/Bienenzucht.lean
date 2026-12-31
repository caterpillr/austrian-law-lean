import AustrianLawLean.NOeBZG.Abstand
import AustrianLawLean.NOeBZG.Wanderung
import AustrianLawLean.NOeBZG.Schutzgebiet
import AustrianLawLean.NOeBZG.Strafen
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

/-- **Frage:** Ich möchte in Niederösterreich meinen Wanderbienenstand 150 m (Luftlinie) von einem anderen Bienenstand
    aufstellen. Ist das erlaubt?
    **Antwort:** Nein, es sei denn, alle Inhaber benachbarter Bienenstände haben einer Abweichung zugestimmt (§ 7 Abs 1 und 2
    NÖ Bienenzuchtgesetz). Ohne diese Vereinbarung gilt der Mindestabstand von 200 m. -/
theorem frage_bienen_noe_wanderstand_150m :
    AustrianLawLean.NOeBZG.Abstand.wanderstandAbstandGenuegt 150 false = false ∧
    AustrianLawLean.NOeBZG.Abstand.wanderstandAbstandGenuegt 150 true = true := by
  decide

/-- **Frage:** Genügt in Niederösterreich eine Meldung am Freitag, 7. Mai 2027, für einen Wanderbienenstand, der ab Samstag,
    8. Mai 2027, aufgestellt werden soll?
    **Antwort:** Nein: Die Meldung muss mindestens fünf Tage vor der Zuwanderung erfolgen (§ 8 Abs 1 NÖ Bienenzuchtgesetz).
    Am Montag, 3. Mai 2027, schriftlich gemeldet, genügt sie. -/
theorem frage_bienen_noe_wanderung_meldung :
    AustrianLawLean.NOeBZG.Wanderung.meldefristW ⟨2027, 5, 3⟩ ⟨2027, 5, 8⟩ = some .ja ∧
    AustrianLawLean.NOeBZG.Wanderung.meldefristW ⟨2027, 5, 7⟩ ⟨2027, 5, 8⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Ich habe in Niederösterreich am Montag, 3. Mai 2027, gemeldet. Gilt meine Aufstellung als bewilligt, wenn bis
    Montag, 10. Mai 2027, nichts kam (und nichts untersagt wurde)?
    **Antwort:** Ja: Wird die Aufstellung innerhalb von drei Werktagen nach der Meldung nicht untersagt, gilt sie als bewilligt
    (§ 8 Abs 3). Hier sind das Dienstag, Mittwoch und Freitag, 7. Mai 2027 (der Donnerstag, 6. Mai, ist Feiertag); wurde sie
    untersagt, gilt sie nicht als bewilligt. Das Modell rechnet die Werktage nach § 33 Abs 2 AVG (Lesart). -/
theorem frage_bienen_noe_wanderung_bewilligt :
    AustrianLawLean.NOeBZG.Wanderung.zuwanderungBewilligt ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ none = .ja ∧
    AustrianLawLean.NOeBZG.Wanderung.zuwanderungBewilligt ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ (some ⟨2027, 5, 7⟩) = .nein := by
  decide +kernel

/-- **Frage:** Genügen meiner Reinzuchtbelegstelle in Niederösterreich 10 Vatervölker, wenn 120 Königinnen gleichzeitig begattet werden?
    **Antwort:** Nein, es sind 15: Für je angefangene 50 Königinnen sind 5 Vatervölker aufzustellen, also für 120 Königinnen 15; während der
    Betriebszeit gelten mindestens 10 (§ 10 Abs 3 NÖ Bienenzuchtgesetz). Zu wenige Vatervölker sind eine Verwaltungsübertretung
    (§ 12 Abs 1 Z 11). -/
theorem frage_bienen_noe_vatervoelker_120 :
    AustrianLawLean.NOeBZG.Schutzgebiet.vatervoelker 120 true = 15 ∧
    AustrianLawLean.NOeBZG.Schutzgebiet.vatervoelker 120 false = 15 := by
  decide

/-- **Frage:** Ist in Niederösterreich eine Geldstrafe von 3 000 Euro für einen Verstoß gegen die Mindestabstände zulässig?
    **Antwort:** Nein, die Geldstrafe ist höchstens 2 500 Euro (§ 12 Abs 2 NÖ Bienenzuchtgesetz). Die frühere Wanderkarte-Übertretung
    nach § 12 Abs 1 Z 6 ist seit 1. Jänner 2026 aufgehoben (§ 14 Abs 2); für Taten davor ist das offen. -/
theorem frage_bienen_noe_strafe_hoechstbetrag :
    AustrianLawLean.NOeBZG.Strafen.strafeZulaessig 250000 = true ∧
    AustrianLawLean.NOeBZG.Strafen.strafeZulaessig 250001 = false ∧
    AustrianLawLean.NOeBZG.Strafen.wanderkarteUebertretung ⟨2026, 1, 1⟩ = some false := by
  decide +kernel

/-- **Frage:** Darf ich im Burgenland eine neue Wanderung in das Schutzgebiet der Belegstelle Mitterpullendorf beginnen?
    **Antwort:** Nein: Neue Wanderungen in das Schutzgebiet sind unzulässig (§ 2 Z 1 der Verordnung über das Schutzgebiet der
    Belegstelle Mitterpullendorf, Burgenland). Wandervölker, die bei Inkrafttreten der Verordnung dort standen, müssen mit dem Ende
    der Tracht abziehen. -/
theorem frage_bienen_bgld_neue_wanderung :
    AustrianLawLean.BgldBelegstellen.Schutzgebiet.neueWanderungZulaessig true = false ∧
    AustrianLawLean.BgldBelegstellen.Schutzgebiet.wandervolkDarfBleiben false = false := by
  decide

/-- **Frage:** Reicht das Schutzgebiet der Belegstelle Mitterpullendorf (Burgenland) 5 km weit, und darüber hinaus nicht mehr?
    **Antwort:** Ja: Es reicht bis 5 km Luftlinie vom Standort der Belegstelle; die Grenze selbst zählt zum Schutzgebiet (Lesart; § 1
    der Verordnungen). Bei 5 001 m liegt das Gelände nicht mehr darin. -/
theorem frage_bienen_bgld_radius :
    AustrianLawLean.BgldBelegstellen.Schutzgebiet.imSchutzgebiet 5000 = true ∧
    AustrianLawLean.BgldBelegstellen.Schutzgebiet.imSchutzgebiet 5001 = false := by
  decide

end AustrianLawLean.Fragen.Bienenzucht

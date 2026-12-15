import AustrianLawLean.TirJagdG.Jagdkarte
import AustrianLawLean.StmkJagdG.Jagdkarte
import AustrianLawLean.VbgJagdG.Jagdkarte
import AustrianLawLean.BgldJagdG.Jagdkarte

/-!
# Fragen: Jagdkarte in vier Bundesländern

Beispielfragen an die Module `TirJagdG`, `StmkJagdG`, `VbgJagdG` und `BgldJagdG` (Jagdkarte, Gastkarte, Verweigerung). Die
Antworten gelten im Modell (siehe Dateikopf der Module), mit den dort genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JagdLaender

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Tirol: Berufsjäger mit 17 und Gastkarte -/

open TirJagdG.Jagdkarte in
/-- **Frage:** Ich bin 17 Jahre alt, mache eine Ausbildung zum Berufsjäger in Tirol, habe den Mitgliedsbeitrag bezahlt, die
    jagdliche Eignung nachgewiesen und einen Kurs in Erster Hilfe gemacht. Ich habe keine Verurteilung, kein Waffenverbot und keine
    gesundheitlichen Einschränkungen. Bekomme ich die Tiroler Jagdkarte?
    **Antwort:** Ja, für Personen in Ausbildung zum Berufsjäger gilt das 16. Lebensjahr (§ 28 Abs 1 Tiroler Jagdgesetz 2004),
    und die übrigen Voraussetzungen sind erfüllt. Ohne diese Ausbildung wären es 18 Jahre. -/
theorem frage_tirol_berufsjaeger_siebzehn :
    ausstellbar { beispiel 17 with berufsjaegerAusbildung := true } = ja ∧
    ausstellbar (beispiel 17) = nein := by
  decide

open TirJagdG.Jagdkarte in
/-- **Frage:** Ich bin 17 und habe eine gültige Jagdkarte aus Kärnten für das laufende Jagdjahr. Darf ich in Tirol als Gast
    jagen, und bekomme ich eine Jagdgastkarte?
    **Antwort:** Nein, die Jagdgastkarte erfordert das vollendete 18. Lebensjahr (§ 27a Abs 2 Tiroler Jagdgesetz 2004), auch mit
    einer Jagdkarte aus einem anderen Land. Mit 18 Jahren wäre es ja. -/
theorem frage_tirol_gast_siebzehn :
    gastkarte { lebensjahre := 17, jagdkarteAnderesLand := true, auslaendischeBerechtigung := false } = false ∧
    gastkarte { lebensjahre := 18, jagdkarteAnderesLand := true, auslaendischeBerechtigung := false } = true := by
  decide

/-! ## Steiermark: Sechzehnjähriger mit Zustimmung und Verurteilung -/

open StmkJagdG.Jagdkarte in
/-- **Frage:** Mein Sohn ist 16 Jahre alt und hat die Jägerprüfung in der Steiermark bestanden. Ich als gesetzlicher Vertreter
    stimme dem Antrag zu; eine Waffen-Ausnahmegenehmigung haben wir nicht. Er hat keine Verurteilung und keine gesundheitlichen
    Einschränkungen. Bekommt er die Jagdkarte?
    **Antwort:** Ja, die Zustimmung des gesetzlichen Vertreters genügt: Die Verweigerung nach § 41 lit b Steiermärkisches
    Jagdgesetz 1986 setzt voraus, dass weder Zustimmung noch Waffen-Ausnahmegenehmigung vorliegt (Lesart, siehe Modul). Ohne beides
    wäre die Karte zu verweigern: Nein. -/
theorem frage_stmk_sechzehn_zustimmung :
    ausstellbar { beispiel 16 with zustimmungVertreter := true } = ja ∧
    ausstellbar (beispiel 16) = nein := by
  decide

open StmkJagdG.Jagdkarte in
/-- **Frage:** Ich wurde vor zwei Jahren wegen eines Verbrechens verurteilt, die Strafe ist verbüßt. Die Frist von fünf Jahren
    läuft noch. Darf ich eine Jagdkarte in der Steiermark bekommen, wenn ich die Jägerprüfung habe und sonst nichts vorliegt?
    **Antwort:** Nein, solange die Frist nach § 41 lit f Steiermärkisches Jagdgesetz 1986 läuft, ist die Karte zu verweigern. Ob
    die Frist läuft, ist eine Tatsache, die das Modell nicht selbst berechnet. Nach Fristende wäre es ja. -/
theorem frage_stmk_verbrechen_frist :
    ausstellbar { beispiel 40 with verbrechen := true, verbrechenFristLaeuft := true } = nein ∧
    ausstellbar { beispiel 40 with verbrechen := true, verbrechenFristLaeuft := false } = ja := by
  decide

/-! ## Vorarlberg: Siebzehnjährige und Gästejagdkarte -/

open VbgJagdG.Jagdkarte in
/-- **Frage:** Ich bin 17 Jahre alt, habe die Jagdprüfung in Vorarlberg bestanden, die Jagdhaftpflicht abgeschlossen und den
    Jagdförderungsbeitrag bezahlt. Ich habe keine Verurteilung und keine gesundheitlichen Einschränkungen. Bekomme ich eine Jagdkarte?
    **Antwort:** Nein, wer das 18. Lebensjahr noch nicht vollendet hat, dem mangelt die jagdliche Verlässlichkeit (§ 26 lit a
    Vorarlberger Jagdgesetz 1988), und eine Jagdkarte setzt sie voraus (§ 24 Abs 2). Mit 18 Jahren wäre es unter denselben
    Annahmen ja. -/
theorem frage_vbg_siebzehn :
    jagdkarte (beispiel 17) = nein ∧ jagdkarte (beispiel 18) = ja := by
  decide

open VbgJagdG.Jagdkarte in
/-- **Frage:** Ich habe keine Jagdprüfung, bin aber 30 Jahre alt, versichert und habe den Beitrag bezahlt. Ich habe keine
    Verurteilung und keine gesundheitlichen Einschränkungen. Darf ich in Vorarlberg eine Gästejagdkarte für eine Woche bekommen?
    **Antwort:** Ja, für die Gästejagdkarte genügt die jagdliche Verlässlichkeit, nicht die Jagdprüfung (§ 24 Abs 3). Die Karte
    gilt höchstens eine Woche; die Höchstzahl von drei Karten je Jagdjahr prüft das Modell nicht. -/
theorem frage_vbg_gast_ohne_pruefung :
    gaestejagdkarte { beispiel 30 with eignung := false } = ja := by
  decide

/-! ## Burgenland: Fünfzehnjähriger und Gastkarte -/

open BgldJagdG.Jagdkarte in
/-- **Frage:** Mein Sohn ist 15 Jahre alt und möchte im Burgenland die Jagdkarte. Wir stimmen zu. Bekommt er sie?
    **Antwort:** Nein, unter 16 Jahren wird die Jagdkarte nie ausgestellt (§ 64 Abs 1 Z 3 Burgenländisches Jagdgesetz 2017),
    auch mit Zustimmung. -/
theorem frage_bgld_fuenfzehn :
    ausstellbar { beispiel 15 with zustimmungVertretung := true } = nein := by
  decide

open BgldJagdG.Jagdkarte in
/-- **Frage:** Ich habe eine gültige Jagdkarte aus Kärnten, bin 30 Jahre alt und habe meine Haftpflichtversicherung
    nachgewiesen. Kann mir ein Jagdausübungsberechtigter im Burgenland eine Jagdgastkarte ausstellen?
    **Antwort:** Ja, Jagdgastkarten gibt es an Jagdgäste mit der Jagdkarte eines anderen Bundeslandes, wenn die
    Haftpflichtversicherung nachgewiesen ist (§ 62 Burgenländisches Jagdgesetz 2017). -/
theorem frage_bgld_gast_kaernten :
    gastkarte (beispiel 30) = true := by
  decide

end AustrianLawLean.Fragen.JagdLaender

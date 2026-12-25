import AustrianLawLean.BgldBZG.Wanderung
import AustrianLawLean.BgldBZG.Zucht
import AustrianLawLean.BgldBZG.Strafen
import AustrianLawLean.OoeBZG.Wanderung
import AustrianLawLean.OoeBZG.Zucht
import AustrianLawLean.OoeBZG.Strafen
import AustrianLawLean.StmkBZG.Wanderung
import AustrianLawLean.StmkBZG.Zucht
import AustrianLawLean.StmkBZG.Strafen
import AustrianLawLean.TirBWG.Wanderung
import AustrianLawLean.TirBWG.Zucht
import AustrianLawLean.TirBWG.Strafen
import AustrianLawLean.VbgBZG.Zucht
import AustrianLawLean.VbgBZG.Strafen
import AustrianLawLean.KtnBiWG.Wanderung
import AustrianLawLean.KtnBiWG.Zucht
import AustrianLawLean.KtnBiWG.Strafen

/-!
# Fragen: Bienenwanderung, Belegstellen und Strafen in sechs Ländern

Beispielfragen zu den Modulen über Wanderung, Schutzgebiete und Strafen (Burgenland, Oberösterreich, Steiermark, Tirol,
Vorarlberg, Kärnten). Die Antworten gelten im Modell, Fassung vom 25. Dezember 2026; wo Übergangsrecht oder ältere Fassungen
zählen, steht es in der Frage. Andere Vorschriften (Tierseuchenrecht, Nachbarrecht, Verwaltungsstrafgesetz) bleiben außer
Betracht. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BienenWanderung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Burgenland -/

/-- **Frage:** Sie haben Ihre Zuwanderung im Burgenland am 3. Mai 2027 vollständig angemeldet, der Platz liegt in keinem Schutzgebiet, und bis 12. Mai kam keine Untersagung. Dürfen Sie aufstellen?
**Antwort:** Ja. Eine Untersagung hätte Ihnen binnen 8 Tagen zugestellt werden müssen. Die Zustimmung des Grundbesitzers und Ihre übrigen Pflichten ersetzt das nicht. -/
theorem frage_bgld_keine_untersagung :
    AustrianLawLean.BgldBZG.Wanderung.rechtAusFristablauf true false ⟨2027, 5, 3⟩ ⟨2027, 5, 12⟩ none = some .ja := by decide +kernel

/-- **Frage:** Ihr Bienenstand im Burgenland liegt 4,5 km von einer anerkannten Belegstelle, deren Schutzgebiet 4 km weit reicht. Müssen Sie ihn wegbringen?
**Antwort:** Nein. Außerhalb des festgelegten Radius ist nichts angeordnet. Die Landesregierung legt den Radius zwischen 4 und 5 km fest; bei 5 km läge Ihr Stand im Schutzgebiet. -/
theorem frage_bgld_radius :
    AustrianLawLean.BgldBZG.Zucht.imSchutzgebiet 4000 4500 = some false ∧
    AustrianLawLean.BgldBZG.Zucht.imSchutzgebiet 5000 4500 = some true := by decide

/-- **Frage:** Sie wandern im Burgenland ohne Vereinbarung und ohne Zulassung des Bürgermeisters näher als 600 m an einen fremden Hausbienenstand, an einen Platz ohne Bestandsschutz. Kann man Sie dafür bestrafen?
**Antwort:** Ja. Es droht eine Geldstrafe bis 220 Euro, bei Uneinbringlichkeit Arrest bis zwei Wochen. -/
theorem frage_bgld_strafe :
    AustrianLawLean.BgldBZG.Strafen.strafrahmen ⟨2027, 6, 1⟩ ⟨9, 2⟩ = some ⟨220, 2⟩ := by decide

/-! ## Oberösterreich -/

/-- **Frage:** Sie wollen in Oberösterreich ab 10. Mai 2027 wandern und zeigen das am 3. Mai an. Ist das früh genug?
**Antwort:** Nein. Die Anzeige muss mindestens acht Tage vorher erfolgen. Für eine Zuwanderung ab 11. Mai wäre sie früh genug. -/
theorem frage_ooe_anzeige :
    AustrianLawLean.OoeBZG.Wanderung.anzeigeRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ = some .nein ∧
    AustrianLawLean.OoeBZG.Wanderung.anzeigeRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 11⟩ = some .ja := by decide +kernel

/-- **Frage:** Dürfen Sie in Oberösterreich im Schutzgebiet einer Belegstelle einen neuen Heimbienenstand aufstellen, ohne den Halter der Belegstelle oder die Bezirksverwaltungsbehörde zu fragen?
**Antwort:** Nein. Sie brauchen die Zustimmung des Halters oder die Zulässigerklärung der Behörde. -/
theorem frage_ooe_heimstand_im_schutzgebiet :
    AustrianLawLean.OoeBZG.Zucht.zulaessig true false false .neuAufstellen = false := by decide

/-- **Frage:** Wird in Oberösterreich schon ein einmaliger Verstoß gegen die Zuchtbedingungen einer Belegstelle bestraft?
**Antwort:** Nein. Für Zuchtbedingungen und Betriebsvorschriften wird erst ein wiederholter Verstoß bestraft. -/
theorem frage_ooe_zuchtbedingungen :
    AustrianLawLean.OoeBZG.Strafen.hoechststrafe ⟨2027, 1, 1⟩ (.zuchtbedingungen false) = none ∧
    AustrianLawLean.OoeBZG.Strafen.hoechststrafe ⟨2027, 1, 1⟩ .auflagenAnerkennung = some 720 := by decide

/-! ## Steiermark -/

/-- **Frage:** Dürfen Sie in der Steiermark mit Ihren Völkern ohne Zustimmung 2 km neben ein 1,5 ha großes, eigens angesätes Trachtfeld ziehen, wenn keine gesetzliche Ausnahme greift?
**Antwort:** Nein. Sie brauchen die Zustimmung derjenigen, die über das Feld verfügen dürfen. -/
theorem frage_stmk_trachtfeld :
    AustrianLawLean.StmkBZG.Wanderung.trachtschutzZustimmungNoetig true 15000 2000 false = true := by decide

/-- **Frage:** Dürfen Sie in der Steiermark Bienen halten, die nicht zur Rasse Carnica gehören?
**Antwort:** Nein. Verboten ist zwar nur das Verbreiten anderer Rassen, doch die Gerichte sehen schon das Halten so. Ein Landesverwaltungsgericht hat das 2017 ausdrücklich gesagt, der Verwaltungsgerichtshof hatte 2010 das Imkern mit solchen Völkern als Zeichen dafür gewertet. Es droht eine Geldstrafe bis 750 Euro oder Arrest bis zwei Monate. -/
theorem frage_stmk_andere_rasse :
    AustrianLawLean.StmkBZG.Strafen.verbreitungZulaessig false = false ∧
    AustrianLawLean.StmkBZG.Strafen.strafrahmen ⟨2027, 1, 1⟩ false .uebertretung false = some ⟨750, 2⟩ := by decide

/-- **Frage:** Sie lassen in der Steiermark Pflanzen großflächig vom Flugzeug aus behandeln. Müssen Sie die Imker vorher verständigen?
**Antwort:** Ja. Die Eigentümer der Bienenstöcke im Gebiet und im Umkreis von 3 km müssen Sie mindestens vier Tage vorher verständigen. -/
theorem frage_stmk_grossbekaempfung :
    AustrianLawLean.StmkBZG.Zucht.verstaendigungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 7⟩ = some .ja ∧
    AustrianLawLean.StmkBZG.Zucht.verstaendigungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 6⟩ = some .nein := by decide +kernel

/-! ## Tirol -/

/-- **Frage:** Ihr Bienenstand in Tirol liegt 6 km von einer neuen Reinzuchtbelegstelle und war schon vorher da. Dürfen Sie ihn ohne Ausnahmebewilligung behalten?
**Antwort:** Offen, es hängt vom Gelände ab. Sie dürfen ihn behalten, wenn Berge oder Klima den Zuflug fremder Drohnen ausschließen. Sonst ist das verboten. -/
theorem frage_tirol_alter_stand :
    AustrianLawLean.TirBWG.Zucht.verboten ⟨2027, 1, 1⟩ ⟨6000, false, true, true, false⟩ .halten = some false ∧
    AustrianLawLean.TirBWG.Zucht.verboten ⟨2027, 1, 1⟩ ⟨6000, false, true, false, false⟩ .halten = some true := by decide

/-- **Frage:** Kann man Sie in Tirol bestrafen, wenn Sie Ihren Bienenstand nicht mit Name, Adresse und Telefonnummer kennzeichnen?
**Antwort:** Ja. Dafür droht eine Geldstrafe bis 500 Euro. -/
theorem frage_tirol_kennzeichnung :
    AustrianLawLean.TirBWG.Wanderung.maengel ⟨2027, 1, 1⟩ ⟨true, true, false, true, true, true, false, true⟩ = some [.kennzeichnung] ∧
    AustrianLawLean.TirBWG.Strafen.hoechststrafe ⟨2027, 1, 1⟩ .pflicht6 = some 500 := by decide

/-! ## Vorarlberg -/

/-- **Frage:** Dürfen Sie in Vorarlberg einen Wanderbienenstand 2 km von einer anerkannten Reinzuchtbelegstelle aufstellen?
**Antwort:** Nein. Im Umkreis von 4 km dürfen andere Bienenstände nicht aufgestellt werden. Eine Bewilligung gibt es nur für Heimbienenstände. -/
theorem frage_vbg_wanderstand :
    AustrianLawLean.VbgBZG.Zucht.aufstellung ⟨2027, 1, 1⟩ 2000 false true = some .nein := by decide

/-- **Frage:** Ist es in Vorarlberg schon strafbar, wenn Sie nur versuchen, einen Bienenstand im Schutzgebiet aufzustellen?
**Antwort:** Ja. Auch der Versuch ist strafbar, mit bis zu 2 000 Euro. -/
theorem frage_vbg_versuch :
    AustrianLawLean.VbgBZG.Strafen.hoechststrafe ⟨2027, 1, 1⟩ .aufstellung true = some 2000 := by decide

/-! ## Kärnten -/

/-- **Frage:** Sie wandern in Kärnten nur innerhalb der Gemeinde Ihres Heimbienenstandes. Brauchen Sie dafür eine Anzeige beim Bürgermeister?
**Antwort:** Nein. Innerhalb dieser Gemeinde gelten die Wandervorschriften nicht. Ihre Pflichten zur Kennzeichnung und zur jährlichen Meldung bleiben. -/
theorem frage_ktn_heimatgemeinde :
    AustrianLawLean.KtnBiWG.Wanderung.unterliegtAbschnitt true = false := by decide

/-- **Frage:** Reicht es in Kärnten, wenn Sie Ihre Bienenvölker am 16. April 2027 melden?
**Antwort:** Nein. Sie müssen jedes Jahr bis längstens 15. April melden. -/
theorem frage_ktn_jahresmeldung :
    AustrianLawLean.KtnBiWG.Wanderung.jahresmeldungRechtzeitig ⟨2027, 4, 15⟩ = some .ja ∧
    AustrianLawLean.KtnBiWG.Wanderung.jahresmeldungRechtzeitig ⟨2027, 4, 16⟩ = some .nein := by decide +kernel

/-- **Frage:** Dürfen Sie in Kärnten ohne Bewilligung Buckfast-Bienen halten?
**Antwort:** Nein. Für alle Bienen außer der Rasse Carnica brauchen Sie eine Bewilligung. Für Buckfast hat das Landesverwaltungsgericht Kärnten 2017 die Bewilligung ausgeschlossen, weil Buckfast keine Rasse sei. Ohne Bewilligung droht eine Geldstrafe bis 5 000 Euro. -/
theorem frage_ktn_buckfast :
    AustrianLawLean.KtnBiWG.Strafen.bewilligungNoetig false = true ∧
    AustrianLawLean.KtnBiWG.Strafen.strafrahmen ⟨2027, 1, 1⟩ true false false = some ⟨5000, false⟩ ∧
    AustrianLawLean.KtnBiWG.Strafen.bewilligbar false .ja .ja .ja = .nein := by decide

end AustrianLawLean.Fragen.BienenWanderung

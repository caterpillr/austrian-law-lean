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

/-- **Frage:** Ich habe meine Zuwanderung am 3. Mai 2027 beim Bürgermeister angemeldet, bis 12. Mai kam nichts. Darf ich im
Burgenland aufstellen?
**Antwort:** Ja, was die Frist angeht: Eine Untersagung hätte binnen 8 Tagen zugestellt werden müssen (§ 11 Abs 3). Das
ersetzt weder die Zustimmung des Grundbesitzers noch die übrigen Pflichten. -/
theorem frage_bgld_keine_untersagung :
    AustrianLawLean.BgldBZG.Wanderung.rechtAusFristablauf ⟨2027, 5, 3⟩ ⟨2027, 5, 12⟩ none = some .ja := by decide +kernel

/-- **Frage:** Mein Bienenstand liegt 4,5 km von einer anerkannten Belegstelle mit 4-km-Schutzgebiet im Burgenland. Muss ich ihn
wegbringen?
**Antwort:** Nein, außerhalb des festgelegten Radius ordnet § 17 nichts an. Die Landesregierung legt den Radius zwischen 4 und 5 km
fest; bei 5 km läge der Stand darin. -/
theorem frage_bgld_radius :
    AustrianLawLean.BgldBZG.Zucht.imSchutzgebiet 4000 4500 = some false ∧
    AustrianLawLean.BgldBZG.Zucht.imSchutzgebiet 5000 4500 = some true := by decide

/-- **Frage:** Kann man im Burgenland bestraft werden, wenn man ohne Vereinbarung näher als 600 m an einen fremden
Hausbienenstand wandert?
**Antwort:** Ja, § 9 Abs 2 steht im Strafkatalog: Geldstrafe bis 220 Euro, bei Uneinbringlichkeit Arrest bis zwei Wochen
(§ 19 Abs 1). Annahme: Weder eine Vereinbarung (§ 9 Abs 3) noch eine Zulassung des Bürgermeisters (Abs 4) noch der fünfjährige
Bestandsschutz eines alten Wanderplatzes (Abs 2 Satz 2) greift. -/
theorem frage_bgld_strafe :
    AustrianLawLean.BgldBZG.Strafen.strafrahmen ⟨2027, 6, 1⟩ ⟨9, 2⟩ = some ⟨220, 2⟩ := by decide

/-! ## Oberösterreich -/

/-- **Frage:** Ich will in Oberösterreich ab 10. Mai 2027 wandern und zeige das am 3. Mai an. Ist das früh genug?
**Antwort:** Nein, die Anzeige muss mindestens acht Tage vorher erfolgen (§ 10 Abs 1); am 11. Mai wäre es genug. -/
theorem frage_ooe_anzeige :
    AustrianLawLean.OoeBZG.Wanderung.anzeigeRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ = some .nein ∧
    AustrianLawLean.OoeBZG.Wanderung.anzeigeRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 11⟩ = some .ja := by decide +kernel

/-- **Frage:** Darf ich in Oberösterreich im Schutzgebiet einer Belegstelle einen neuen Heimbienenstand aufstellen, ohne den
Halter zu fragen?
**Antwort:** Nein. Dafür braucht es die Zustimmung des Halters oder die Zulässigerklärung der Bezirksverwaltungsbehörde
(§ 13 Abs 3). -/
theorem frage_ooe_heimstand_im_schutzgebiet :
    AustrianLawLean.OoeBZG.Zucht.zulaessig true false false .neuAufstellen = false := by decide

/-- **Frage:** Wird in Oberösterreich eine einmalige Verletzung der Zuchtbedingungen bestraft?
**Antwort:** Nein, § 17 Abs 1 lit. e verlangt bei Zuchtbedingungen und Betriebsvorschriften einen wiederholten Verstoß; die
Auflagen des Anerkennungsbescheides liest das Modell ohne dieses Erfordernis. -/
theorem frage_ooe_zuchtbedingungen :
    AustrianLawLean.OoeBZG.Strafen.hoechststrafe ⟨2027, 1, 1⟩ (.zuchtbedingungen false) = none ∧
    AustrianLawLean.OoeBZG.Strafen.hoechststrafe ⟨2027, 1, 1⟩ .auflagenAnerkennung = some 720 := by decide

/-! ## Steiermark -/

/-- **Frage:** Darf ich in der Steiermark mit meinen Völkern ohne Zustimmung 2 km neben ein 1,5 ha großes, eigens angesätes
Trachtfeld ziehen?
**Antwort:** Nein, dafür braucht es die Zustimmung der über das Feld Verfügungsberechtigten (§ 16 Abs 3). Annahme: Keine
Ausnahme des Abs 4 (etwa Raps während der Blüte). -/
theorem frage_stmk_trachtfeld :
    AustrianLawLean.StmkBZG.Wanderung.trachtschutzZustimmungNoetig true 15000 2000 false = true := by decide

/-- **Frage:** Darf ich in der Steiermark Bienen halten, die nicht zur Rasse Carnica gehören?
**Antwort:** Nein. Nach § 22 ist ausschließlich die Verbreitung der Carnica-Rasse zulässig; im Fall VwGH 2008/07/0130 wies
schon die Imkerei mit mehreren nicht reinrassigen Völkern auf die Verbreitung hin; die Strafe reicht bis 750 Euro oder zwei Monate Arrest (§ 24
Abs 1). -/
theorem frage_stmk_andere_rasse :
    AustrianLawLean.StmkBZG.Strafen.verbreitungZulaessig false = false ∧
    AustrianLawLean.StmkBZG.Strafen.strafrahmen ⟨2027, 1, 1⟩ false .uebertretung false = some ⟨750, 2⟩ := by decide

/-- **Frage:** Muss ich in der Steiermark die Imker vorher verständigen, wenn ich Pflanzen großflächig vom Flugzeug aus
behandeln lasse?
**Antwort:** Ja, die Eigentümer der Bienenstöcke im Gebiet und im Umkreis von 3 km, und zwar mindestens vier Tage vorher
(§ 23 Abs 1 Z 4). -/
theorem frage_stmk_grossbekaempfung :
    AustrianLawLean.StmkBZG.Zucht.verstaendigungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 7⟩ = some .ja ∧
    AustrianLawLean.StmkBZG.Zucht.verstaendigungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 6⟩ = some .nein := by decide +kernel

/-! ## Tirol -/

/-- **Frage:** Mein Stand liegt 6 km von einer neuen Reinzuchtbelegstelle in Tirol und war schon vorher da. Darf ich ihn
behalten?
**Antwort:** Offen nach dem Gelände: Das Verbot des Haltens gilt für bestehende Stände nicht, wenn der Zuflug fremder Drohnen
topographisch oder klimatisch ausgeschlossen ist (§ 8 Abs 3 letzter Satz); sonst ist er verboten, außer die Bezirksverwaltungsbehörde bewilligt eine Ausnahme (Abs 4). -/
theorem frage_tirol_alter_stand :
    AustrianLawLean.TirBWG.Zucht.verboten ⟨2027, 1, 1⟩ ⟨6000, false, true, true, false⟩ .halten = some false ∧
    AustrianLawLean.TirBWG.Zucht.verboten ⟨2027, 1, 1⟩ ⟨6000, false, true, false, false⟩ .halten = some true := by decide

/-- **Frage:** Wie hoch ist die Strafe in Tirol, wenn ich meinen Bienenstand nicht mit Name, Adresse und Telefonnummer
kennzeichne?
**Antwort:** Bis 500 Euro (§ 12 Abs 2 lit a in Verbindung mit § 6 Abs 1). Ja, strafbar; die 2 000 Euro gelten für Abstände und
Verbote. -/
theorem frage_tirol_kennzeichnung :
    AustrianLawLean.TirBWG.Wanderung.maengel ⟨2027, 1, 1⟩ ⟨true, true, false, true, true, true, false, true⟩ = some [.kennzeichnung] ∧
    AustrianLawLean.TirBWG.Strafen.hoechststrafe ⟨2027, 1, 1⟩ .pflicht6 = some 500 := by decide

/-! ## Vorarlberg -/

/-- **Frage:** Darf ich in Vorarlberg einen Wanderbienenstand 2 km von einer anerkannten Reinzuchtbelegstelle aufstellen?
**Antwort:** Nein, im Umkreis von 4 km dürfen andere Bienenstände nicht aufgestellt werden (§ 6 Abs 4); die Bewilligung nach
Abs 5 gibt es nur für Heimbienenstände. -/
theorem frage_vbg_wanderstand :
    AustrianLawLean.VbgBZG.Zucht.aufstellung ⟨2027, 1, 1⟩ 2000 false true = some .nein := by decide

/-- **Frage:** Ist schon der Versuch strafbar, in Vorarlberg einen Stand im Schutzgebiet aufzustellen?
**Antwort:** Ja (§ 8 Abs 2), mit demselben Rahmen bis 2 000 Euro. -/
theorem frage_vbg_versuch :
    AustrianLawLean.VbgBZG.Strafen.hoechststrafe ⟨2027, 1, 1⟩ .aufstellung true = some 2000 := by decide

/-! ## Kärnten -/

/-- **Frage:** Ich wandere in Kärnten nur innerhalb der Gemeinde meines Heimbienenstandes. Brauche ich eine Anzeige beim
Bürgermeister?
**Antwort:** Nein, die Vorschriften des III. Abschnitts gelten dort nicht (§ 7 Abs 2). Die Pflichten zur Kennzeichnung und zur
jährlichen Meldung (§ 5) bleiben. -/
theorem frage_ktn_heimatgemeinde :
    AustrianLawLean.KtnBiWG.Wanderung.unterliegtAbschnitt true = false := by decide

/-- **Frage:** Wie spät muss ich in Kärnten meine Bienenvölker jährlich melden?
**Antwort:** Bis 15. April (§ 5 Abs 2); eine Meldung am 16. April 2027 ist verspätet. -/
theorem frage_ktn_jahresmeldung :
    AustrianLawLean.KtnBiWG.Wanderung.jahresmeldungRechtzeitig ⟨2027, 4, 15⟩ = some .ja ∧
    AustrianLawLean.KtnBiWG.Wanderung.jahresmeldungRechtzeitig ⟨2027, 4, 16⟩ = some .nein := by decide +kernel

/-- **Frage:** Darf ich in Kärnten ohne Bewilligung Buckfast-Bienen halten?
**Antwort:** Nein, alle Bienen außer der Rasse Carnica brauchen eine Bewilligung der Landesregierung (§ 11 Abs 1); welcher
Rasse sie sonst angehören, muss nicht festgestellt werden (VwGH Ra 2024/07/0145). Ohne Bewilligung: Geldstrafe bis 5 000 Euro
(§ 17). Annahme: Die Bienen gehören nicht der Rasse Carnica an. -/
theorem frage_ktn_buckfast :
    AustrianLawLean.KtnBiWG.Strafen.bewilligungNoetig false = true ∧
    AustrianLawLean.KtnBiWG.Strafen.strafrahmen ⟨2027, 1, 1⟩ true false false = some ⟨5000, false⟩ := by decide

end AustrianLawLean.Fragen.BienenWanderung

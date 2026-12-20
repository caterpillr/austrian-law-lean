import AustrianLawLean.WrProstG.Querschnitt
import AustrianLawLean.StmkProstG.Querschnitt
import AustrianLawLean.KtnProstG.Querschnitt
import AustrianLawLean.NOeProstG.Querschnitt
import AustrianLawLean.LandesProstitution

/-!
# Fragen: Landesrecht Prostitution (Wien, Steiermark, Kärnten, Niederösterreich)

Beispielfragen an die Module `WrProstG`, `StmkProstG`, `KtnProstG`, `NOeProstG` und den Vergleich
`LandesProstitution`. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesProstitution

/-! ## Wien -/

open AustrianLawLean.WrProstG in
/-- **Frage:** Ich bin in Wien am 15. 6. 2009 geboren, also am 1. 3. 2027 17 Jahre alt. Darf ich der Prostitution nachgehen?
    **Antwort:** Nein. Minderjährige dürfen nach § 4 Abs 1 lit a WPG 2011 keine Prostitution ausüben (§ 21 Abs 2 ABGB: das 18. Lebensjahr noch nicht vollendet); am 18. Geburtstag, dem 15. 6. 2027, ist die Grenze erreicht
    (Pflegschaftsbedenken und gesundheitspolizeiliche Voraussetzungen sind hier nicht angenommen). -/
theorem frage_wien_17_jaehrig :
    ausuebungVerboten ⟨2009, 6, 15⟩ ⟨2027, 3, 1⟩ false false = some true ∧
    ausuebungVerboten ⟨2009, 6, 15⟩ ⟨2027, 6, 15⟩ false false = some false := by
  decide +kernel

open AustrianLawLean.WrProstG in
/-- **Frage:** Ich übe in Wien Prostitution aus und ziehe am Montag, 1. 3. 2027 um. Melde ich die neue Wohnadresse am achten Tag nach dem Umzug (9. 3. 2027) noch rechtzeitig?
    **Antwort:** Nein. Änderungen der Daten sind nach § 5 Abs 3 WPG 2011 binnen einer Woche anzuzeigen; nach der Lesart, dass der Tag des Umzugs nicht mitzählt, endet die Frist am 8. 3. 2027 (ein Montag, kein freier Tag), am 9. 3. ist sie abgelaufen. -/
theorem frage_wien_adresse_achter_tag : aenderungAnzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = .nein := by
  decide +kernel

open AustrianLawLean.WrProstG in
/-- **Frage:** Greift in Wien in einem Wohngebiet auf der Straße das Verbot der Straßenprostitution, wenn keine Verordnung eine Ausnahme schafft?
    **Antwort:** Ja. Straßenprostitution ist nach § 9 Abs 2 lit a WPG 2011 innerhalb von Wohngebieten unzulässig, soweit keine Verordnung nach § 9 Abs 3 dieses Verbot ausnimmt. Ohne ein solches Verbot ist sie nach § 9 Abs 1 zulässig (andere Regeln, etwa zur aggressiven Anbahnung, bleiben unberührt). -/
theorem frage_wien_strasse_wohngebiet :
    (Ort.mk true false false false false false).verbotNachAbs2 = true ∧
    (Ort.mk true false false false false false).strassenZulaessig .offen .offen = .nein := by
  decide

/-! ## Steiermark -/

open AustrianLawLean.StmkProstG in
/-- **Frage:** Ich habe in der Steiermark am Montag, 1. 3. 2027 in meinem Bordell die Prostitution aufgenommen. Ist die Bekanntgabe der Personen am Donnerstag, 4. 3. 2027 noch rechtzeitig?
    **Antwort:** Ja. Nach § 10 Abs 2 Z 3 lit a Stmk ProstG sind die Personen längstens binnen drei Tagen nach Aufnahme der Prostitution bekanntzugeben; nach der Lesart, dass der Aufnahmetag nicht mitzählt, ist der dritte Tag noch rechtzeitig. -/
theorem frage_stmk_drei_tage : meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ = .ja := by
  decide +kernel

open AustrianLawLean.StmkProstG in
/-- **Frage:** Ich soll in der Steiermark als verantwortliche Vertreterin eines Bordells bestellt werden. Mein mängelfreier Antrag ist am 8. 3. 2027 eingelangt, am 9. 6. 2027 hat die Behörde noch nicht entschieden. Gilt die Bestellung als genehmigt?
    **Antwort:** Ja, wenn die Zustellung nach § 11a Abs 2 Stmk ProstG gesichert ist (hier angenommen) und die Behörde die Entscheidungsfrist nicht nach Abs 3 verlängert hat. Nach § 11a Abs 1 gilt die Genehmigung eines Antrags nach § 9 als erteilt, wenn der Bescheid nicht innerhalb von drei Monaten erlassen wird; die Frist beginnt erst mit einem mängelfreien Antrag (Abs 4). Für die Bordellbewilligung selbst gilt diese Regel nach dem Wortlaut nicht. -/
theorem frage_stmk_vertreter_fiktion : fiktionVertreter ⟨2027, 3, 8⟩ 0 none ⟨2027, 6, 9⟩ .ja = some .ja := by
  decide +kernel

/-! ## Kärnten -/

open AustrianLawLean.KtnProstG in
/-- **Frage:** Ich möchte in Kärnten ein Bordell in 300 Metern Entfernung zu einer Schule eröffnen. Ist der Standort erlaubt?
    **Antwort:** Offen. Nach § 7 lit b K-PRG darf im Umkreis von 300 m um den Standort keine der genannten Einrichtungen liegen; ob eine Schule in genau 300 m noch „im Umkreis von 300 m“ liegt, sagt der Text nicht (Lesart, Eingabe des Modells). Bei 299 m ist der Abstand nicht ausreichend, bei 301 m ausreichend; die übrigen Kriterien sind hier als erfüllt angenommen. -/
theorem frage_ktn_300_meter :
    (Standort.mk false (some 300) .offen false false false false).modelliertErfuellt = .offen ∧
    (Standort.mk false (some 299) .offen false false false false).modelliertErfuellt = .nein ∧
    (Standort.mk false (some 301) .offen false false false false).modelliertErfuellt = .ja := by
  decide

open AustrianLawLean.KtnProstG in
/-- **Frage:** Ich habe in Kärnten meinen Antrag auf eine Bordellbewilligung gestellt. Nach sechs Monaten (Antrag am 8. 3. 2027, heute der 9. 9. 2027) ist noch kein Bescheid da. Gilt die Bewilligung als erteilt?
    **Antwort:** Ja, vorbehaltlich der §§ 9 und 10 des Kärntner Dienstleistungsgesetzes, die nach § 5 Abs 4 Satz 2 K-PRG sinngemäß gelten; deren Voraussetzungen sind hier nicht geprüft und als erfüllt angenommen (ohne diese Annahme ist die Antwort „offen“). Nach § 5 Abs 4 Satz 1 K-PRG gilt die Bordellbewilligung als erteilt, wenn die Behörde nicht binnen einer Entscheidungsfrist von sechs Monaten den Bescheid erlässt. Das Beispiel: Antrag am 8. 3. 2027, kein Bescheid bis 9. 9. 2027. -/
theorem frage_ktn_sechs_monate : fiktionErteilt ⟨2027, 3, 8⟩ none ⟨2027, 9, 9⟩ .ja = some .ja := by
  decide +kernel

/-! ## Niederösterreich -/

open AustrianLawLean.NOeProstG in
/-- **Frage:** In Niederösterreich möchte ich ein Bordell in 251 Metern Luftlinie zur nächsten Schule betreiben. Ist das zulässig?
    **Antwort:** Ja, jedenfalls was den Abstand angeht. Nach § 3 Abs 2 Z 2 NÖ ProstG liegt der Umkreis bei 250 m Luftlinie; bei 251 m ist der Abstand in jeder Lesart zur Grenze ausreichend (genau bei 250 m wäre es offen). Die übrigen Verbote, etwa für Wohnungen mit Kindern, sind
    hier als nicht gegeben angenommen. Für ein Lokal, das schon beim Inkrafttreten der Fassung LGBl. Nr. 27/2021 am 14. 4. 2021 ordnungsgemäß angezeigt war, gilt der Umkreis nach § 10 Abs 3 gar nicht. -/
theorem frage_noe_251_meter :
    (Ort.mk .nein false (some 251) .offen .nein false false .nein false false).keinVerbotModelliert = .ja ∧
    (Ort.mk .nein false (some 250) .offen .nein false false .nein false false).keinVerbotModelliert = .offen := by
  decide

open AustrianLawLean.NOeProstG in
/-- **Frage:** In Niederösterreich nehme ich die Dienste einer Prostituierten ausschließlich für mich in Anspruch und treffe sie in meiner Wohnung in einem Mehrparteienhaus, in dem auch Wohnungen liegen, die nicht zur Prostitution genutzt werden. Greift dann das Verbot der Z 4 (Gebäude mit fremden Wohnungen)?
    **Antwort:** Nein. Die Ausnahme für Hausbesuche in § 3 Abs 2 Z 4 NÖ ProstG betrifft die Wohnung der Person, die die Dienste ausschließlich für sich in Anspruch nimmt; deshalb greift das Verbot der Z 4 nicht. Ob die Ausübung dort insgesamt erlaubt ist, folgt daraus nicht: die Verbote der Z 1 bis 3, 5 und 6 gelten weiter (`ausnahme_nur_z4` zeigt es für jeden Ort; Beispiel: 100 m Luftlinie zu einer Schule). -/
theorem frage_noe_hausbesuch :
    (Ort.mk .nein false (some 500) .offen .nein true true .nein false false).verbotZ4 = false := by
  decide

/-! ## Vergleich der Länder -/

/-- **Frage:** Gilt in allen vier Ländern, dass eine Person, die am 15. 6. 2009 geboren ist, am 1. 3. 2027 die Prostitution nicht ausüben darf?
    **Antwort:** Ja, im Modell. Die Altersgrenze 18 steht in der Steiermark und in Niederösterreich ausdrücklich (§ 3 Abs 1 Stmk ProstG, § 3 Abs 1 NÖ ProstG); Wien knüpft an die Minderjährigkeit an (§ 4 Abs 1 lit a WPG 2011, § 21 Abs 2 ABGB),
    Kärnten an die fehlende Eigenberechtigung (§ 3 Abs 1 lit a K-PRG), die das Modell nur unter der Lesart ‚Volljährigkeit‘ als 18. Lebensjahr rechnet (hier angenommen; bei offener Lesart wäre die Antwort für Kärnten „offen“). -/
theorem frage_vier_laender_alter :
    WrProstG.ausuebungVerboten ⟨2009, 6, 15⟩ ⟨2027, 3, 1⟩ false false = some true ∧
    StmkProstG.ausuebungVerboten ⟨2009, 6, 15⟩ ⟨2027, 3, 1⟩ false = some true ∧
    KtnProstG.eigenberechtigt ⟨2009, 6, 15⟩ ⟨2027, 3, 1⟩ .ja .nein = some .nein ∧
    KtnProstG.eigenberechtigt ⟨2009, 6, 15⟩ ⟨2027, 3, 1⟩ .offen .nein = some .offen ∧
    NOeProstG.verboten ⟨2009, 6, 15⟩ ⟨2027, 3, 1⟩ false = some true := by
  decide +kernel

/-- **Frage:** Ist die Höchststrafe in der Steiermark für ein Bordell ohne Bewilligung höher als in Kärnten?
    **Antwort:** Ja. Die Steiermark droht nach § 15 Abs 1 Z 4 in Verbindung mit Abs 2 Stmk ProstG bis zu 10.000 Euro, Kärnten nach § 16 Abs 1 lit a K-PRG bis zu 5.400 Euro. -/
theorem frage_stmk_hoeher_ktn :
    StmkProstG.hoechststrafe 4 false = some 10000 ∧
    KtnProstG.Tat.hoechststrafe .bordellOhneBewilligung false = 5400 := by
  decide

end AustrianLawLean.Fragen.LandesProstitution

import AustrianLawLean.BgldForstAusfG.Waldteilung
import AustrianLawLean.BgldForstAusfG.Windschutz
import AustrianLawLean.BgldForstAusfG.Strafe
import AustrianLawLean.BgldForstAusfG.Errichtung

/-!
# Fragen: Waldteilung, Windschutzanlagen und Strafen (Burgenland)

Beispielfragen an die Module `BgldForstAusfG/` (Burgenländisches Forstausführungsgesetz, Gesetzesnummer 10000196).
Wo der Text schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WaldWeideBgldKrnt

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Sie wollen im Burgenland ein Waldgrundstück teilen. Die Teilung trifft den Wald, Sie haben keine Rodungsbewilligung, ein neues Stück hätte
    nur 0,8 Hektar Wald, keiner der gesetzlichen Ausnahmefälle liegt vor, und die Flächen gehören nicht zu einer Straße, Bahn, Wasser- oder Schutzanlage.
    Dürfen Sie das?
    **Antwort:** Nein. Es fehlt beides, die Rodungsbewilligung und die Mindestgröße, und keine Ausnahme greift. Anderes kann für Grundstücke nach § 15
    Liegenschaftsteilungsgesetz gelten: Flächen solcher Anlagen, dadurch abgeschnittene Reste und aufgelassene Straßen, Wege, Bahngründe oder
    Gewässerbetten. (§§ 1 und 2 Burgenländisches Forstausführungsgesetz, § 15 Abs 2 Forstgesetz) -/
theorem frage_bgld_rodung_fehlt :
    AustrianLawLean.BgldForstAusfG.Waldteilung.pruefen false [(8000, 60)] AustrianLawLean.BgldForstAusfG.Waldteilung.beispielKeineAusnahme .nein = .nichtGestattet ∧
    AustrianLawLean.BgldForstAusfG.Waldteilung.pruefen false [(8000, 60)] AustrianLawLean.BgldForstAusfG.Waldteilung.beispielKeineAusnahme .ja = .offen := by
  decide

/-- **Frage:** Sie wollen im Burgenland ein Waldgrundstück teilen und den Wald dabei durchschneiden. Alle Stücke sind groß genug, aber Sie haben keine Rodungsbewilligung. Dürfen Sie das?
    **Antwort:** Das ist offen. Das Gesetz nennt Rodungsbewilligung und Mindestgröße nebeneinander, ohne zu sagen, ob beide nötig sind (§ 1 Burgenländisches Forstausführungsgesetz). -/
theorem frage_bgld_ohne_rodung_offen :
    AustrianLawLean.BgldForstAusfG.Waldteilung.pruefen false [(15000, 60)] {} .nein = .offen := by
  decide

/-- **Frage:** Bei einer Waldteilung im Burgenland wäre ein neues Stück 1 Hektar groß, aber im Schnitt nur 49 Meter breit. Reicht das für die Mindestgröße?
    **Antwort:** Nein. Nötig sind mindestens 1 Hektar und im Durchschnitt mindestens 50 Meter Breite; in bestimmten Fällen muss die Behörde aber eine Ausnahme bewilligen (§§ 1 und 2 Burgenländisches Forstausführungsgesetz). -/
theorem frage_bgld_mindestgroesse :
    AustrianLawLean.BgldForstAusfG.Waldteilung.mindestmassErfuellt 10000 49 = false ∧ AustrianLawLean.BgldForstAusfG.Waldteilung.mindestmassErfuellt 10000 50 = true := by
  decide

/-- **Frage:** Sie haben im Burgenland eine Windschutzanlage, die 25 Meter breit ist. Dürfen Sie sie auf einmal schlägern?
    **Antwort:** Nein. Bei mehr als 20 Metern Breite schlägern Sie in Etappen, und der zweite Teil kommt erst dran, wenn die Aufforstung des ersten
    3 Meter hoch ist. Melden Sie die Fällung außerdem spätestens sechs Wochen vor dem Beginn bei der Behörde an und bewalden Sie im Kalenderjahr
    nach der Fällung wieder. (§§ 9 und 10 Burgenländisches Forstausführungsgesetz) -/
theorem frage_bgld_windschutz_etappen :
    AustrianLawLean.BgldForstAusfG.Windschutz.etappenPflicht 25 = true ∧ AustrianLawLean.BgldForstAusfG.Windschutz.hoeheErreicht 299 = false := by
  decide

/-- **Frage:** Sie wollen im Burgenland am 12. Februar 2027 in Ihrer Windschutzanlage mit dem Fällen beginnen und geben die Anmeldung erst am 11. Jänner 2027 persönlich bei der Behörde ab. Ist das rechtzeitig?
    **Antwort:** Nein. Die Anmeldung muss spätestens sechs Wochen vor dem geplanten Beginn bei der Behörde sein. Verschieben Sie den Beginn auf einen
    Tag, der mindestens sechs Wochen nach der Anmeldung liegt. (§ 9 Burgenländisches Forstausführungsgesetz) -/
theorem frage_bgld_anmeldung_spaet :
    AustrianLawLean.BgldForstAusfG.Windschutz.anmeldungRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 2, 12⟩ false = some .nein := by
  decide +kernel

/-- **Frage:** Sie wollen im Burgenland eine Windschutzanlage auflassen, obwohl dafür keine Rodungsbewilligung erteilt wurde. Dürfen Sie das?
    **Antwort:** Nein. Das ist eine Verwaltungsübertretung mit einer Geldstrafe bis zu 4 360 Euro, wenn die Tat nicht gerichtlich strafbar ist. Beantragen
    Sie zuerst die Rodungsbewilligung. (§§ 11 und 23 Burgenländisches Forstausführungsgesetz) -/
theorem frage_bgld_auflassung_strafe :
    AustrianLawLean.BgldForstAusfG.Strafe.einordnen .auflassung false = .verwaltungsuebertretung 436000 := by
  decide

/-- **Frage:** Im Windschutzgebiet im Burgenland soll eine neue Windschutzanlage entstehen. Ihnen gehört dort die Hälfte der Fläche, aber kein Grund, auf dem die Anlage stehen soll. Dürfen Sie den Antrag allein stellen?
    **Antwort:** Nein. Eigentümer im Windschutzgebiet brauchen dafür zusammen mindestens zwei Drittel der Fläche (§ 3 Burgenländisches Forstausführungsgesetz). -/
theorem frage_bgld_antrag_haelfte :
    AustrianLawLean.BgldForstAusfG.Errichtung.antragsberechtigung ⟨2027, 1, 2⟩ false .keine 15000 30000 = some .nichtBerechtigt := by
  decide

end AustrianLawLean.Fragen.WaldWeideBgldKrnt

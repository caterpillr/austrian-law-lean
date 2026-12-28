import AustrianLawLean.SbgGO.Haushalt
import AustrianLawLean.SbgGO.Aufsicht
import AustrianLawLean.TirGO.Haushalt
import AustrianLawLean.TirGO.Aufsicht

/-!
# Fragen: Gemeindehaushalt und Gemeindeaufsicht in Salzburg und Tirol

Beispielfragen an die Haushalts- und Aufsichtsmodule. Die Antworten gelten im Modell, mit den dort genannten Lesarten und
für die genannten Tage. Für die Stadt Salzburg gilt die Salzburger Gemeindeordnung nicht. Keine Rechtsauskunft. Siehe
README.
-/

namespace AustrianLawLean.Fragen.GemeindeHaushaltSbgTir

open AustrianLawLean

/-- **Frage:** Eine Salzburger Gemeinde plant für 2027 um 500 000 Euro mehr Auszahlungen als Einzahlungen und hat 505 000 Euro
verfügbare Mittel. Ist der Haushalt ausgeglichen?
**Antwort:** Ja, in Salzburg gilt ein negativer Saldo, den die verfügbaren Mittel decken, als ausgeglichen (§ 55 Abs 3 Sbg. GdO 2019). -/
theorem frage_sbg_defizit :
    SbgGO.Haushalt.ausgeglichen 100000000 150000000 50500000 2027 = some .ja := by decide +kernel

/-- **Frage:** Ein einziges von acht Mitgliedern des Salzburger Überprüfungsausschusses verlangt am 4. Jänner 2027 eine
Sitzung. Muss der Ausschuss einberufen werden?
**Antwort:** Nein, in Salzburg braucht es seit dem 23. Dezember 2026 ein Viertel der Mitglieder, also zwei (§ 61 Abs 3 Z 4 Sbg. GdO 2019). -/
theorem frage_sbg_ein_mitglied :
    SbgGO.Haushalt.einberufungsPflicht 1 8 ⟨2027, 1, 4⟩ = some false := by decide +kernel

/-- **Frage:** Musste ein Salzburger Überprüfungsausschuss mit acht Mitgliedern am 4. März 2026 einberufen werden, wenn nur ein
Mitglied eine Sitzung verlangte?
**Antwort:** Ja, damals genügte nach § 61 der Salzburger Gemeindeordnung das Verlangen eines Mitglieds. -/
theorem frage_sbg_ein_mitglied_frueher :
    SbgGO.Haushalt.einberufungsPflicht 1 8 ⟨2026, 3, 4⟩ = some true := by decide +kernel

/-- **Frage:** Eine Salzburger Gemeinde mit 1 000 000 Euro Einzahlungen aus der operativen Gebarung (abzüglich der
Interessentenbeiträge) will Kassenkredite über zusammen 50 000 Euro aufnehmen (in Euro, nicht endfällig). Braucht sie dafür eine
Genehmigung nach § 69 Abs 1 der Salzburger Gemeindeordnung?
**Antwort:** Nein, in Salzburg ist bis 5 % nach § 69 Abs 1 Z 3 keine nötig; weitergehende Genehmigungsvorbehalte bleiben
unberührt. Wäre der Kredit endfällig, ist offen, ob eine nötig ist, weil die Z 2 auch endfällige Kredite nennt. -/
theorem frage_sbg_kassenkredit :
    SbgGO.Aufsicht.genehmigungNoetig (.kassenkredit false 5000000 5000000 100000000) .nein ⟨2027, 1, 4⟩ = some .nein ∧
      SbgGO.Aufsicht.genehmigungNoetig (.kassenkredit true 5000000 5000000 100000000) .nein ⟨2027, 1, 4⟩ = some .offen := by
  decide +kernel

/-- **Frage:** Eine Salzburger Gemeinde schließt ohne Genehmigung einen Baurechtsvertrag mit Generalmietvertrag. Wirkt er?
**Antwort:** Nein, in Salzburg hat er ohne beurkundete Genehmigung der Landesregierung keine Rechtswirkung (§ 69 Abs 2 Sbg. GdO 2019). -/
theorem frage_sbg_baurecht_ohne_genehmigung :
    (SbgGO.Aufsicht.genehmigungNoetig .baurecht .nein ⟨2027, 1, 4⟩).map (fun n => SbgGO.Aufsicht.rechtswirksam n false) =
      some .nein := by decide +kernel

/-- **Frage:** Jemand bringt 2027 in Salzburg eine Aufsichtsbeschwerde ein, obwohl über dieselbe Sache ein Verwaltungsverfahren
läuft, in dem die Person Partei ist. Wird die Beschwerde behandelt?
**Antwort:** Nein, in Salzburg ist sie nicht weiter zu behandeln (§ 68 Abs 1 Z 5 lit d, neu seit dem 23. Dezember 2026). -/
theorem frage_sbg_beschwerde_verfahren :
    SbgGO.Aufsicht.nichtWeiterZuBehandeln ⟨false, false, .nein, true, true⟩ ⟨2027, 1, 4⟩ = some .ja := by decide +kernel

/-- **Frage:** In einer Salzburger Gemeinde mit 1 200 Einwohnern sind nur noch sechs von dreizehn Gemeindevertretern übrig.
Muss die Landesregierung die Gemeindevertretung auflösen?
**Antwort:** Ja, in Salzburg ist unter der Hälfte von 13 aufzulösen (§ 72 Abs 1 Sbg. GdO 2019). -/
theorem frage_sbg_aufloesung : SbgGO.Aufsicht.aufloesung 6 1200 .nein = .muss := by decide +kernel

/-- **Frage:** Eine Tiroler Gemeinde hat im Rechnungsabschluss 2025 Erträge von 3 Millionen Euro und will 2027
Kassenstärker von zusammen 400 000 Euro, ohne besonderen Grund. Geht das?
**Antwort:** Nein, in Tirol ist mehr als ein Zehntel der Erträge (hier 300 000 Euro) nur in begründeten Ausnahmefällen zulässig (§ 84 Abs 3 TGO). -/
theorem frage_tirol_kassenstaerker :
    TirGO.Haushalt.kassenstaerkerHoehe 2027 40000000 300000000 .nein = some .nein := by decide +kernel

/-- **Frage:** Der Tiroler Voranschlag 2027 ist am 1. April 2027 noch nicht beschlossen. Darf der Bürgermeister weiter auf
dieser Grundlage zahlen (keine Gemeindevereinigung)?
**Antwort:** Nein, in Tirol läuft das Voranschlagsprovisorium längstens bis zum Ende des ersten Vierteljahres (§ 94 Abs 1 TGO). -/
theorem frage_tirol_provisorium_april :
    TirGO.Haushalt.provisoriumLaeuft 2027 false false ⟨2027, 4, 1⟩ = some false := by decide +kernel

/-- **Frage:** Eine Tiroler Gemeinde nimmt ein Darlehen auf, obwohl dadurch ihr Haushaltsgleichgewicht gefährdet würde.
Kann die Aufsicht das trotzdem genehmigen?
**Antwort:** Nein, in Tirol ist die Genehmigung dann jedenfalls zu versagen (§ 123 Abs 2 TGO; VwGH Ro 2016/01/0012). -/
theorem frage_tirol_darlehen_gefaehrdung : TirGO.Aufsicht.zuErteilen .nein .nein .ja = .nein := by decide

/-- **Frage:** Liegt kein Versagungsgrund vor: Ist das Geschäft einer Tiroler Gemeinde zu genehmigen?
**Antwort:** Ja, in Tirol ist die Genehmigung dann zu erteilen (§ 123 Abs 3 TGO). -/
theorem frage_tirol_ohne_grund : TirGO.Aufsicht.zuErteilen .nein .nein .nein = .ja := by decide

/-- **Frage:** Darf der Bürgermeister in Tirol in den Überprüfungsausschuss gewählt werden, wenn er auch Gemeinderatsmandat hat?
**Antwort:** Nein, in Tirol darf der Bürgermeister dem Ausschuss nicht angehören (§ 109 Abs 1 TGO). -/
theorem frage_tirol_buergermeister_ausschuss :
    TirGO.Aufsicht.darfImAusschuss [.gemeinderat, .buergermeister] = false := by decide

end AustrianLawLean.Fragen.GemeindeHaushaltSbgTir

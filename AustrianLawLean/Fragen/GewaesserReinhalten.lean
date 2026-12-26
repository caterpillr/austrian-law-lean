import AustrianLawLean.WRG.Verunreinigung31
import AustrianLawLean.WRG.Lageranlagen31a
import AustrianLawLean.WRG.Erdwaerme31c
import AustrianLawLean.WRG.Einwirkungen32

/-!
# Fragen: Gewässer rein halten

Beispielfragen an die Module zum Wasserrechtsgesetz 1959, §§ 30 bis 33. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GewaesserReinhalten

/-! ## Öltank und Ölunfall -/

open AustrianLawLean.WRG.Lageranlagen31a in
/-- **Frage:** Sie stellen im Keller Ihres Hauses einen neuen Heizöltank mit 2 000 Litern auf. Müssen Sie ihn vorher melden? **Antwort:** Ja, wenn nicht nach anderem Bundesrecht eine Anzeige oder Bewilligung nötig ist, die den Gewässerschutz berücksichtigt. Zuständig ist bei einer Gebäudeheizung der Bürgermeister (§ 31a Abs 4 und 6 WRG, BGBl. II Nr. 4/1998). -/
theorem frage_heizoeltank_melden :
    meldepflicht stand .mineraloelbrennstoff 2000 true .nein = some .ja ∧ meldebehoerde stand .heizung = some .buergermeister ∧
    meldepflicht stand .mineraloelbrennstoff 2000 true .ja = some .nein := by decide

open AustrianLawLean.WRG.Verunreinigung31 in
/-- **Frage:** Aus Ihrer Anlage läuft Öl aus und droht in den Bach zu gelangen, Sie haben nichts falsch gemacht. Müssen Sie trotzdem handeln? **Antwort:** Ja. Sie müssen sofort die nötigen Maßnahmen treffen, ob Sie schuld sind oder nicht. Ohne Gefahr im Verzug verständigen Sie die Bezirksverwaltungsbehörde, sonst den Bürgermeister oder die nächste Polizeidienststelle (§ 31 Abs 2 WRG, VwGH 90/07/0105). -/
theorem frage_oelaustritt_handeln :
    massnahmenpflicht stand .ja .ja = some .ja ∧ verstaendigung stand .ja .ja .nein = some .bezirksverwaltungsbehoerde ∧
    verstaendigung stand .ja .ja .ja = some .buergermeisterOderPolizei := by decide

open AustrianLawLean.WRG.Verunreinigung31 in
/-- **Frage:** Ihr Mieter verursacht auf Ihrem Grundstück eine Ölgefahr. Müssen Sie als Eigentümerin zahlen? **Antwort:** Nicht unbedingt. Nur wenn der Mieter nicht herangezogen werden kann und Sie zugestimmt oder die Anlage freiwillig geduldet und zumutbare Abwehr unterlassen haben, kann die Behörde Sie heranziehen. Haben Sie zugestimmt, aber keine Abwehr unterlassen, ist das nach dem Wortlaut offen (§ 31 Abs 4 WRG). -/
theorem frage_eigentuemer_zahlt :
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) .eigentuemer (beispiel .ja .ja .nein .ja .nein .nein) = some .nicht ∧
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) .eigentuemer (beispiel .nein .nein .ja .ja .nein .nein) = some .kann ∧
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) .eigentuemer (beispiel .nein .ja .nein .nein .nein .nein) = some .offen := by decide

/-! ## Wärmepumpe -/

open AustrianLawLean.WRG.Erdwaerme31c in
/-- **Frage:** Sie wollen eine Erdwärme-Tiefsonde mit 150 Metern für Ihr Haus bohren lassen. Braucht es dafür nach dem Wasserrecht eine Anzeige? **Antwort:** Nicht unbedingt. Nach § 31c Abs 5 WRG nur, wenn das Grundstück besonders geschützt ist, in einer geschlossenen Siedlung ohne zentrale Trinkwasserversorgung liegt, die Sonde tiefer als 300 Meter ist oder dort gespanntes Grundwasser festgestellt ist. Andere Bewilligungen, etwa nach den §§ 10 und 34 WRG oder nach Landesrecht, sind damit nicht geprüft. -/
theorem frage_tiefsonde :
    waermeanlage stand (.erdwaerme true 150) .nein .nein .nein .nein = some .nichtVon31cErfasst ∧ waermeanlage stand (.erdwaerme true 301) .nein .nein .nein .nein = some .anzeigeverfahren ∧
    waermeanlage stand (.erdwaerme true 150) .nein .nein .ja .nein = some .anzeigeverfahren ∧ waermeanlage stand (.erdwaerme true 150) .ja .nein .nein .nein = some .anzeigeverfahren ∧
    waermeanlage stand (.erdwaerme true 150) .nein .ja .nein .nein = some .anzeigeverfahren := by decide

open AustrianLawLean.WRG.Erdwaerme31c in
/-- **Frage:** Ihre Grundwasser-Wärmepumpe wurde am 4. Mai 2015 angezeigt. Wie lange gilt die so erlangte Bewilligung? **Antwort:** 25 Jahre ab Einbringung der Anzeige. Am 3. Mai 2040 gilt sie noch, ab dem 5. Mai 2040 nicht mehr; ob sie am 4. Mai 2040 noch gilt, lässt das Modell offen (§ 31c Abs 5 WRG). -/
theorem frage_waermepumpe_befristung :
    bewilligungAufrecht ⟨2015, 5, 4⟩ ⟨2040, 5, 3⟩ false = .ja ∧ bewilligungAufrecht ⟨2015, 5, 4⟩ ⟨2040, 5, 4⟩ false = .offen ∧
    bewilligungAufrecht ⟨2015, 5, 4⟩ ⟨2040, 5, 5⟩ false = .nein := by decide

/-! ## Einwirkungen und Abwasser -/

open AustrianLawLean.WRG.Einwirkungen32 in
/-- **Frage:** Aus Ihrem Betrieb versickert ein Stoff in den Boden und verunreinigt das Grundwasser, aber nur wenig. Brauchen Sie trotzdem eine Bewilligung? **Antwort:** Ja. Für Versickern, das das Grundwasser verunreinigt, prüft man die Geringfügigkeit nicht (§ 32 Abs 2 lit c WRG, VwGH 98/07/0091). -/
theorem frage_versickern :
    bewilligungNach32 stand (.versickern .ja) (beeintraechtigt .ja .ja .nein) = some .erforderlich := by decide

open AustrianLawLean.WRG.Einwirkungen32 in
/-- **Frage:** Ihr Betrieb leitet Abwasser, das sich deutlich von Haushaltsabwasser unterscheidet, in den öffentlichen Kanal. Brauchen Sie dafür eine Bewilligung der Wasserrechtsbehörde? **Antwort:** Nein, außer die Indirekteinleiterverordnung erfasst Ihr Abwasser. Sie brauchen aber die Zustimmung des Kanalunternehmens, müssen ihm vor Beginn die Stoffe und Mengen mitteilen und spätestens alle zwei Jahre einen Nachweis erbringen (§ 32b WRG). -/
theorem frage_abwasser_in_den_kanal :
    indirekteinleiter stand32b .ja .nein = some ⟨.ja, .ja, .nachDiesenNichtErforderlich⟩ ∧ nachweisRechtzeitig ⟨2024, 5, 6⟩ ⟨2026, 5, 7⟩ = .nein := by decide

open AustrianLawLean.WRG.Einwirkungen32 in
/-- **Frage:** Darf man Klärschlamm in einen Fluss einleiten? **Antwort:** Nein. Die Einleitung von Klärschlamm in Oberflächengewässer ist ohne Ausnahme verboten (§ 32a Abs 4 WRG). -/
theorem frage_klaerschlamm_in_den_fluss : klaerschlammEinleitungVerboten stand true = some true := by decide

end AustrianLawLean.Fragen.GewaesserReinhalten

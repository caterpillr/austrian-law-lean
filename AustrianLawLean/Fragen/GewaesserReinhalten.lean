import AustrianLawLean.EABG.Verfahren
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
/-- **Frage:** Sie stellen im Keller Ihres Hauses einen neuen Heizöltank mit 2 000 Litern auf. Müssen Sie ihn vorher melden? **Antwort:** Ja, außer für den Tank ist schon nach anderen Vorschriften des Bundes eine Anzeige oder Bewilligung nötig, die den Gewässerschutz berücksichtigt. Bei einer Heizung in einem Gebäude melden Sie beim Bürgermeister. -/
theorem frage_heizoeltank_melden :
    meldepflicht stand .mineraloelbrennstoff 2000 true .nein = some .ja ∧ meldebehoerde stand .heizung = some .buergermeister ∧
    meldepflicht stand .mineraloelbrennstoff 2000 true .ja = some .nein := by decide

open AustrianLawLean.WRG.Verunreinigung31 in
/-- **Frage:** Aus Ihrer Anlage läuft Öl aus und droht in den Bach zu gelangen, Sie haben nichts falsch gemacht. Müssen Sie trotzdem handeln? **Antwort:** Ja. Stoppen Sie den Austritt, wenn das gefahrlos möglich ist, und rufen Sie die Feuerwehr (122) oder die Polizei (133). Sie müssen sofort alles Nötige tun, ob Sie schuld sind oder nicht. Eilt es, verständigen Sie den Bürgermeister oder die nächste Polizeidienststelle, sonst die Bezirksverwaltungsbehörde. -/
theorem frage_oelaustritt_handeln :
    massnahmenpflicht stand .ja .ja = some .ja ∧ verstaendigung stand .ja .ja .nein = some .bezirksverwaltungsbehoerde ∧
    verstaendigung stand .ja .ja .ja = some .buergermeisterOderPolizei := by decide

open AustrianLawLean.WRG.Verunreinigung31 in
/-- **Frage:** Ihr Mieter verursacht auf Ihrem Grundstück eine Ölgefahr. Müssen Sie als Eigentümerin zahlen? **Antwort:** Nicht unbedingt. Betreiben Sie die Anlage selbst oder haben Sie selbst etwas versäumt, haften Sie direkt. Sonst nur, wenn der Mieter nicht herangezogen werden kann und Sie zugestimmt oder die Anlage freiwillig geduldet und zumutbare Abwehr unterlassen haben. Haben Sie das Haus erst später erworben, kann schon genügen, dass Sie die Anlage kennen mussten. -/
theorem frage_eigentuemer_zahlt :
    massnahmenpflicht stand .ja .ja = some .ja ∧ massnahmenpflicht stand .nein .ja = some .nein ∧
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) (.rechtsnachfolger .ja .offen) (beispiel .nein .nein .nein .nein .nein .nein) = some .offen ∧
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) .eigentuemer (beispiel .ja .ja .nein .ja .nein .nein) = some .nicht ∧
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) .eigentuemer (beispiel .nein .nein .ja .ja .nein .nein) = some .kann ∧
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) .eigentuemer (beispiel .nein .ja .nein .nein .nein .nein) = some .offen := by decide

/-! ## Wärmepumpe -/

open AustrianLawLean.WRG.Erdwaerme31c in
/-- **Frage:** Sie wollen eine Erdwärme-Tiefsonde mit 150 Metern für Ihr Haus bohren lassen. Braucht es dafür nach dem Wasserrecht eine Anzeige? **Antwort:** Nicht unbedingt. Ja, wenn das Grundstück wasserrechtlich besonders geschützt ist (Schutz- oder Schongebiet), in einer geschlossenen Siedlung ohne zentrale Trinkwasserversorgung liegt, die Sonde tiefer als 300 Meter ist oder dort gespanntes Grundwasser festgestellt ist; ab 2027 läuft diese Anzeige nach dem Erneuerbaren-Ausbau-Beschleunigungsgesetz. Sonst nicht, andere Bewilligungen sind aber möglich. Frei nach dem neuen Gesetz ist sie ab 2027 nur außerhalb dieser Gebiete und der Naturschutzgebiete der Kategorien A bis C, wenn sie sicher ist, dem Stand der Technik entspricht, ein Gewerbebetrieb sie errichtet und keine erheblichen Folgen zu erwarten sind. -/
theorem frage_tiefsonde :
    waermeanlage stand (.erdwaerme true 150) .nein .nein .nein .nein = some .nichtVon31cErfasst ∧ waermeanlage stand (.erdwaerme true 301) .nein .nein .nein .nein = some .anzeigeverfahren ∧
    waermeanlage stand (.erdwaerme true 150) .nein .nein .ja .nein = some .anzeigeverfahren ∧ waermeanlage stand (.erdwaerme true 150) .ja .nein .nein .nein = some .anzeigeverfahren ∧
    waermeanlage stand (.erdwaerme true 150) .nein .ja .nein .nein = some .anzeigeverfahren ∧
    EABG.Verfahren.verfahren { EABG.Verfahren.hausdach with art := .erdsonde, sondenTiefeM := 150, sonstiges := .ungeklaert } = .frei ∧
    EABG.Verfahren.verfahren { EABG.Verfahren.hausdach with art := .erdsonde, sondenTiefeM := 301, sonstiges := .anzeigeverfahren } = .anzeige := by decide +kernel

open AustrianLawLean.WRG.Erdwaerme31c in
/-- **Frage:** Ihre Grundwasser-Wärmepumpe wurde am 4. Mai 2015 angezeigt. Gilt die so erlangte Bewilligung am 3. Mai 2040 noch? **Antwort:** Nicht unbedingt. Die Befristung von 25 Jahren ab Ihrer Anzeige läuft dann noch, die Bewilligung kann aber vorher erloschen sein. Ab dem 5. Mai 2040 ist die Frist jedenfalls abgelaufen, für den 4. Mai 2040 ist das offen. -/
theorem frage_waermepumpe_befristung :
    befristungNochNichtAbgelaufen ⟨2015, 5, 4⟩ ⟨2040, 5, 3⟩ false = .ja ∧ befristungNochNichtAbgelaufen ⟨2015, 5, 4⟩ ⟨2040, 5, 4⟩ false = .offen ∧
    befristungNochNichtAbgelaufen ⟨2015, 5, 4⟩ ⟨2040, 5, 5⟩ false = .nein := by decide

/-! ## Einwirkungen und Abwasser -/

open AustrianLawLean.WRG.Einwirkungen32 in
/-- **Frage:** Aus Ihrem Betrieb versickert ein Stoff in den Boden und verunreinigt das Grundwasser, aber nur wenig. Brauchen Sie trotzdem eine Bewilligung? **Antwort:** Ja. Für Versickern, das das Grundwasser verunreinigt, kommt es nicht darauf an, ob die Einwirkung gering ist. -/
theorem frage_versickern :
    bewilligungNach32 stand (.versickern .ja) (beeintraechtigt .ja .ja .nein) = some .erforderlich := by decide

open AustrianLawLean.WRG.Einwirkungen32 in
/-- **Frage:** Ihr Betrieb leitet Abwasser, das sich deutlich von Haushaltsabwasser unterscheidet, in den öffentlichen Kanal. Brauchen Sie dafür eine Bewilligung der Wasserrechtsbehörde? **Antwort:** Nein, außer die Indirekteinleiterverordnung erfasst Ihr Abwasser. Sie brauchen aber die Zustimmung des Kanalunternehmens und müssen die Grenzwerte für das Abwasser einhalten, von denen es Abweichungen zulassen kann. Vor Beginn teilen Sie ihm Stoffe und Mengen mit, und spätestens alle zwei Jahre legen Sie einen Nachweis vor. -/
theorem frage_abwasser_in_den_kanal :
    indirekteinleiter stand32b .ja .nein = some ⟨.ja, .ja, .nachDiesenNichtErforderlich⟩ ∧ nachweisRechtzeitig ⟨2024, 5, 6⟩ ⟨2026, 5, 7⟩ = some .nein := by decide +kernel

open AustrianLawLean.WRG.Einwirkungen32 in
/-- **Frage:** Darf man Klärschlamm in einen Fluss einleiten? **Antwort:** Nein. In Flüsse und Seen darf Klärschlamm nie eingeleitet werden. -/
theorem frage_klaerschlamm_in_den_fluss : klaerschlammEinleitungVerboten stand true = some .verboten := by decide

end AustrianLawLean.Fragen.GewaesserReinhalten

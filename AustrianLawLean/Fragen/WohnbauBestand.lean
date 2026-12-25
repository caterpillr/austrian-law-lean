import AustrianLawLean.TirWFG.Kuendigung
import AustrianLawLean.TirWFG.Eigentum
import AustrianLawLean.TirWFG.Beihilfe
import AustrianLawLean.VbgWBFG.Rueckforderung
import AustrianLawLean.KtnWBFG.Kuendigung
import AustrianLawLean.KtnWBFG.Rueckzahlung

/-!
# Fragen: Die geförderte Wohnung nach der Förderung (Tirol, Vorarlberg, Kärnten)

Alltagsfragen zu Kündigung, Rückforderung, Beihilfe und Verkauf nach den Wohnbauförderungsgesetzen Tirols (`TirWFG`), Vorarlbergs
(`VbgWBFG`) und Kärntens (`KtnWBFG`). Die Antworten gelten im Modell (siehe Dateiköpfe): für Förderungen und Verträge in den dort genannten
Zeiträumen. Richtlinien, Verträge und Zusicherungen sind nicht modelliert. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WohnbauBestand

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (kalender2026)

open AustrianLawLean.TirWFG.Kuendigung in
/-- **Frage:** Ich habe meine in Tirol geförderte Mietwohnung 2026 an jemanden vermietet, der nicht begünstigt ist. Wird mein Förderungskredit sofort
    gekündigt?
    **Antwort:** Nein. Nach § 23 Abs 2 lit h TWFG 1991 (seit 2021) wird erst gekündigt, wenn die Kündigung schriftlich angedroht wurde und innerhalb
    von sechs Monaten das Mietverhältnis nicht gekündigt wurde. Auflagen der Zusicherung (§ 23 Abs 1 lit b) und die Zuschüsse (§ 24) sind
    gesondert zu prüfen. Annahmen: Förderung nach dem TWFG 1991, noch keine Androhung. -/
theorem frage_tirol_nicht_beguenstigt :
    kuendigungsPflicht kalender2026 .twfg1991 ⟨2026, 11, 2⟩ .nein (.nichtBeguenstigt none none) = some .keinGrund := by
  decide

open AustrianLawLean.TirWFG.Kuendigung in
/-- **Frage:** Ich wohne ein halbes Jahr wegen einer Ausbildung auswärts. Muss das Land Tirol den Kredit für meine Eigentumswohnung deshalb kündigen?
    **Antwort:** Nein. Wer vorübergehend aus Unterrichtszwecken abwesend ist, fällt unter die Ausnahme des § 23 Abs 2 lit a. Annahmen: Förderung nach dem
    TWFG 1991; die Abwesenheit ist vorübergehend. -/
theorem frage_tirol_ausbildung :
    kuendigungsPflicht kalender2026 .twfg1991 ⟨2026, 11, 2⟩ .nein (.leerstand .ja false true .nein .nein) = some .keinGrund := by
  decide

open AustrianLawLean.TirWFG.Eigentum in
/-- **Frage:** Unser Eigenheim in Tirol (nicht in verdichteter Bauweise) ist abbezahlt. Muss das Land der Löschung des Veräußerungsverbots auch vor
    Ablauf von acht Jahren zustimmen, wenn keine Zuschüsse mehr laufen?
    **Antwort:** Ja (§ 25 Abs 5 Satz 2 TWFG 1991). Annahme: Der Kredit wurde nicht begünstigt vorzeitig zurückgezahlt; dann gilt eine Sperre von fünf
    Jahren (§ 33 Abs 2). Weitere Annahme: Förderung nach dem TWFG 1991. -/
theorem frage_tirol_loeschung :
    loeschungsAnspruch .twfg1991 ⟨2026, 11, 2⟩ { musterLoeschung with einverleibtAm := ⟨2022, 1, 10⟩, wieEigenheim := true } = some .ja := by
  decide

open AustrianLawLean.TirWFG.Beihilfe in
/-- **Frage:** Ich miete in Tirol eine geförderte Wohnung. Der Aufwand, der auf die angemessene Nutzfläche entfällt, beträgt nach Abzug anderer
    Zuschüsse mehr als ein Viertel des Familieneinkommens. Liegt damit die Belastungsvoraussetzung für eine Beihilfe vor?
    **Antwort:** Ja, für jede zulässige Richtlinie (§ 11 Abs 2: das zumutbare Ausmaß darf 25 v. H. nicht übersteigen). Die tatsächliche Miete allein
    genügt dafür nicht, und ob eine Beihilfe gewährt wird, bleibt Ermessen. -/
theorem frage_tirol_viertel (a : Antrag) (h : a.einkommenCent * 250 < a.aufwandCent * 1000) : belastet a = .ja :=
  ueber_viertel_immer_belastet a h

open AustrianLawLean.VbgWBFG.Rueckforderung in
/-- **Frage:** Ich habe in Vorarlberg 2020 mit Förderung eine Mietwohnung errichtet. Muss der Kreditvertrag eine Kündigung vorsehen, weil ich
    meine alte Wohnung behalte?
    **Antwort:** Nein. § 6 Abs 1 letzter Satz nimmt Förderungen zur Errichtung von Mietwohnungen von lit f aus. -/
theorem frage_vbg_vorwohnung :
    kreditklausel kalender2026 ⟨2020, 6, 2⟩ ⟨2026, 11, 2⟩ (.vorwohnung true) = some .keine := by
  decide

open AustrianLawLean.VbgWBFG.Rueckforderung in
/-- **Frage:** Darf der Vorarlberger Kreditvertrag für die Kündigung eine Frist von neun Monaten vorsehen?
    **Antwort:** Nein. § 6 Abs 1 verlangt eine Frist von längstens sechs Monaten. -/
theorem frage_vbg_frist : kuendigungsfristZulaessig 9 = false := by decide

open AustrianLawLean.KtnWBFG.Kuendigung in
/-- **Frage:** Meine geförderte Wohnung in Kärnten steht seit 40 Monaten leer, weil ich beruflich im Ausland bin. Muss der Kreditvertrag dafür
    eine Kündigung vorsehen?
    **Antwort:** Ja, wenn niemand sonst sie nutzt und keine Vermietung bewilligt ist: Berufliche Gründe entschuldigen höchstens drei Jahre
    (§ 12 Abs 2 Z 1 K-WBFG 2017). Annahme: Förderung ab 2018 beantragt (im III. Abschnitt: Wohnbauprogramm ab 2018); die Wohnung wird nicht an die Gemeinde-Vorgeschlagenen vermietet (sonst
    kann davon abgesehen werden). -/
theorem frage_ktn_beruf :
    kuendigungsKlausel (.andere ⟨2020, 3, 2⟩) (.nichtbenuetzung false false (.berufOderUnterricht 40)) = some .kuendigung := by
  decide

open AustrianLawLean.KtnWBFG.Rueckzahlung in
/-- **Frage:** Ich will meinen Kärntner Förderungskredit zehn Jahre nach der Zusicherung vorzeitig ganz zurückzahlen. Restschuld 40 000 Euro,
    keine Wohnbeihilfe. Gibt es 10 000 Euro Nachlass?
    **Antwort:** Ja, wenn die Förderung ab 2018 beantragt wurde (frühestens 2028 möglich; für ältere Kredite gilt das frühere Recht): ein Viertel der
    noch nicht fälligen Restschuld (§ 46 Abs 1), wenn die Frist zur Zahlung eingehalten wird (Abs 5). Weitere Annahmen: natürliche Person, kein Kündigungsgrund, Einkommen unter der Grenze, Kredit ganz zugezählt, Restlaufzeit mindestens fünf Jahre. -/
theorem frage_ktn_nachlass : nachlass antrag2018 musterAnsuchen = some 1000000 := by decide

open AustrianLawLean.KtnWBFG.Rueckzahlung in
/-- **Frage:** Darf ich meine mit Kärntner Förderung gebaute Wohnung mit Veräußerungsverbot ohne Zustimmung des Landes verkaufen, wenn der Käufer
    begünstigt ist?
    **Antwort:** Nein, wenn das Veräußerungsverbot im Grundbuch einverleibt ist. Ausgenommen sind ein Anteil am Mindestanteil an den Partner und die
    Aufteilung von Eigenheim oder Eigentumswohnung nach einer Trennung (§ 31 Abs 2 K-WBFG 2017). Das Land muss zustimmen, wenn der Käufer
    begünstigt ist und die Rückzahlung übernommen hat (Abs 3). Annahme: Förderung nach dem K-WBFG 2017. -/
theorem frage_ktn_verkauf : zustimmung antrag2018 musterUebertragung = some .zuErteilen := by decide

end AustrianLawLean.Fragen.WohnbauBestand

import AustrianLawLean.LAG.ArbeitszeitModelle
import AustrianLawLean.LAG.Mutterschutz
import AustrianLawLean.LAG.MutterschutzKuendigung
import AustrianLawLean.LAG.KinderUndJugendschutz
import AustrianLawLean.LAG.JugendArbeitszeit
import AustrianLawLean.LAG.GleichbehandlungFolgen

/-!
# Fragen: Landarbeit, Schutz bei Schwangerschaft, Jugendlichen und vor Diskriminierung

Beispielfragen an die Module `LAG/` zu den §§ 133 bis 184 LAG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandarbeitSchutz

open AustrianLawLean.Grundlagen
open AustrianLawLean.LAG

/-! ## Schwangerschaft -/

/-- **Frage:** Ich bin schwanger und melke auf einem Hof in Österreich. Darf mich der Betrieb morgens um halb fünf zum Melken einteilen?
    **Antwort:** Nein. Werdende Mütter dürfen zwischen 19 und 5 Uhr nicht beschäftigt werden (§ 174 Abs 1 LAG). Für die Stallarbeit gibt es davon keine Ausnahme. -/
theorem frage_melken_um_halb_fuenf :
    Mutterschutz.lag_nachtarbeitVerboten 270 = true ∧ Mutterschutz.lag_nachtarbeitVerboten 300 = false := by decide

/-- **Frage:** Ich bin schwanger und hebe in einer Gärtnerei in Österreich regelmäßig Kisten mit 6 Kilogramm von Hand. Ist das noch erlaubt?
    **Antwort:** Nein. Regelmäßiges Heben von mehr als fünf Kilogramm ohne mechanische Hilfe ist verboten (§ 171 Abs 1 Z 1 LAG). Gelegentlich sind bis zu zehn Kilogramm erlaubt. -/
theorem frage_kisten_heben :
    Mutterschutz.lag_lastVerboten false true 6 = true ∧ Mutterschutz.lag_lastVerboten false false 10 = false := by decide

/-- **Frage:** Ich bin schwanger, mein Hof in Österreich weiß davon und will sich vor der Kündigung die Zustimmung des Gerichts holen. Kann er mich dann wirksam kündigen?
    **Antwort:** Nein. § 177 LAG sieht für die Kündigung keine Zustimmung des Gerichts vor. Anders ist es nach dem Mutterschutzgesetz, das für andere Betriebe gilt. Für eine Entlassung verlangt § 179 LAG dagegen einen Grund und die Zustimmung. -/
theorem frage_kuendigung_mit_zustimmung :
    MutterschutzKuendigung.lag_kuendigung .schwanger true false = .rechtsunwirksam ∧
      AustrianLawLean.MSchG.Mutterschutz.kuendigung .schwanger true false true = .wirksamMitGerichtszustimmung ∧
      MutterschutzKuendigung.lag_entlassung .schwanger true true = .wirksam := by decide

/-- **Frage:** Ich wurde auf einem Hof in Österreich gekündigt und habe erst danach von meiner Schwangerschaft erzählt, acht Arbeitstage nach der schriftlichen Kündigung. Nichts hat mich gehindert. Ist die Kündigung deshalb unwirksam?
    **Antwort:** Nein. Die Bekanntgabe muss binnen fünf Arbeitstagen erfolgen (§ 177 Abs 3 LAG). Nur wenn ich unverschuldet verhindert war und es sofort nachhole, zählt sie später. Das gilt, wenn der Betrieb vorher nichts wusste. -/
theorem frage_spaete_bekanntgabe :
    MutterschutzKuendigung.lag_bekanntgabeRechtzeitig 8 false false = false ∧
      MutterschutzKuendigung.lag_kuendigung .schwanger false false = .wirksam ∧
      MutterschutzKuendigung.lag_bekanntgabeRechtzeitig 8 true true = true := by decide

/-! ## Kinder und Jugendliche -/

/-- **Frage:** Unser Hof in Österreich beschäftigt nur Familienmitglieder. Darf unser 13-jähriges eigenes Kind ab und zu bei leichten Arbeiten helfen?
    **Antwort:** Ja. Ab dem 13. Geburtstag sind leichte und vereinzelte Arbeiten im reinen Familienbetrieb erlaubt (§ 181 Abs 3 LAG). Höchstens zwei Stunden am Tag, und nicht zwischen 19 und 6 Uhr. -/
theorem frage_kind_hilft_am_hof :
    KinderUndJugendschutz.lag_kinderarbeitZulaessig .leichtImFamilienbetrieb true 13 true = true ∧
      KinderUndJugendschutz.lag_kinderarbeitZulaessig .leichtImFamilienbetrieb true 13 false = false ∧
      KinderUndJugendschutz.lag_kindZeitZulaessig 2 0 900 1140 60 false = true ∧
      KinderUndJugendschutz.lag_kindZeitZulaessig 3 0 900 1140 60 false = false ∧
      KinderUndJugendschutz.lag_kindZeitZulaessig 2 0 900 1141 60 false = false := by decide

/-- **Frage:** Ich bin 17, Lehrling auf einem Hof in Österreich, und soll um halb fünf mit dem Melken beginnen. Darf der Betrieb das verlangen?
    **Antwort:** Nein. Jugendliche dürfen zwischen 19 und 5 Uhr nicht beschäftigt werden (§ 182 Abs 9 LAG). Das gilt auch mit Kollektivvertrag für die Zeit vor 5 Uhr. -/
theorem frage_lehrling_um_halb_fuenf :
    JugendArbeitszeit.lag_jugendNachtVerboten 17 270 false false = .ja ∧ JugendArbeitszeit.lag_jugendNachtVerboten 17 270 true true = .ja := by decide

/-- **Frage:** Ich bin 16 und habe auf einem Hof in Österreich während der Ernte am Sonntag vier Stunden gearbeitet, weil es dringend war. Bekomme ich dafür acht Stunden frei?
    **Antwort:** Ja. Sonntagsarbeit in der Wochenfreizeit wird in der Folgewoche doppelt ausgeglichen, bei Fortzahlung des Entgelts (§ 182 Abs 13 LAG). Höchstens 15 Wochenenden im Jahr sind erlaubt. -/
theorem frage_sonntag_ernte_jugendliche :
    JugendArbeitszeit.lag_ersatzfreizeitStunden 0 4 = 8 ∧ JugendArbeitszeit.lag_wochenendarbeitZulaessig true true 15 = false := by decide

/-! ## Arbeitszeit und Gleichbehandlung -/

/-- **Frage:** Auf einem Hof in Österreich soll ich in der Erntezeit über elf Stunden am Tag arbeiten. Darf ich die Überstunden ohne Begründung ablehnen?
    **Antwort:** Ja. In den Arbeitsspitzen darf ich Überstunden ablehnen, die mehr als elf Stunden am Tag oder 52 in der Woche ergeben (§ 160 Abs 6 LAG). Bis elf Stunden gibt dieses Recht das Gesetz nicht. -/
theorem frage_ueberstunden_ablehnen :
    ArbeitszeitModelle.lag_ueberstundenAblehnbar true 12 40 = true ∧ ArbeitszeitModelle.lag_ueberstundenAblehnbar true 11 40 = false := by decide

/-- **Frage:** Mein Kollege macht sich auf unserem Hof in Österreich immer wieder über mein Alter lustig. Nennt das Gesetz eine Frist, bis wann ich Schadenersatz einklagen muss?
    **Antwort:** Nein. § 143 Abs 1 LAG nennt Fristen für sexuelle und geschlechtsbezogene Belästigung, aber nicht für Belästigung wegen des Alters. Nach dem Gleichbehandlungsgesetz, das für andere Betriebe gilt, wäre es ein Jahr. Welche Frist hier gilt, ist im Modell nicht entschieden; wer sicher gehen will, klagt früh. -/
theorem frage_frist_altersbelaestigung :
    GleichbehandlungFolgen.lag_frist (.belaestigung .andererGrund) = none ∧
      AustrianLawLean.GlBG.Fristen.Fristart.frist (.belaestigung .andererGrund) = some (.monate 12) := by decide

/-- **Frage:** Ich wurde wegen meiner Religion von einem Hof in Österreich nicht eingestellt, obwohl ich bei fairer Auswahl die Stelle bekommen hätte. Steht mir Ersatz von mindestens zwei Monatsentgelten zu?
    **Antwort:** Ja. Wer bei diskriminierungsfreier Auswahl die Stelle bekommen hätte, erhält mindestens zwei Monatsentgelte (§ 142 Abs 1 LAG). Der Anspruch ist binnen sechs Monaten ab der Ablehnung einzuklagen. Im Streit muss ich die Diskriminierung glaubhaft machen. -/
theorem frage_nicht_eingestellt_religion :
    GleichbehandlungFolgen.lag_einstellungRahmen .ja .offen 200000 = .mindestens 400000 ∧
      GleichbehandlungFolgen.lag_frist .einstellungOderBefoerderung = some (.monate 6) ∧
      GleichbehandlungFolgen.lag_beweislast .nein .offen = .nichtFestgestellt := by decide

end AustrianLawLean.Fragen.LandarbeitSchutz

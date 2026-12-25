import AustrianLawLean.TirCampG.Verfahren
import AustrianLawLean.TirCampG.Strafen
import AustrianLawLean.VbgCampG.Verfahren
import AustrianLawLean.VbgCampG.Strafen
import AustrianLawLean.SbgCampG.Verfahren
import AustrianLawLean.SbgCampG.Strafen

/-!
# Fragen: Verfahren, Betrieb und Strafen auf Campingplätzen in Tirol, Vorarlberg und Salzburg

Beispielfragen an die Module `TirCampG`, `VbgCampG` und `SbgCampG`. Die Antworten gelten im Modell (siehe Dateikopf der Module) und zum Stand 25. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.CampingplatzVerfahren

/-! ## Tirol -/

open AustrianLawLean.TirCampG.Verfahren in
/-- **Frage:** Ich habe am 2. März 2026 in Tirol vollständig angezeigt, dass ich meinen Campingplatz wesentlich ändere, und nichts gehört. Darf ich am 3. Juli bauen?
    **Antwort:** Ja. Die Behörde hat vier Monate Zeit (bis 2. Juli); erledigt sie die Anzeige bis dahin nicht, darf das Vorhaben ausgeführt werden (§ 4 Abs 4 und 5). Am 2. Juli noch nicht. -/
theorem frage_tirol_schweigen :
    ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 7, 3⟩ .keine ⟨2026, 3, 2⟩ false false = .erlaubt ∧
      ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 7, 2⟩ .keine ⟨2026, 3, 2⟩ false false = .verboten := by decide +kernel

open AustrianLawLean.TirCampG.Strafen in
/-- **Frage:** Ich habe in Tirol ein Mobilheim aufgestellt, ohne es anzuzeigen, am Campingplatz hat sich sonst nichts wesentlich geändert. Droht mir dafür eine Geldstrafe?
    **Antwort:** Nein, nach dem LVwG Tirol (2024) gibt es dafür keinen Straftatbestand; die Anzeigepflicht besteht trotzdem, und die Größen- und Flächengrenzen für Mobilheime gelten. -/
theorem frage_tirol_mobilheim_ohne_anzeige :
    strafrahmen ⟨2026, 6, 1⟩ (.mobilheimOhneAnzeige false) = .keinTatbestand := by decide

open AustrianLawLean.TirCampG.Verfahren in
/-- **Frage:** Ich will meinen Tiroler Campingplatz für 13 Monate zusperren und dann wieder aufmachen. Muss ich das der Behörde sagen?
    **Antwort:** Ja. Unterbrechungen von mehr als einem Jahr sind unverzüglich schriftlich anzuzeigen, bei genau zwölf Monaten nicht (§ 6 Abs 2 lit a). -/
theorem frage_tirol_unterbrechung :
    anzeigepflichtig (.unterbrechung 13) = true ∧ anzeigepflichtig (.unterbrechung 12) = false := by decide

/-! ## Vorarlberg -/

open AustrianLawLean.VbgCampG.Verfahren in
/-- **Frage:** Darf mein Wohnwagen auf einem normalen Standplatz in Vorarlberg zwölf Wochen stehen?
    **Antwort:** Nein, nur auf einem Dauerstandplatz; acht Wochen (56 Tage) gehen überall, und kurze Unterbrechungen unterbrechen die Frist nicht (§ 9 Abs 2). -/
theorem frage_vbg_acht_wochen :
    aufstelldauerZulaessig ⟨2026, 12, 25⟩ 84 false = some false ∧ aufstelldauerZulaessig ⟨2026, 12, 25⟩ 84 true = some true ∧
      aufstelldauerZulaessig ⟨2026, 12, 25⟩ 56 false = some true := by decide

open AustrianLawLean.VbgCampG.Verfahren in
/-- **Frage:** Darf ich in Vorarlberg neben meinen Wohnwagen einen festen Anbau bauen, der nicht beim Eingang steht?
    **Antwort:** Ja, seit 11. Juli 2026 (LGBl.Nr. 34/2026), wenn er keine Fundamente (außer kleinen Punktfundamenten) hat und demontierbar ist; vorher nur im Eingangsbereich. Mit Betonfundament ist es offen, und der VwGH hat es zur früheren Fassung verneint. Die Flächengrenzen prüft diese Antwort nicht. -/
theorem frage_vbg_anbau :
    bauteilZulaessig ⟨2026, 12, 25⟩ (.anbau false true) = some .ja ∧ bauteilZulaessig ⟨2026, 7, 10⟩ (.anbau false true) = some .nein ∧
      bauteilZulaessig ⟨2026, 12, 25⟩ (.anbau false false) = some .offen := by decide

open AustrianLawLean.VbgCampG.Strafen in
/-- **Frage:** Ein Gast stellt trotz Untersagung des Bürgermeisters ein Zelt außerhalb des Campingplatzes in Vorarlberg auf. Droht ihm höchstens 700 Euro Strafe, solange das Zelt steht?
    **Antwort:** Ja: höchstens 700 Euro (lit g), und als Dauerdelikt dauert die Tat an, solange das Zelt steht (§ 19 Abs 2 und 4). -/
theorem frage_vbg_zelt :
    hoechststrafe ⟨2026, 12, 25⟩ .g = some 700 ∧ dauerdelikt ⟨2026, 12, 25⟩ .g = some true := by decide

/-! ## Salzburg -/

open AustrianLawLean.SbgCampG.Verfahren in
/-- **Frage:** Ich betreibe seit Jahren einen kostenlosen Zeltplatz in Salzburg, der seit 1. August 2026 bewilligungspflichtig ist. Darf ich ihn 2027 weiter betreiben, wenn ich am 1. Dezember 2026 um die Bewilligung angesucht habe?
    **Antwort:** Ja, vorläufig, bis über das Ansuchen rechtskräftig entschieden ist. Ein Ansuchen am 2. Dezember wäre zu spät (§ 16 Abs 12). -/
theorem frage_sbg_uebergang :
    vorlaeufigZulaessig true ⟨2027, 6, 1⟩ (some ⟨2026, 12, 1⟩) none = some .ja ∧
      vorlaeufigZulaessig true ⟨2027, 6, 1⟩ (some ⟨2026, 12, 2⟩) none = some .nein := by decide +kernel

open AustrianLawLean.SbgCampG.Verfahren in
/-- **Frage:** Mein Salzburger Campingplatz war vier Jahre geschlossen. Ist mein Betriebsrecht deshalb schon erloschen?
    **Antwort:** Nein, solange die Behörde das nicht mit Bescheid festgestellt hat. Mit Bescheid ist es nach mehr als drei Jahren erloschen (jeder Tag über drei Jahre genügt), ohne Verlängerung (§ 12 Abs 1 lit c). -/
theorem frage_sbg_erloschen :
    betriebsrechtErloschen (.nichtAusgeuebt 48 false false) = .nein ∧ betriebsrechtErloschen (.nichtAusgeuebt 48 true false) = .ja := by decide

open AustrianLawLean.SbgCampG.Strafen in
/-- **Frage:** Kann ich in Salzburg dafür bestraft werden, dass für die Gäste niemand Verantwortlicher erreichbar ist?
    **Antwort:** Offen. Nach dem Wortlaut bestraft § 15 Abs 1 Z 7 das Sorgen dafür, dass jemand erreichbar ist; gemeint ist offensichtlich das Gegenteil. Ob die allgemeine Ziffer 9 (Vorgaben dieses Gesetzes nicht erfüllt) den Fall erfasst, ist nicht entschieden. Die Pflicht zur Erreichbarkeit (§ 9 Abs 2) besteht jedenfalls. -/
theorem frage_sbg_verantwortlicher :
    ergebnis ⟨2026, 12, 25⟩ .verantwortlicherUnerreichbar = some .offen := by decide

end AustrianLawLean.Fragen.CampingplatzVerfahren

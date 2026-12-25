import AustrianLawLean.BgldBuG.Betrieb
import AustrianLawLean.KtnBuG.Betrieb
import AustrianLawLean.NOeBuG.Betrieb
import AustrianLawLean.StmkBuG.Betrieb
import AustrianLawLean.WrBuG.Standort

/-!
# Fragen: Betrieb eines Buschenschanks in fünf Bundesländern

Beispielfragen an die Module `BgldBuG.Betrieb`, `KtnBuG.Betrieb`, `NOeBuG.Betrieb`, `StmkBuG.Betrieb`,
`WrBuG.Betrieb` und `WrBuG.Standort` (Zukauf, Herkunft, Speisen, Unterhaltung, Fristen und Folgen von Übertretungen).
Die Antworten gelten im Modell; die Annahmen stehen im Kopf der Module (Fassung der RIS-Seiten vom 25. Dezember 2026).
Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fragen zum Betrieb eines Buschenschanks | zwölf Fragen

namespace AustrianLawLean.Fragen.BuschenschankBetrieb

/-! ## Burgenland -/

open AustrianLawLean.BgldBuG in
/-- **Frage:** Im Burgenland ist Ihnen durch Hagel Wein im Umfang von 3 000 kg Trauben ausgefallen. Sie bewirtschaften einen
    Hektar Weingarten. Dürfen Sie 3 000 kg Trauben zukaufen?
    **Antwort:** Nein, im Burgenland sind es höchstens 2 000 kg je Hektar, auch wenn mehr ausgefallen ist. -/
theorem frage_bgld_zukauf : zukaufHoechstmengeKg ⟨2026, 9, 1⟩ true 3000 100 = some 2000 := by decide

open AustrianLawLean.BgldBuG in
/-- **Frage:** Ab Montag, dem 15. Juni 2026, wollen Sie Ihre burgenländische Buschenschank zu anderen Zeiten öffnen. Sie
    zeigen das am Dienstag, dem 9. Juni, an. Reicht das?
    **Antwort:** Offen. Im Burgenland gilt eine Frist von fünf Werktagen. Ob der Samstag mitzählt, sagt das Gesetz nicht: Mit Samstag
    reicht es, ohne ihn nicht. -/
theorem frage_bgld_aenderung :
    aenderungsanzeigeRechtzeitig ⟨2026, 6, 15⟩ ⟨2026, 6, 9⟩ = some .offen := by decide +kernel

/-! ## Kärnten -/

open AustrianLawLean.KtnBuG in
/-- **Frage:** Sie führen eine Buschenschank in Kärnten. Darf eine Schülerin einer landwirtschaftlichen Fachschule im
    Pflichtpraktikum mitarbeiten?
    **Antwort:** Ja. In Kärnten ist das erlaubt, wenn das Praktikum im Lehrplan steht und in Ihrem Betrieb absolviert wird. -/
theorem frage_ktn_praktikum : arbeitskraftZulaessig ⟨2026, 7, 1⟩ .pflichtpraktikum = some true := by decide

open AustrianLawLean.KtnBuG in
/-- **Frage:** Dürfen Sie in einer Kärntner Buschenschank heiße Würstel servieren?
    **Antwort:** Nein, in Kärnten sind alle warmen Speisen ausgeschlossen. -/
theorem frage_ktn_warm : speiseZulaessig ⟨2026, 7, 1⟩ .warm = some false := by decide

/-! ## Niederösterreich -/

open AustrianLawLean.NOeBuG in
/-- **Frage:** Dürfen Sie in Ihrer niederösterreichischen Buschenschank drei Sorten Limonade anbieten?
    **Antwort:** Nein, in Niederösterreich sind höchstens zwei Sorten eines alkoholfreien kohlensäurehältigen Getränks erlaubt. -/
theorem frage_noe_limonade : erfrischungsSortenZulaessig ⟨2026, 7, 1⟩ 3 = some false := by decide

open AustrianLawLean.NOeBuG in
/-- **Frage:** Ihr Betrieb liegt in Niederösterreich und bewirtschaftet seit 1966 einen Weingarten außerhalb des Landes, 5 km
    Luftlinie von der Gemeindegrenze Ihrer Betriebsstätte. Dürfen Sie den Wein von dort ausschenken?
    **Antwort:** Nein. In Niederösterreich zählt eine Fläche außerhalb des Landes nur, wenn sie spätestens seit 1965 von der
    Betriebsstätte aus bewirtschaftet wird. -/
theorem frage_noe_weingarten_1966 :
    herkunftZulaessig ⟨2026, 9, 1⟩ ⟨false, true, 1966, 5000⟩ = some false := by decide

/-! ## Steiermark -/

open AustrianLawLean.StmkBuG in
/-- **Frage:** Sie haben eine steirische Buschenschank und wissen, dass warme Speisen verboten sind. Dürfen Sie im Herbst gebratene
    Kastanien anbieten?
    **Antwort:** Ja. In der Steiermark nennt das Gesetz Edelkastanien, „gekocht oder gebraten“, ausdrücklich. -/
theorem frage_stmk_kastanien : speiseZulaessig ⟨2026, 10, 1⟩ .edelkastanien = some true := by decide

open AustrianLawLean.StmkBuG in
/-- **Frage:** Sie werden in der Steiermark zum zweiten Mal rechtskräftig wegen eines schweren Verstoßes bestraft. Verlieren Sie das
    Buschenschankrecht für ein Jahr?
    **Antwort:** Nein, in der Steiermark sind es beim zweiten Mal sechs Monate. Ein Jahr gilt erst bei weiteren Verstößen. -/
theorem frage_stmk_zweite_uebertretung :
    folgeNachStrafe ⟨2026, 1, 1⟩ true 2 = some (.untersagung 6) := by decide

/-! ## Wien -/

open AustrianLawLean.WrBuG in
/-- **Frage:** In Ihrer Wiener Buschenschank kostet das billigste Achtel Wein 3,00 Euro. Genügt ein Viertel Traubensaft um
    6,00 Euro als günstiges alkoholfreies Getränk?
    **Antwort:** Ja, beim Preis genügt das in Wien. Saft und Wein kosten beide 24 Euro je Liter. Kein anderes kaltes alkoholisches Getränk
    außer Obstwein darf je Liter billiger sein. Den Saft müssen Sie besonders kennzeichnen. -/
theorem frage_wien_saft : preisregelErfuellt ⟨2026, 1, 1⟩ [⟨600, 250⟩] [⟨300, 125⟩] = some true := by decide

open AustrianLawLean.WrBuG in
/-- **Frage:** Sie haben am 1. Oktober 2026 fertigen Wein für Ihre Wiener Buschenschank zugekauft. Dürfen Sie im Frühjahr 2028
    wieder ausschenken?
    **Antwort:** Nein, in Wien erlischt das Recht dann für zwei Jahre, gerechnet ab dem Zukauf. -/
theorem frage_wien_zukauf : gesperrtWegenZukauf ⟨2026, 10, 1⟩ ⟨2028, 4, 1⟩ = some .ja := by decide

open AustrianLawLean.WrBuG in
/-- **Frage:** Sie wollen in der Woche ab dem 8. Juni 2026 in Ihrem Wiener Weingarten von Montag bis Freitag ausschenken. Geht das?
    **Antwort:** Nein, in Wien sind im Weingarten außerhalb des Betriebs vier Tage je Kalenderwoche erlaubt, dazu Feiertage. -/
theorem frage_wien_fuenf_tage :
    wochentageZulaessig ⟨2026, 6, 8⟩ [⟨2026, 6, 8⟩, ⟨2026, 6, 9⟩, ⟨2026, 6, 10⟩, ⟨2026, 6, 11⟩, ⟨2026, 6, 12⟩]
      = some false := by decide +kernel

open AustrianLawLean.WrBuG in
/-- **Frage:** Sie haben eine Buschenschank in Wien. Nur ein einziger Nachbar wird wiederholt unzumutbar belästigt. Kann der
    Magistrat die Ausschankzeit verkürzen?
    **Antwort:** Ja, in Wien genügt die Belästigung eines Nachbarn. So hat der Verwaltungsgerichtshof zur früheren Fassung entschieden.
    Ist der Nachbar erst nach der Errichtung der Buschenschank zugezogen, gilt eine strengere Grenze. -/
theorem frage_wien_ein_nachbar : vorschreibungOffensteht ⟨2026, 1, 1⟩ 1 true false .ja = some .ja := by decide

end AustrianLawLean.Fragen.BuschenschankBetrieb

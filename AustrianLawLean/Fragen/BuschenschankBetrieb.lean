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
/-- **Frage:** Im Burgenland ist mir durch Hagel Wein im Umfang von 3 000 kg Trauben ausgefallen; ich bewirtschafte einen
    Hektar Weingarten. Darf ich 3 000 kg Trauben zukaufen?
    **Antwort:** Nein, höchstens 2 000 kg je Hektar (§ 3 Abs 2), auch wenn mehr ausgefallen ist. -/
theorem frage_bgld_zukauf : zukaufHoechstmengeKg ⟨2026, 9, 1⟩ true 3000 100 = some 2000 := by decide

open AustrianLawLean.BgldBuG in
/-- **Frage:** Ich will im Burgenland eine geänderte Ausschankzeit ab Montag, dem 15. Juni 2026, am Dienstag, dem
    9. Juni, anzeigen. Reicht das?
    **Antwort:** Offen. Die Frist sind fünf Werktage (§ 8 Abs 3), und ob der Samstag mitzählt, sagt das Gesetz nicht:
    mit Samstag ja, ohne ihn nein. -/
theorem frage_bgld_aenderung :
    aenderungsanzeigeRechtzeitig ⟨2026, 6, 15⟩ ⟨2026, 6, 9⟩ = some .offen := by decide +kernel

/-! ## Kärnten -/

open AustrianLawLean.KtnBuG in
/-- **Frage:** Darf in einer Kärntner Buschenschank eine Schülerin einer landwirtschaftlichen Fachschule im
    Pflichtpraktikum mitarbeiten?
    **Antwort:** Ja, wenn das Praktikum im Lehrplan vorgesehen ist und im Betrieb des Berechtigten absolviert wird
    (§ 5 Abs 2). -/
theorem frage_ktn_praktikum : arbeitskraftZulaessig ⟨2026, 7, 1⟩ .pflichtpraktikum = some true := by decide

open AustrianLawLean.KtnBuG in
/-- **Frage:** Darf ich in Kärnten Würstel heiß servieren?
    **Antwort:** Nein, warme Speisen sind ausgeschlossen (§ 4 Abs 1). -/
theorem frage_ktn_warm : speiseZulaessig ⟨2026, 7, 1⟩ .warm = some false := by decide

/-! ## Niederösterreich -/

open AustrianLawLean.NOeBuG in
/-- **Frage:** Darf ich in Niederösterreich im Buschenschank drei Sorten Limonade anbieten?
    **Antwort:** Nein, höchstens zwei Sorten eines alkoholfreien kohlensäurehältigen Erfrischungsgetränks (§ 11). -/
theorem frage_noe_limonade : erfrischungsSortenZulaessig ⟨2026, 7, 1⟩ 3 = some false := by decide

open AustrianLawLean.NOeBuG in
/-- **Frage:** Ein niederösterreichischer Betrieb bewirtschaftet seit 1966 einen Weingarten außerhalb
    Niederösterreichs, 5 km Luftlinie von der Grenze der Gemeinde der Hauptbetriebsstätte. Darf dessen Wein ausgeschenkt werden?
    **Antwort:** Nein, die Fläche muss spätestens seit 1965 von der Hauptbetriebsstätte aus bewirtschaftet werden
    (§ 4 Abs 2). -/
theorem frage_noe_weingarten_1966 :
    herkunftZulaessig ⟨2026, 9, 1⟩ ⟨false, true, 1966, 5000⟩ = some false := by decide

/-! ## Steiermark -/

open AustrianLawLean.StmkBuG in
/-- **Frage:** Warme Speisen sind in der steirischen Buschenschank verboten. Darf ich im Herbst gebratene Kastanien
    anbieten?
    **Antwort:** Ja, § 5 Abs 1 lit c nennt Edelkastanien „gekocht oder gebraten“ ausdrücklich. -/
theorem frage_stmk_kastanien : speiseZulaessig ⟨2026, 10, 1⟩ .edelkastanien = some true := by decide

open AustrianLawLean.StmkBuG in
/-- **Frage:** Ich wurde in der Steiermark zum zweiten Mal rechtskräftig wegen eines schweren Verstoßes bestraft. Verliere
    ich das Buschenschankrecht für ein Jahr?
    **Antwort:** Nein, bei der zweiten Übertretung sind es sechs Monate; ein Jahr erst bei weiteren (§ 7 Abs 2). -/
theorem frage_stmk_zweite_uebertretung :
    folgeNachStrafe ⟨2026, 1, 1⟩ true 2 = some (.untersagung 6) := by decide

/-! ## Wien -/

open AustrianLawLean.WrBuG in
/-- **Frage:** In meinem Wiener Buschenschank kostet das billigste Achtel Wein 3,00 Euro. Genügt ein Viertel Traubensaft
    um 6,00 Euro als günstiges alkoholfreies Getränk?
    **Antwort:** Ja, beim Preis, wenn außer Obstwein kein anderes kaltes alkoholisches Getränk je Liter billiger ist: Wein
    und Saft kosten 24 Euro je Liter, und der Saft darf je Liter nicht teurer sein (§ 10 Abs 1).
    Er ist außerdem besonders zu kennzeichnen. -/
theorem frage_wien_saft : preisregelErfuellt ⟨2026, 1, 1⟩ [⟨600, 250⟩] [⟨300, 125⟩] = some true := by decide

open AustrianLawLean.WrBuG in
/-- **Frage:** Ich habe in Wien am 1. Oktober 2026 fertigen Wein für meinen Buschenschank zugekauft. Darf ich im
    Frühjahr 2028 wieder ausschenken?
    **Antwort:** Nein, das Recht ist auf zwei Jahre erloschen (§ 5 Abs 2); im Modell zählen sie ab dem Zukauf. -/
theorem frage_wien_zukauf : gesperrtWegenZukauf ⟨2026, 10, 1⟩ ⟨2028, 4, 1⟩ = some .ja := by decide

open AustrianLawLean.WrBuG in
/-- **Frage:** Ich will in der Woche ab dem 8. Juni 2026 in meinem Wiener Weingarten von Montag bis Freitag ausschenken. Geht
    das?
    **Antwort:** Nein, im Weingarten außerhalb des Betriebsstandortes und der sonstigen Betriebsflächen sind es vier Tage
    je Kalenderwoche, zusätzlich Feiertage (§ 4 Abs 3e). -/
theorem frage_wien_fuenf_tage :
    wochentageZulaessig ⟨2026, 6, 8⟩ [⟨2026, 6, 8⟩, ⟨2026, 6, 9⟩, ⟨2026, 6, 10⟩, ⟨2026, 6, 11⟩, ⟨2026, 6, 12⟩]
      = some false := by decide +kernel

open AustrianLawLean.WrBuG in
/-- **Frage:** Bei einem Buschenschank in Wien: Nur ein einziger Nachbar wird wiederholt unzumutbar belästigt. Kann der Magistrat die Ausschankzeit
    verkürzen?
    **Antwort:** Ja, die Belästigung eines Nachbarn genügt (VwGH 95/01/0233, zur damaligen Fassung des § 7 Abs 4).
    Vorausgesetzt ist, dass sie unzumutbar ist und der Nachbar nicht erst nach Errichtung des Buschenschankes zugezogen ist
    (sonst gilt § 7 Abs 4c). -/
theorem frage_wien_ein_nachbar : vorschreibungOffensteht ⟨2026, 1, 1⟩ 1 true false .ja = some .ja := by decide

end AustrianLawLean.Fragen.BuschenschankBetrieb

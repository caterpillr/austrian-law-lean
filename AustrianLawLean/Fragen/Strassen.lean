import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.OoeStrG.Bauabstand
import AustrianLawLean.KtnStrG.Bauabstand
import AustrianLawLean.StmkStrG.Bauabstand
import AustrianLawLean.TirStrG.Bauabstand
import AustrianLawLean.OoeStrG.Anrainer
import AustrianLawLean.OoeStrG.Enteignung
import AustrianLawLean.OoeStrG.Strafen
import AustrianLawLean.KtnStrG.Anrainer
import AustrianLawLean.KtnStrG.Enteignung
import AustrianLawLean.KtnStrG.Strafen
import AustrianLawLean.StmkStrG.Anrainer
import AustrianLawLean.StmkStrG.Enteignung
import AustrianLawLean.StmkStrG.Strafen
import AustrianLawLean.TirStrG.Anrainer
import AustrianLawLean.TirStrG.Enteignung
import AustrianLawLean.TirStrG.Strafen

/-!
# Fragen: Straßen in vier Bundesländern

Beispielfragen an die Module `OoeStrG`, `KtnStrG`, `StmkStrG` und `TirStrG` (Bauabstände, Anrainer, Rückübereignung, Strafen). Bei den
Bauabständen gilt: Die
Antworten gelten im Modell (siehe Dateikopf der Module), das Abstände nur nach dem Wortlaut der Landesgesetze rechnet und Bebauungspläne,
Bauordnungen und Verfahrensfristen ausklammert und bei den Rücksichten und Schutzinteressen nur die Wertungen übernimmt, die ihm der Aufrufer gibt; Abstände stehen in den Sätzen in Zentimetern. Die Abstände sind keine Empfehlung für ein Bauvorhaben. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Strassen

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Oberösterreich -/

open AustrianLawLean.OoeStrG.Bauabstand in
/-- **Frage:** Ich möchte einen Carport 8 m vom Straßenrand einer Gemeindestraße in Oberösterreich bauen; ein Bebauungsplan legt für
    die Stelle nichts anderes fest. Brauche ich die Zustimmung der Straßenverwaltung?
    **Antwort:** Ja, 8 m liegen im Modell noch innerhalb des Bereichs von acht Metern (§ 18 Abs 1; Lesart: die Grenze gehört dazu);
    schon bei 8,01 m braucht es sie nicht mehr. Ob die Zustimmung zu erteilen ist, hängt davon ab, ob die gefahrlose Benützbarkeit
    der Straße oder Rücksichten auf künftige Straßenbaumaßnahmen beeinträchtigt werden; solange das offen ist, bleibt es offen. Ob ein
    Bebauungsplan etwas anderes festlegt, ist hier angenommen (‚nein‘), nicht geprüft; wäre es offen, bliebe auch das Ergebnis offen.
    An einer früheren Bundesstraße, die als Landesstraße übertragen wurde (§ 40a), reicht die Zone bis 15 m. -/
theorem frage_ooe_carport_acht_meter :
    inZone .uebrige 800 = true ∧ inZone .uebrige 801 = false ∧
      pruefe .uebrige nein 800 offen nein = .offen ∧ pruefe .uebrige nein 800 nein nein = .zustimmungZuErteilen ∧
      pruefe .uebrige nein 801 offen offen = .keineZustimmungNoetig ∧ pruefe .uebrige offen 801 nein nein = .offen ∧
      inZone .nach40a 801 = true := by
  decide

open AustrianLawLean.OoeStrG.Bauabstand in
/-- **Frage:** Mein Grundstück liegt 40 m neben einer Landesstraße, und die Straße verläuft dort außerhalb des Ortsgebiets in
    Oberösterreich. Bin ich als Eigentümer Anrainer im Sinn des Gesetzes?
    **Antwort:** Ja, bei Verkehrsflächen des Landes außerhalb des Ortsgebiets reicht der Anrainerbereich bis 50 m (§ 2 Z 12; Lesart:
    die Grenze gehört dazu); bei 50,01 m wäre ich es nicht mehr. Angenommen ist, dass der Abstand vom nächsten Punkt des Grundstücks zur
    Straße gemessen wird und dass „neben der öffentlichen Straße“ von der Straße aus zählt; beides sagt der Wortlaut nicht. -/
theorem frage_ooe_anrainer_40 : istAnrainer .ausserhalb true 4000 = true ∧ istAnrainer .ausserhalb true 5001 = false := by
  decide

/-! ## Kärnten -/

open AustrianLawLean.KtnStrG.Bauabstand in
/-- **Frage:** In Kärnten möchte ich ein Gebäude 12 m neben einer Landesstraße außerhalb des Ortsgebiets errichten. Ist das ohne Ausnahme
    erlaubt?
    **Antwort:** Nein, innerhalb von 15 m dürfen dort bauliche Anlagen ohne Ausnahme weder errichtet noch geändert werden (§ 48 Abs 1).
    Der Ausnahme hat die Straßenverwaltung zuzustimmen, soweit Rücksichten der Straßenerhaltung nicht beeinträchtigt werden; stimmt sie
    nicht binnen sechs Wochen zu, entscheidet auf Antrag die Straßenbehörde (§ 49 Abs 1 Satz 1). Nach § 49 Abs 1 Satz 2 gilt das nicht,
    wenn die Straßenverwaltung gar keine Entscheidung getroffen hat; das bildet das Modell nicht ab. In 12 m gibt das Modell also nie
    ‚außerhalb der Zone‘, wie immer die Wertungen ausgehen. -/
theorem frage_ktn_gebaeude_landesstrasse :
    abs1Pruefe 1200 { Ruecksichten.alleNein with verkehr := .ja } ≠ .ausserhalbZone ∧ abs1Pruefe 1200 Ruecksichten.alleNein ≠ .ausserhalbZone ∧
      abs1Pruefe 1200 {} ≠ .ausserhalbZone ∧
      abs1Pruefe 1200 { Ruecksichten.alleNein with verkehr := .ja } = .keineAusnahmepflicht ∧
      abs1Pruefe 1200 Ruecksichten.alleNein = .ausnahmeZuzustimmen := by
  decide

open AustrianLawLean.KtnStrG.Bauabstand in
/-- **Frage:** In Kärnten soll ein Gebäude 2 m neben einer anderen öffentlichen Straße außerhalb des Ortsgebiets stehen. Kann die
    Straßenverwaltung das zulassen?
    **Antwort:** Ja, aber nur in berücksichtigungswürdigen Fällen und auf Antrag, und nicht unter 2 m (§ 48 Abs 2 Satz 2); schon 1,99 m sind
    zu wenig. Ob ein solcher Fall vorliegt, sagt das Modell nicht: Es bleibt offen, solange es nicht entschieden ist. Überregionale
    Radverkehrswege sind von der Regel ausgenommen (im Modell nicht abgebildet). -/
theorem frage_ktn_gebaeude_zwei_meter :
    abs2PruefeW .gebaeude 200 true ja = .ausnahmeZugelassen ∧ abs2PruefeW .gebaeude 199 true ja = .zuNah ∧
      abs2PruefeW .gebaeude 200 true offen = .offen ∧ abs2PruefeW .gebaeude 200 false ja = .zuNah := by
  decide

/-! ## Steiermark -/

open AustrianLawLean.StmkStrG.Bauabstand in
/-- **Frage:** In der Steiermark will ich eine Garage 14 m von einer Landesstraße entfernt bauen. Darf ich das ohne Ausnahme?
    **Antwort:** Nein, bei Landesstraßen gilt für Bauten eine Grenze von 15 m (§ 24 Abs 1 Z 2). Der Ausnahme hat die Straßenverwaltung
    zuzustimmen, soweit die Rücksichten auf Bestand, Verkehrssicherheit und künftige Verkehrsentwicklung nicht beeinträchtigt werden
    (Z 3); stimmt sie nicht binnen sechs Wochen zu, entscheidet auf Antrag die Landesregierung bzw. die Gemeinde (Z 4, im Modell nicht
    abgebildet). Bei 16 m wäre die Grenze eingehalten. -/
theorem frage_stmk_garage_14 :
    pruefe .landesstrasse .bauwerk 1400 Ruecksichten.alleNein = .ausnahmeZuzustimmen ∧
      pruefe .landesstrasse .bauwerk 1400 { Ruecksichten.alleNein with verkehrssicherheit := .ja } = .keineAusnahmepflicht ∧
      pruefe .landesstrasse .bauwerk 1600 Ruecksichten.alleNein = .ausserhalbGrenze := by
  decide

open AustrianLawLean.StmkStrG.Bauabstand in
/-- **Frage:** In der Steiermark will ich einen Zaun 4 m von einer Landesstraße aufstellen, der die Ablagerung von Schnee nicht behindert.
    Gilt dafür die Einfriedungsgrenze von 5 m?
    **Antwort:** Nein, die Zeile für Einfriedungen nimmt solche Zäune ausdrücklich aus (§ 24 Abs 1 Z 2): Für den schneedurchlässigen Zaun gibt es
    keine sichere Grenze. Ob für ihn die Zeile für bauliche Anlagen (15 m) gilt oder gar keine Grenze, entscheidet das Modell nicht: In
    4 m sagt es ‚Lesart offen‘, nie ‚zulässig‘; eine gewöhnliche Einfriedung in 4 m wäre dagegen in der Zone. -/
theorem frage_stmk_schneedurchlaessiger_zaun :
    sichereGrenze .landesstrasse .schneedurchlaessigerZaun = none ∧
      pruefe .landesstrasse .schneedurchlaessigerZaun 400 Ruecksichten.alleNein = .lesartOffen ∧
      pruefe .landesstrasse .einfriedung 400 Ruecksichten.alleNein = .ausnahmeZuzustimmen := by
  decide

/-! ## Tirol -/

open AustrianLawLean.TirStrG.Bauabstand in
/-- **Frage:** In Tirol will ich im Freiland ohne Bebauungsplan einen Carport 9 m vom Rand einer Landesstraße L aufstellen. Hält er § 49
    ein, ohne dass der Straßenverwalter zustimmt?
    **Antwort:** Nein, oberirdische bauliche Anlagen müssen von Landesstraßen L 10 m Abstand halten (§ 49 Abs 2 lit a). Hat der
    Straßenverwalter einem geringeren Abstand zugestimmt (§ 49 Abs 4) und wird kein Schutzinteresse der Straße beeinträchtigt, hielte er § 49
    ein; ohne Zustimmung ist er zu nah, mit Zustimmung bei beeinträchtigtem Schutzinteresse ist sie von Abs 4 nicht gedeckt. -/
theorem frage_tir_carport_neun :
    pruefe .freiland .landesL .oberirdisch 900 false Schutzinteressen.alleNein = .zuNah ∧
      pruefe .freiland .landesL .oberirdisch 900 true Schutzinteressen.alleNein = .zustimmungZugelassen ∧
      pruefe .freiland .landesL .oberirdisch 900 true { Schutzinteressen.alleNein with ausbau := .ja } = .zustimmungNichtGedeckt := by
  decide

open AustrianLawLean.TirStrG.Bauabstand in
/-- **Frage:** In Tirol will ich im Freiland ein Gebäude 4 m von einer Landesstraße B neu errichten (die Strecke gilt als Freilandstraße im
    Sinn der StVO 1960). Kann der Straßenverwalter das zulassen?
    **Antwort:** Nein, bei Neu- und Zubauten von Gebäuden an Landesstraßen darf der Abstand von 5 m nicht unterschritten werden (§ 49 Abs 4). -/
theorem frage_tir_gebaeude_vier :
    pruefe .freiland .landesBFreilandstrecke .gebaeude 400 true Schutzinteressen.alleNein = .zuNah := by
  decide

/-! ## Nachbarpflichten, Rückübereignung und Strafen in Oberösterreich, Kärnten, Steiermark und Tirol -/

section

open AustrianLawLean.Grundlagen.Wertung.Wertung

open AustrianLawLean.OoeStrG.Bauabstand in
/-- **Frage:** Darf ich in Oberösterreich eine Hecke 1,5 m vom Straßenrand pflanzen?
    **Antwort:** Nur mit Zustimmung der Straßenverwaltung: Lebende Zäune und Hecken brauchen sie innerhalb von acht Metern neben dem
    Straßenrand, soweit der Bebauungsplan nichts anderes festlegt (§ 18 Abs 1; Radfahr-, Fußgänger- und Wanderwege sind ausgenommen).
    Die Zustimmung ist zu erteilen, wenn die gefahrlose Benützbarkeit der Straße und künftige Straßenbaumaßnahmen nicht beeinträchtigt
    werden. Angenommen ist hier, dass der Bebauungsplan nichts anderes sagt und nichts beeinträchtigt wird. -/
theorem frage_ooe_hecke :
    pruefe .uebrige .nein 150 .nein .nein = .zustimmungZuErteilen ∧ pruefe .uebrige .nein 801 .nein .nein = .keineZustimmungNoetig := by
  decide

open AustrianLawLean.OoeStrG.Enteignung in
/-- **Frage:** Mein Grundstück wurde in Oberösterreich am 10. März 2025 rechtskräftig enteignet und nicht für den Zweck verwendet. Kann
    ich im April 2029 die Rückübereignung beantragen?
    **Antwort:** Nein, die sechs Jahre nach § 38 Abs 1 sind noch nicht abgelaufen; ohne Aufforderung der Straßenverwaltung ist der
    Antrag ab dem 11. März 2031 möglich und nach zehn Jahren erloschen. -/
theorem frage_ooe_rueckuebereignung_frueh :
    antrag {} ⟨2025, 3, 10⟩ ⟨2029, 4, 1⟩ none true .keine = some .verfrueht ∧
      antrag {} ⟨2025, 3, 10⟩ ⟨2031, 3, 11⟩ none true .keine = some .zulaessig ∧
      antrag {} ⟨2025, 3, 10⟩ ⟨2035, 3, 13⟩ none true .keine = some .erloschen := by decide +kernel

open AustrianLawLean.OoeStrG.Strafen in
/-- **Frage:** Ich habe in Oberösterreich beim Einparken fahrlässig einen Straßenbestandteil beschädigt und es sofort mit meinem Namen
    der Polizei gemeldet. Ist das eine Verwaltungsübertretung nach dem Straßengesetz?
    **Antwort:** Nein (§ 39 Abs 2). Schadenersatz bleibt davon unberührt; das Modell sagt dazu nichts. -/
theorem frage_ooe_parkschaden :
    rahmen ⟨2025, 5, 2⟩ (.strassenschaden true true) = none ∧ rahmen ⟨2025, 5, 2⟩ (.strassenschaden true false) ≠ none := by decide

open AustrianLawLean.KtnStrG.Anrainer in
/-- **Frage:** Darf ich in Kärnten an meinem Zaun, der 1,5 m vom Straßenrand steht, Stacheldraht in 1,6 m Höhe anbringen?
    **Antwort:** Nein, bis 2 m vom Straßenrand erst ab 2 m Höhe und nur gefährdungsfrei (§ 50). -/
theorem frage_ktn_stacheldraht :
    stacheldrahtAm ⟨2025, 1, 1⟩ 150 160 true = some .verboten ∧ stacheldrahtAm ⟨2025, 1, 1⟩ 150 200 true = some .zulaessig := by
  decide

open AustrianLawLean.KtnStrG.Enteignung in
/-- **Frage:** Die Baubeginnfrist meiner Kärntner Enteignung lief am 1. Mai 2020 ab, und es wurde nie begonnen. Kann ich im April 2025 die
    Rückübereignung begehren?
    **Antwort:** Ja, binnen fünf Jahren nach Ablauf der Frist (§ 39 Abs 1), gegen Rückerstattung der empfangenen Entschädigung. -/
theorem frage_ktn_rueckuebereignung :
    rueckuebereignung {} false false ⟨2020, 5, 1⟩ none ⟨2025, 4, 30⟩ = some .ja := by decide +kernel

open AustrianLawLean.KtnStrG.Strafen in
/-- **Frage:** Kann mir in Kärnten wegen Weidens am Straßenbankett eine Ersatzfreiheitsstrafe drohen?
    **Antwort:** Nein. Die Zuwiderhandlung gegen § 52 kostet bis 500 Euro, Ersatzfreiheitsstrafen werden nicht verhängt (§ 72); vorausgesetzt ist, dass keine andere
    Strafbestimmung mit höherer Strafe greift. -/
theorem frage_ktn_ersatzfreiheitsstrafe :
    hoechststrafeCent ⟨2025, 6, 1⟩ false (.zuwiderhandlung 52 1) = some 50000 ∧ ersatzfreiheitsstrafeTage = 0 := by decide

open AustrianLawLean.StmkStrG.Anrainer in
/-- **Frage:** Muss ich in der Steiermark meine 1,5 m hohe Hecke 3 m neben der Straße auf Verlangen der Straßenverwaltung ändern?
    **Antwort:** Ja, sie überragt die Straße um mehr als 1 m (§ 26 Abs 4); „überragen“ liest die Frage als Höhe über der Straße. -/
theorem frage_stmk_hecke :
    heckeZuAendernAm ⟨2025, 1, 1⟩ ⟨300, 150, true⟩ true = some true := by decide

open AustrianLawLean.StmkStrG.Enteignung in
/-- **Frage:** Mein Grundstück in der Steiermark liegt seit kurzem in einem Straßenplanungsgebiet. Gilt das Bauverbot unbefristet?
    **Antwort:** Nein, höchstens zwei Jahre, einmal um bis zu zwei Jahre verlängerbar (§ 52 Abs 3). -/
theorem frage_stmk_planungsgebiet :
    dauerHoechstJahre 0 = some 2 ∧ dauerHoechstJahre 2 = some 4 ∧ dauerHoechstJahre 3 = none := by decide

open AustrianLawLean.StmkStrG.Strafen in
/-- **Frage:** Ist eine leichte, fahrlässige Beschädigung einer Straße in der Steiermark strafbar?
    **Antwort:** Nein, § 55 ist nur strafbar, wenn der Schaden vorsätzlich oder in erheblichem Ausmaß verursacht wurde (§ 56 Abs 2). -/
theorem frage_stmk_beschaedigung :
    strafbarkeit ⟨2025, 1, 1⟩ 55 false true .nein = some .nichtStrafbar := by decide

open AustrianLawLean.TirStrG.Anrainer in
/-- **Frage:** Ich will in Tirol neben der Straße Bäume fällen, die die Straße gefährden können; reicht die Anzeige eine Woche
    vorher?
    **Antwort:** Nein, mindestens zwei Wochen vorher und schriftlich beim Straßenverwalter (§ 51 Abs 1), wenn die Arbeit keiner
    straßenpolizeilichen Bewilligung bedarf. -/
theorem frage_tir_anzeige :
    anzeigeRechtzeitig {} true ⟨2025, 6, 9⟩ ⟨2025, 6, 16⟩ = some .nein := by decide +kernel

open AustrianLawLean.TirStrG.Enteignung in
/-- **Frage:** Ich habe in Tirol in einem Enteignungsverfahren 100 000 Euro Vergütung zugesprochen bekommen. Bekomme ich für die
    Vertretungskosten mehr als 1 500 Euro pauschal?
    **Antwort:** Nein, 1,5 vH sind genau 1 500 Euro (§ 74), sofern der Enteignungsantrag weder (auch nicht teilweise) ab- oder zurückgewiesen noch
    in mehr als geringfügigem Umfang zurückgezogen wurde. -/
theorem frage_tir_pauschale :
    ersatzAm ⟨2025, 1, 1⟩ false .nein 10000000 = some (some (.pauschal (150000 * 1000))) := by decide

open AustrianLawLean.TirStrG.Strafen in
/-- **Frage:** Haftet in Tirol der Zulassungsbesitzer für die Strafe, wenn die Person, der er das Auto geliehen hat, eine Straßenmaut nicht
    bezahlt?
    **Antwort:** Ja, zur ungeteilten Hand mit dem Lenker (§ 76 Abs 2). -/
theorem frage_tir_maut : zulassungsbesitzerHaftet ⟨2025, 6, 1⟩ .maut true = some true := by decide

end

end AustrianLawLean.Fragen.Strassen

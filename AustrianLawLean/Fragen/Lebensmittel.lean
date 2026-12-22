import AustrianLawLean.LMSVG.Verbote
import AustrianLawLean.LMSVG.Strafrahmen
import AustrianLawLean.LMSVG.Verfolgung
import AustrianLawLean.LMSVG.Probenahme
import AustrianLawLean.LMSVG.ValorisierungAllaussagen
import AustrianLawLean.VStG.Verjaehrung

/-!
# Fragen: Lebensmittelrecht (Verbote, Strafen, Verfolgung, Probenahme, Valorisierung)

Beispielfragen an die Module von AP 166 (Lebensmittelsicherheits- und Verbraucherschutzgesetz). Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: LMSVG: sieben Fragen (Werbung mit „ohne Konservierungsstoffe“, Mindeststrafe bei Altfall, Strafverfügung nach einem Jahr, Gegenprobe, Entschädigung ab 150 Euro, Valorisierung bei genau zwei Prozent, Rundung ab 2027) | `frage_ohne_konservierungsstoffe`, `frage_mindeststrafe_alttat`, `frage_strafverfuegung_nach_einem_jahr`, `frage_gegenprobe_fehlt`, `frage_entschaedigung_150_euro`, `frage_valorisierung_zwei_prozent`, `frage_valorisierung_rundung_2027`

namespace AustrianLawLean.Fragen.Lebensmittel

open AustrianLawLean.Grundlagen

/-! ## Werbung -/

open AustrianLawLean.LMSVG.Verbote in
/-- **Frage:** Ich bewerbe mein Mineralwasser mit „ohne Konservierungsstoffe“. Das stimmt, aber kein Mineralwasser enthält welche. Ist das eine verbotene Irreführung? **Antwort:** Ja, nach der Rechtsprechung des VwGH ist die
    Angabe zur Irreführung geeignet, wenn sie zu verstehen gibt, dass sich das Lebensmittel durch ein besonderes Merkmal auszeichnet, obwohl alle vergleichbaren Lebensmittel es haben, und das auch, wenn die Angabe wahr ist
    (§ 5 Abs 2 Z 3 LMSVG, VwGH Ra 2019/10/0144). Das Modell sagt nichts über das Wettbewerbsrecht. -/
theorem frage_ohne_konservierungsstoffe :
    beurteilung ⟨2026, 12, 9⟩ einwandfrei
      { neutral .bewerben with angabe := some ⟨.besonderesMerkmal, false, true, .information⟩ } = .verboten [.irrefuehrung .information] := by
  decide

/-! ## Strafen -/

open AustrianLawLean.LMSVG.Strafrahmen in
/-- **Frage:** Ich habe am 15. Juni 2021 vorsätzlich ein für den Verzehr ungeeignetes Lebensmittel in Verkehr gebracht, in Kenntnis der Rechtswidrigkeit, mit nicht unbedeutenden Folgen; es ist mein erster Verstoß. Am 9. Dezember 2026
    entscheidet die Behörde. Muss sie mindestens 700 Euro Geldstrafe verhängen? **Antwort:** Nein. Zur Tatzeit galt noch eine Mindeststrafe von 700 Euro (§ 90 Abs 1 LMSVG bis 31. 12. 2021), und der Höchstbetrag war 50 000 Euro. Seit
    1. 1. 2022 gibt es keine Mindeststrafe mehr, der Höchstbetrag ist 35 000 Euro; da das neue Recht in der Gesamtauswirkung günstiger ist, gilt es (§ 1 Abs 2 VStG), im Modell als Dominanz von Höchst- und Mindestbetrag gelesen. Ob sie überhaupt noch strafen darf, ist eine zweite Frage: Die Strafbarkeit erlischt durch Verjährung nach drei Jahren ab dem Abschluss der Tat (§ 31 Abs 2 VStG),
    hier rechnerisch mit Ablauf des 15. Juni 2024; das ist ein Samstag, mit der Verschiebung, die der VwGH auch hier anwendet (Ra 2021/17/0092), also mit Ablauf des 17. Juni 2024. Am 9. Dezember 2026 kommt eine Strafe (dann zwischen null und 35 000 Euro) nur in Betracht, wenn das Straferkenntnis innerhalb der Frist zugestellt oder verkündet wird (VwGH Ro 2022/02/0026). Das setzt voraus, dass mindestens 906 Tage nach § 31 Abs 2 Z 1 bis 4 VStG nicht in die Frist eingerechnet werden
    (etwa ein Strafverfahren bei Gericht wegen der Tat oder ein Verfahren vor dem Verwaltungsgerichtshof) und dass rechtzeitig eine Verfolgungshandlung gesetzt wurde (im Beispiel am 1. September 2021). Ohne solche Zeiten ist die Tat verjährt.
    (Bei 905 Tagen endete die Frist am Montag, 7. Dezember 2026; bei 906 Tagen rechnerisch am Feiertag 8. Dezember, verschoben auf den 9. Dezember.) -/
theorem frage_mindeststrafe_alttat :
    anwendbar ⟨2021, 6, 15⟩ ⟨2026, 12, 9⟩ .abs1Lebensmittel true true false = some (.rechtDerEntscheidung ⟨0, 3_500_000⟩) ∧
    AustrianLawLean.VStG.Verjaehrung.pruefe (some AustrianLawLean.AVG.Fristen.kalender2026) { abgeschlossen := ⟨2021, 6, 15⟩ } 0 [AustrianLawLean.AVG.Fristen.tagNr 2021 9 1]
      (AustrianLawLean.AVG.Fristen.tagNr 2024 6 17) = .nichtVerjaehrt ∧
    AustrianLawLean.VStG.Verjaehrung.pruefe (some AustrianLawLean.AVG.Fristen.kalender2026) { abgeschlossen := ⟨2021, 6, 15⟩ } 0 [AustrianLawLean.AVG.Fristen.tagNr 2021 9 1]
      (AustrianLawLean.AVG.Fristen.tagNr 2024 6 18) = .strafbarkeitsverjaehrt ∧
    AustrianLawLean.VStG.Verjaehrung.pruefe (some AustrianLawLean.AVG.Fristen.kalender2026) { abgeschlossen := ⟨2021, 6, 15⟩ } 905 [AustrianLawLean.AVG.Fristen.tagNr 2021 9 1]
      (AustrianLawLean.AVG.Fristen.tagNr 2026 12 9) = .strafbarkeitsverjaehrt ∧
    AustrianLawLean.VStG.Verjaehrung.pruefe (some AustrianLawLean.AVG.Fristen.kalender2026) { abgeschlossen := ⟨2021, 6, 15⟩ } 906 [AustrianLawLean.AVG.Fristen.tagNr 2021 9 1]
      (AustrianLawLean.AVG.Fristen.tagNr 2026 12 9) = .nichtVerjaehrt ∧
    AustrianLawLean.VStG.Verjaehrung.pruefe (some AustrianLawLean.AVG.Fristen.kalender2026) { abgeschlossen := ⟨2021, 6, 15⟩ } 906 []
      (AustrianLawLean.AVG.Fristen.tagNr 2026 12 9) = .verfolgungsverjaehrt := by
  decide

open AustrianLawLean.LMSVG.Verfolgung in
open AustrianLawLean.VStG.Verjaehrung (pruefe Ausgang) in
open AustrianLawLean.AVG.Fristen (tagNr) in
/-- **Frage:** Mein Betrieb hat am Mittwoch, 9. Dezember 2026, Ware mit einer unzulässigen nährwertbezogenen Angabe auf der Verpackung ausgeliefert (§ 90 Abs 3 Z 1 LMSVG). Seither hat die Behörde nichts gegen mich unternommen. Darf sie mir am Freitag, 10. Dezember 2027, noch eine
    Strafverfügung ausstellen? **Antwort:** Nein. Die Tat ist mit der Auslieferung abgeschlossen (VwGH Ra 2017/10/0147), die Jahresfrist des § 90 Abs 7 LMSVG endet, wenn sie wie die des § 31 Abs 1 VStG beginnt und berechnet wird (Lesart des Modells: Abs 7 nennt keinen Beginn), am Donnerstag, 9. Dezember 2027; am 10. Dezember 2027
    ist die Verfolgung dann verjährt. Eine Strafverfügung am 9. Dezember 2027 wäre noch rechtzeitig. Weil der letzte Tag ein Werktag ist, kommt es auf die Verschiebung nach § 33 Abs 2 AVG nicht an.
    Anders, wenn schon vorher eine Verfolgungshandlung wegen dieser Tat gegen die Person als Beschuldigte gesetzt wurde (§ 32 Abs 2 VStG; etwa am 1. März 2027): Dann steht die Jahresfrist einer Strafverfügung am 10. Dezember 2027 nicht entgegen. -/
theorem frage_strafverfuegung_nach_einem_jahr :
    pruefe none (tatErzeugungsbetrieb ⟨2026, 12, 9⟩) 0 [tagNr 2027 12 10] (tagNr 2028 2 1) = Ausgang.verfolgungsverjaehrt ∧
    pruefe none (tatErzeugungsbetrieb ⟨2026, 12, 9⟩) 0 [tagNr 2027 12 9] (tagNr 2028 2 1) = Ausgang.nichtVerjaehrt ∧
    pruefe none (tatErzeugungsbetrieb ⟨2026, 12, 9⟩) 0 [tagNr 2027 3 1, tagNr 2027 12 10] (tagNr 2028 2 1) = Ausgang.nichtVerjaehrt := by
  decide

/-! ## Probenahme -/

open AustrianLawLean.LMSVG.Probenahme in
/-- **Frage:** Bei der Kontrolle in meinem Geschäft wurde eine teilbare Probe von meinem Joghurt genommen, aber keine Gegenprobe bei mir zurückgelassen. Hat das Folgen für mich? **Antwort:** Ja, die Probe war zu teilen (drei Teile: ein
    amtlicher, zwei Gegenproben, § 36 Abs 2 LMSVG); wird keine Gegenprobe zurückgelassen, ist das Recht des Unternehmens auf ein Gegengutachten verletzt (VwGH Ra 2019/10/0001). Ob das amtliche Gutachten dadurch unverwertbar wird, sagt das Modell nicht. -/
theorem frage_gegenprobe_fehlt :
    teilung ⟨false, true, true, false⟩ = .dreiTeile ∧ rechtAufGegengutachtenVerletzt (teilung ⟨false, true, true, false⟩) 0 = some true := by
  decide

open AustrianLawLean.LMSVG.Probenahme in
/-- **Frage:** Die Kontrolleurin hat eine Probe im Einstandswert von genau 150,00 Euro entnommen. Bekomme ich eine Entschädigung? **Antwort:** Nein, die Entschädigung steht nur zu, wenn der Wert der Probe 150 Euro, bezogen auf den Einstandspreis, **übersteigt**
    (§ 36 Abs 10 LMSVG); bei 150,01 Euro ginge es, auf Verlangen und solange auf Grund der Probe niemand bestraft, verurteilt oder der Verfall erkannt wurde, wobei die Höhe das Gesetz nicht nennt. -/
theorem frage_entschaedigung_150_euro :
    entschaedigung ⟨15_000, true, false, false⟩ = .keinAnspruchWertZuGering ∧
    entschaedigung ⟨15_001, true, false, false⟩ = .anspruch := by
  decide

/-! ## Valorisierung der Gebühren -/

open AustrianLawLean.LMSVG.Valorisierung in
/-- **Frage:** Der Verbraucherpreisindex ist seit der letzten Anpassung der Gebühr für die Schlachttier- und Fleischuntersuchung in einem Großbetrieb (§ 64 Abs 4 und 6 LMSVG) um genau 2 % gestiegen. Wird die Gebühr zum 1. Jänner angehoben? **Antwort:** Nein: Der Betrag ändert sich nur, wenn die Indexerhöhung **mehr als** 2 % beträgt (§ 64 Abs 6 Satz 1 LMSVG); bei genau 2 % bleibt er, und die Erhöhung zählt nach der Lesart des Modells im Folgejahr weiter gegen dieselbe Basis (Satz 2). Das Modell zeigt das für jeden Betrag und jeden Basisindex ab 1 (`AustrianLawLean.LMSVG.ValorisierungAllaussagen.valorisiere_unter_schwelle`, `AustrianLawLean.LMSVG.ValorisierungAllaussagen.valorisiere_ueber_schwelle`); an einem Beispiel: Basis 1000, Index 1020 lässt 100,00 Euro unverändert, Index 1021 ergibt 102,10 Euro. Die tatsächlich kundgemachten Beträge liest das Modell nicht. -/
theorem frage_valorisierung_zwei_prozent :
    valorisiere .ab2027 ⟨10_000, 1000⟩ 1020 = some ⟨10_000, 1000⟩ ∧
    valorisiere .ab2027 ⟨10_000, 1000⟩ 1021 = some ⟨10_210, 1021⟩ ∧
    valorisiere .ab2027 ⟨10_000, 1000⟩ 900 = some ⟨10_000, 1000⟩ := by
  decide

open AustrianLawLean.LMSVG.Valorisierung AustrianLawLean.LMSVG.ValorisierungAllaussagen in
/-- **Frage:** Eine Gebühr von 10,00 Euro, die nach § 64 Abs 6 oder § 66 Abs 2 LMSVG valorisiert wird, müsste wegen eines Indexanstiegs von 1000 auf 1025 angepasst werden. Wie viel macht es aus, dass ab 2027 auf zwei Kommastellen statt auf volle zehn Cent gerundet wird, und kann der Unterschied größer als fünf Cent werden? **Antwort:** Bei der Anpassung zum 1. Jänner 2026 ergibt sich 10,30 Euro (auf zehn Cent gerundet), bei der Anpassung zum 1. Jänner 2027 10,25 Euro; nach der Lesart des Modells beträgt der Unterschied bei gleichem Betrag und gleichem Index nie mehr als fünf Cent (`rundung_fassungen_hoechstens_fuenf_cent`), und hier werden fünf Cent erreicht. -/
theorem frage_valorisierung_rundung_2027 :
    (valorisiere (fassungAm ⟨2026, 1, 1⟩) ⟨1000, 1000⟩ 1025).map (·.betragCent) = some 1030 ∧
    (valorisiere (fassungAm ⟨2027, 1, 1⟩) ⟨1000, 1000⟩ 1025).map (·.betragCent) = some 1025 ∧
    ∀ (s a b : Stand) (n : Nat), 0 < s.basisIndex → valorisiere .bis2026 s n = some a → valorisiere .ab2027 s n = some b →
      a.betragCent ≤ b.betragCent + 5 ∧ b.betragCent ≤ a.betragCent + 5 :=
  ⟨by decide, by decide, fun s a b n hb ha hb' =>
    (rundung_fassungen_hoechstens_fuenf_cent s a b n hb ha hb').2⟩

end AustrianLawLean.Fragen.Lebensmittel

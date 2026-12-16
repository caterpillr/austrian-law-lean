import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.OoeStrG.Bauabstand
import AustrianLawLean.KtnStrG.Bauabstand
import AustrianLawLean.StmkStrG.Bauabstand
import AustrianLawLean.TirStrG.Bauabstand

/-!
# Fragen: Bauen neben Straßen in vier Bundesländern

Beispielfragen an die Module `OoeStrG.Bauabstand`, `KtnStrG.Bauabstand`, `StmkStrG.Bauabstand` und `TirStrG.Bauabstand`. Die
Antworten gelten im Modell (siehe Dateikopf der Module), das Abstände nur nach dem Wortlaut der Landesgesetze rechnet und Bebauungspläne,
Bauordnungen und Verfahrensfristen ausklammert. Die Abstände sind keine Empfehlung für ein Bauvorhaben. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Strassen

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Oberösterreich -/

open AustrianLawLean.OoeStrG.Bauabstand in
/-- **Frage:** Ich möchte einen Carport 8 m vom Straßenrand einer Gemeindestraße in Oberösterreich bauen. Brauche ich die Zustimmung der
    Straßenverwaltung?
    **Antwort:** Ja, 8 m liegen noch innerhalb des Bereichs von acht Metern (§ 18 Abs 1); erst ab 9 m braucht es sie nicht mehr.
    Ob die Zustimmung zu erteilen ist, hängt davon ab, ob die gefahrlose Benützbarkeit der Straße beeinträchtigt wird. -/
theorem frage_ooe_carport_acht_meter : zustimmungNoetig 8 = true ∧ zustimmungNoetig 9 = false := by
  decide

open AustrianLawLean.OoeStrG.Bauabstand in
/-- **Frage:** Ich wohne 40 m neben einer Landesstraße außerhalb des Ortsgebiets in Oberösterreich. Bin ich Anrainer im Sinn des Gesetzes?
    **Antwort:** Ja, bei Landesstraßen außerhalb des Ortsgebiets reicht der Anrainerbereich bis 50 m (§ 2 Z 12); bei 51 m wäre ich es nicht mehr. -/
theorem frage_ooe_anrainer_40 : istAnrainer .ausserhalb true 40 = true ∧ istAnrainer .ausserhalb true 51 = false := by
  decide

/-! ## Kärnten -/

open AustrianLawLean.KtnStrG.Bauabstand in
/-- **Frage:** In Kärnten möchte ich ein Gebäude 12 m neben einer Landesstraße außerhalb des Ortsgebiets errichten. Ist das ohne Ausnahme
    erlaubt?
    **Antwort:** Nein, innerhalb von 15 m darf dort ohne Zustimmung der Straßenverwaltung nichts errichtet werden (§ 48 Abs 1). -/
theorem frage_ktn_gebaeude_landesstrasse : abs1Pruefe 12 nein = .verboten := by
  decide

open AustrianLawLean.KtnStrG.Bauabstand in
/-- **Frage:** In Kärnten soll ein Gebäude 2 m neben einer anderen öffentlichen Straße außerhalb des Ortsgebiets stehen. Kann die
    Straßenverwaltung das zulassen?
    **Antwort:** Ja, bei Gebäuden darf die Entfernung auf 2 m herabgesetzt werden (§ 48 Abs 2 Satz 2); darunter nicht. Ob sie es tut, ist
    eine Wertung und bleibt offen, solange sie es nicht entschieden hat. -/
theorem frage_ktn_gebaeude_zwei_meter : abs2Pruefe .gebaeude 2 ja = .ausnahmeZulaessig ∧ abs2Pruefe .gebaeude 1 ja = .zuNah := by
  decide

/-! ## Steiermark -/

open AustrianLawLean.StmkStrG.Bauabstand in
/-- **Frage:** In der Steiermark will ich eine Garage 14 m von einer Landesstraße entfernt bauen. Darf ich das ohne Zustimmung?
    **Antwort:** Nein, bei Landesstraßen gilt für Bauten eine Grenze von 15 m (§ 24 Abs 1 Z 2); ohne Ausnahme der Straßenverwaltung
    ist die Garage nicht vorzunehmen. Bei 16 m wäre die Grenze eingehalten. -/
theorem frage_stmk_garage_14 :
    pruefe .landesstrasse .bauwerk 14 nein = .nichtVorzunehmen ∧ pruefe .landesstrasse .bauwerk 16 nein = .ausserhalbGrenze := by
  decide

open AustrianLawLean.StmkStrG.Bauabstand in
/-- **Frage:** In der Steiermark will ich einen Zaun 4 m von einer Landesstraße aufstellen, der den Schnee nicht am Räumen hindert.
    Gilt dafür die Einfriedungsgrenze von 5 m?
    **Antwort:** Offen (das Modell sagt „nicht geregelt“). Der Wortlaut nimmt solche Zäune aus der Einfriedungsregel aus und nennt für sie keine Grenze (§ 24 Abs 1 Z 2);
    das Modell sagt deshalb „nicht geregelt“. -/
theorem frage_stmk_schneezaun : pruefe .landesstrasse .schneezaun 4 nein = .nichtGeregelt := by
  decide

/-! ## Tirol -/

open AustrianLawLean.TirStrG.Bauabstand in
/-- **Frage:** In Tirol will ich im Freiland einen Carport 9 m vom Rand einer Landesstraße L aufstellen. Darf er dort stehen, ohne dass der
    Straßenverwalter zustimmt?
    **Antwort:** Nein, oberirdische Anlagen müssen auf Landesstraßen L 10 m Abstand halten (§ 49 Abs 2 lit a). Nur wenn der
    Straßenverwalter einem geringeren Abstand zustimmt (§ 49 Abs 4), wäre er zulässig; ohne Zustimmung ist er zu nah. -/
theorem frage_tir_carport_neun : pruefe .freiland .landesL .oberirdisch 9 nein = .zuNah := by
  decide

open AustrianLawLean.TirStrG.Bauabstand in
/-- **Frage:** In Tirol will ich im Freiland ein Gebäude 4 m von einer Landesstraße B neu errichten. Kann der Straßenverwalter das
    zulassen?
    **Antwort:** Nein, bei Neu- und Zubauten von Gebäuden an Landesstraßen darf der Abstand von 5 m nicht unterschritten werden (§ 49 Abs 4). -/
theorem frage_tir_gebaeude_vier : pruefe .freiland .landesB .gebaeude 4 ja = .zuNah := by
  decide

end AustrianLawLean.Fragen.Strassen

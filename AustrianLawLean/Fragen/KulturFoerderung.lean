import AustrianLawLean.TirKulturFG.Foerderung
import AustrianLawLean.VlbgKulturFG.Foerderung
import AustrianLawLean.OoeKulturFG.Foerderung

/-!
# Fragen: Kulturförderung in Tirol, Vorarlberg und Oberösterreich

Beispielfragen an die Module `TirKulturFG.Foerderung`, `VlbgKulturFG.Foerderung` und `OoeKulturFG.Foerderung`. Die Antworten gelten für
die Fassungen, die im Kopf der Module genannt sind (Stand 1. Januar 2027). Niederösterreich ist nicht enthalten.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KulturFoerderung

open AustrianLawLean.Grundlagen

/-- **Frage (Tirol):** Sie leiten eine Ausstellung in Innsbruck und möchten ein Gemälde aus Italien ausleihen. Kann das Land Tirol dem
    Leihgeber vor der Einfuhr des Gemäldes eine rechtsverbindliche Immunitätszusage geben, wenn Ihr schriftlicher, begründeter Antrag
    vorliegt, die Ausstellung im öffentlichen Interesse liegt und sie keine Ausstellung eines Bundesmuseums ist?
    **Antwort:** Ja, das Land darf zusagen, muss es aber nicht; einen Anspruch darauf gibt es nicht (Tiroler Kulturförderungsgesetz 2010,
    § 14b Abs 1 und 3). -/
theorem frage_kf_tir_immunitaet :
    TirKulturFG.zusageMoeglich TirKulturFG.beispielImmunitaet = .ja := by
  decide +kernel

/-- **Frage (Tirol):** Die Zusage soll für Kunstwerke gelten, die am 1. März 2027 nach Tirol kommen. Darf sie noch am 29. Februar 2028
    gelten, und darf sie am 1. März 2028 noch gelten?
    **Antwort:** Höchstens bis zum 29. Februar 2028, und nur so lange, wie es für die Ausstellung erforderlich ist. Ob der 1. März
    2028 noch unter die Jahresgrenze fällt, ist offen, weil das Gesetz den Jahrestag der Einfuhr nicht ausdrücklich nennt (Tiroler
    Kulturförderungsgesetz 2010, § 14b Abs 4). -/
theorem frage_kf_tir_dauer :
    TirKulturFG.dauerInnerhalbEinesJahres ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩ = .ja ∧
    TirKulturFG.dauerInnerhalbEinesJahres ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .offen := by
  decide +kernel

/-- **Frage (Vorarlberg):** Sie leiten eine Ausstellung in Bregenz und möchten ein Werk aus Frankreich zeigen. Sie haben den Antrag gestellt, aber die
    schriftliche Erklärung mit Nachweisen, dass Ihnen keine Gründe Dritter gegen den Rückgabeanspruch bekannt sind, fehlt. Kann das Land trotzdem zusagen?
    **Antwort:** Nein, ohne diese Erklärung darf das Land nicht zusagen (Kulturförderungsgesetz Vorarlberg, § 12 Abs 1 lit c). -/
theorem frage_kf_vlbg_erklaerung :
    VlbgKulturFG.zusageMoeglich { VlbgKulturFG.beispielImmunitaet with erklaerungMitNachweisen := false } = .nein := by
  decide +kernel

/-- **Frage (Vorarlberg):** Ein Mitglied einer Kunstkommission (kein Vorsitz) war schon zwei Funktionsperioden dabei. Darf es noch einmal bestellt werden?
    **Antwort:** Nein, nach zwei Funktionsperioden darf ein solches Mitglied nicht mehr bestellt werden (Kulturförderungsgesetz
    Vorarlberg, § 8 Abs 5). -/
theorem frage_kf_vlbg_kommission :
    VlbgKulturFG.periodenStehenNichtEntgegen ⟨2026, 12, 30⟩ 0 2 = some false := by
  decide +kernel

/-- **Frage (Oberösterreich):** Das Land Oberösterreich plant ein öffentlich zugängliches Landesgebäude mit 6 Millionen Euro Bauaufwand.
    Muss ein Architektenwettbewerb stattfinden?
    **Antwort:** Ja, außer das Land sieht davon ab: Über 5,5 Millionen Euro ist ein Architektenwettbewerb Pflicht. Die Landesregierung kann im besonders begründeten
    Einzelfall davon absehen (Oö. Kulturförderungsgesetz, § 4a Abs 2). -/
theorem frage_kf_ooe_wettbewerb :
    OoeKulturFG.wettbewerbPflicht { OoeKulturFG.beispielHochbau with bauaufwandCent := 600000000 } ⟨2026, 12, 30⟩ = .ja := by
  decide +kernel

/-- **Frage (Oberösterreich):** Eine Gemeinde in Oberösterreich baut ein Gemeindezentrum für eine Million Euro und erhält eine halbe Million Euro an
    Landesbeiträgen und Bedarfszuweisungen. Muss sie Kunst am Bau einplanen?
    **Antwort:** Nein, genau die Hälfte reicht nicht; erst mehr als 50 % der Bausumme machen § 4a anwendbar (§ 4a Abs 4 Satz 2). -/
theorem frage_kf_ooe_gemeinde :
    OoeKulturFG.abs4Anwendbar (.gemeinde 50000000) 100000000 = false := by
  decide +kernel

/-- **Frage (Oberösterreich):** Ein Kulturverein in Linz hat eine Landesförderung als Darlehen beantragt und ist abgelehnt worden. Kann
    er die Ablehnung nach dem Oö. Kulturförderungsgesetz anfechten?
    **Antwort:** Nein, die Ablehnung einer solchen finanziellen Förderung ist nach diesem Gesetz nicht anfechtbar (§ 5
    Abs 7 und 8). Ob die Verfassung dennoch einen Rechtsbehelf gibt, ist nicht geprüft. -/
theorem frage_kf_ooe_ablehnung :
    OoeKulturFG.ablehnungImGesetzAnfechtbar .z11 ⟨2026, 12, 30⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.KulturFoerderung

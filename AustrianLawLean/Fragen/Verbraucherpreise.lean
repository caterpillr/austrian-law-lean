import AustrianLawLean.BPBG.Preisbindung
import AustrianLawLean.WZG.Barrierefreiheit

/-!
# Fragen: Buchpreise und Barrierefreiheit von Websites

Beispielfragen an `BPBG.Preisbindung` und `WZG.Barrierefreiheit`. Die Antworten gelten im Modell (Fassung am 29. Dezember 2026).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Verbraucherpreise

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BPBG
open AustrianLawLean.WZG

/-- **Frage:** Sie kaufen in Österreich ein neues Buch, dessen Mindestpreis 100 Euro ist. Die Buchhandlung verkauft es Ihnen für 94 Euro, ohne
    Lagerabverkauf. Darf sie das?
    **Antwort:** Nein, wenn keine Ausnahme greift. Der Preis darf höchstens 5 % unter dem Mindestpreis liegen (§ 7 Abs 1 BPBG), 94 Euro sind
    6 % darunter. Ausnahmen gibt es etwa für öffentliche Bibliotheken (bis 10 %), für Studierende mit Hörerschein (bis 20 %, wenn ein
    Hörerscheinpreis festgelegt ist) und für Mängelexemplare (§ 8 BPBG). -/
theorem frage_unterschreitung_94 :
    preisErlaubt ⟨2026, 9, 15⟩ true false true 10000 9400
      (beispielLager ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ false false .nein) = .verboten := by decide

/-- **Frage:** Dasselbe Buch kostet bei der Buchhandlung in Österreich 95 Euro. Ist das erlaubt?
    **Antwort:** Ja. 95 Euro sind genau 5 % unter 100 Euro; die Grenze des § 7 Abs 1 BPBG ist eingehalten. -/
theorem frage_unterschreitung_95 :
    preisErlaubt ⟨2026, 9, 15⟩ true false true 10000 9500
      (beispielLager ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ false false .nein) = .erlaubt := by decide

/-- **Frage:** Ein Buch ist seit mehr als 24 Monaten bekannt gemacht und seit mehr als sechs Monaten geliefert. Die Buchhandlung in Österreich verkauft es zu 80 Euro statt zum Mindestpreis von 100 Euro, aber der Lagerabverkauf wurde nicht angekündigt, und sie kann den Nachweis noch nicht führen.
    Darf sie das?
    **Antwort:** Nein. Die Ausnahme für Lagerware setzt die ausdrückliche Ankündigung als „Lagerabverkauf“ voraus (§ 7 Abs 3
    Satz 2 BPBG). Die Preisbindung gilt dann unverändert. -/
theorem frage_lagerabverkauf_ohne_ankuendigung :
    preisErlaubt ⟨2026, 9, 15⟩ true false true 10000 8000
      (beispielLager ⟨2024, 9, 14⟩ ⟨2026, 3, 14⟩ false false .offen) = .verboten := by decide

/-- **Frage:** Eine Buchhandlung in Österreich kündigt den Lagerabverkauf an, das Buch ist seit mehr als 24 Monaten bekannt gemacht und seit mehr als
    sechs Monaten geliefert. Der Nachweis ist noch nicht geprüft. Darf sie das Buch zu 80 Euro verkaufen?
    **Antwort:** Das ist offen, solange der Nachweis nach § 7 Abs 4 BPBG nicht geprüft ist. -/
theorem frage_lagerabverkauf_offen :
    preisErlaubt ⟨2026, 9, 15⟩ true false true 10000 8000
      (beispielLager ⟨2024, 9, 14⟩ ⟨2026, 3, 14⟩ true false .offen) = .offen := by decide

/-- **Frage:** Dürfen jedermann zugängliche öffentliche Bibliotheken in Österreich ein Buch mit Mindestpreis 100 Euro um bis zu 10 % billiger bekommen?
    **Antwort:** Ja. Der Verkauf an öffentliche und Schulbibliotheken ist bis zu 10 % unter dem Mindestpreis zulässig (§ 8 Abs 1
    Z 1 BPBG). Bei 89,99 Euro ist die Grenze überschritten. -/
theorem frage_bibliothek :
    bibliothekZulaessig 10000 9000 = true ∧ bibliothekZulaessig 10000 8999 = false := by decide

/-- **Frage:** Muss eine Website des Bundes in Österreich, die im Oktober 2019 neu veröffentlicht wurde, barrierefrei sein?
    **Antwort:** Ja. Für Websites, die beim Inkrafttreten noch nicht veröffentlicht waren, gelten die Anforderungen ab dem
    23. September 2019 (§ 10 Z 1 WZG); nach den Angaben greift keine Ausnahme des § 2 Abs 3 (Karten, Inhalte Dritter, Kulturerbe, Schulen und unverhältnismäßige Belastung sind verneint). -/
theorem frage_website_neu :
    (beispielInhalt ⟨2019, 10, 1⟩ ⟨2019, 10, 1⟩).pflicht ⟨2026, 12, 29⟩ = .ja := by decide

/-- **Frage:** Muss das Archiv einer österreichischen Behörde barrierefrei sein, dessen Dateien zuletzt vor dem 23. September 2019 geändert wurden und
    die für laufende Verfahren nicht gebraucht werden?
    **Antwort:** Nein. Solche Archive sind ausgenommen (§ 2 Abs 3 lit i WZG). -/
theorem frage_archiv :
    (({ beispielInhalt ⟨2019, 1, 1⟩ ⟨2019, 9, 1⟩ with archiv := true })).pflicht ⟨2026, 12, 29⟩ = .nein := by decide

/-- **Frage:** Ein Bürger in Österreich schreibt einer Stelle des Bundes am 29. Dezember 2026 wegen eines Barrierefreiheitsmangels. Bis wann muss die
    Stelle antworten?
    **Antwort:** Binnen zwei Monaten (§ 4 Abs 3 WZG), also bis 28. Februar 2027. Ob der Tag, weil er ein Sonntag ist, auf den 1. März
    rückt, regelt das Gesetz nicht; das ist offen. Eine Antwort am 28. Februar 2027 ist rechtzeitig. -/
theorem frage_antwortfrist :
    antwortInFrist ⟨2026, 12, 29⟩ ⟨2027, 2, 28⟩ = .ja ∧ antwortInFrist ⟨2026, 12, 29⟩ ⟨2027, 3, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.Fragen.Verbraucherpreise

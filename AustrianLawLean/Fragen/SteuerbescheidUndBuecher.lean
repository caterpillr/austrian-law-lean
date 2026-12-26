import AustrianLawLean.BAO.Anbringen83a
import AustrianLawLean.BAO.Bescheid91
import AustrianLawLean.BAO.Zustellung97
import AustrianLawLean.BAO.Strafen111
import AustrianLawLean.BAO.Pflichten120

/-!
# Fragen: Steuerbescheid und Bücher

Beispielfragen zum Verfahren vor der Abgabenbehörde: Bescheid, Zustellung in FinanzOnline, Mängelbehebung, Zwangsstrafe und
Buchführung (§§ 83a bis 128 BAO). Die Antworten gelten im Modell.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SteuerbescheidUndBuecher

open AustrianLawLean
open AustrianLawLean.AVG.Fristen (tagNr kalender2026)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Auf meinem Steuerbescheid fehlt die Rechtsmittelbelehrung. Ist er trotzdem ein Bescheid?
    **Antwort:** Ja, er bleibt ein Bescheid. Die Frist für die Beschwerde beginnt aber nicht zu laufen. -/
theorem frage_ohne_rechtsmittelbelehrung :
    BAO.Bescheid91.mindestanforderungenErfuellt { BAO.Bescheid91.musterBescheid with belehrung := none } = true ∧
    BAO.Bescheid91.fristLaeuftNicht .keine = true := by decide

/-- **Frage:** Der Bescheid liegt seit dem 4. Dezember 2026 in meiner Databox, ich habe ihn noch nicht geöffnet. Gilt er als zugestellt?
    **Antwort:** Ja, er gilt am 4. Dezember als zugestellt, ob Sie ihn gelesen haben oder nicht. Waren Sie verreist und konnten
    deshalb nicht rechtzeitig davon erfahren, wirkt die Zustellung erst am Tag nach Ihrer Rückkehr. -/
theorem frage_databox :
    BAO.Zustellung97.zustellTag (tagNr 2026 12 4) none = tagNr 2026 12 4 ∧
    BAO.Zustellung97.zustellTag (tagNr 2026 12 4) (some (tagNr 2026 12 14)) = tagNr 2026 12 15 := by decide +kernel

/-- **Frage:** Ich muss Umsatzsteuererklärungen abgeben. Kann ich auf die Zustellung in FinanzOnline verzichten?
    **Antwort:** Nein, bis Ende 2026 nicht. Ab 2027 geht es nur, wenn Sie ausschließlich deshalb erklären müssen, weil die
    Steuerschuld auf Sie übergegangen ist oder wegen besonderer Regeln zu Rechnungen. -/
theorem frage_verzicht_zustellung :
    BAO.Zustellung97.verzichtMoeglich .bis2026 .sonstige = false ∧ BAO.Zustellung97.verzichtMoeglich .bis2026 .nurSteuerschuldUebergang = false ∧
    BAO.Zustellung97.verzichtMoeglich .ab2027 .sonstige = false ∧ BAO.Zustellung97.verzichtMoeglich .ab2027 .nurSteuerschuldUebergang = true ∧
    BAO.Zustellung97.verzichtMoeglich .ab2027 .nurP11Abs12oder14 = true := by decide

/-- **Frage:** Ich habe einen Mängelbehebungsauftrag mit zwei Wochen Frist bekommen (zugestellt am 4. Dezember 2026) und mich nicht
    gerührt. Gilt mein Anbringen jetzt als zurückgenommen?
    **Antwort:** Ja, nach dem 18. Dezember, wenn der Auftrag auf diese Folge hingewiesen hat und die Frist angemessen war. Am 18.
    selbst läuft die Frist noch. -/
theorem frage_maengelbehebung :
    let a : BAO.Anbringen83a.Auftrag := ⟨⟨2026, 12, 4⟩, .wochen 2, true, .ja⟩
    BAO.Anbringen83a.stand kalender2026 (some a) none (tagNr 2026 12 18) = .laeuft ∧
    BAO.Anbringen83a.stand kalender2026 (some a) none (tagNr 2026 12 19) = .zurueckgenommen := by decide +kernel

/-- **Frage:** Kann das Finanzamt ohne vorherige Androhung eine Zwangsstrafe festsetzen?
    **Antwort:** Nein. Vorher muss es Sie mit angemessener Frist auffordern und die Strafe androhen, in der Regel schriftlich.
    Liefern Sie rechtzeitig, gibt es keine Strafe. Eine einzelne Strafe beträgt höchstens 5 000 Euro. -/
theorem frage_zwangsstrafe (euro : Nat) :
    BAO.Strafen111.darfFestsetzen ⟨.keine, .ja, true, false⟩ euro BAO.Strafen111.musterLage = .nein ∧
    BAO.Strafen111.darfFestsetzen BAO.Strafen111.musterAufforderung euro
      { BAO.Strafen111.musterLage with nachFristNichtErbracht := false } = .nein ∧
    BAO.Strafen111.darfFestsetzen BAO.Strafen111.musterAufforderung 5001 BAO.Strafen111.musterLage = .nein ∧
    BAO.Strafen111.darfFestsetzen { BAO.Strafen111.musterAufforderung with schriftlich := false } 500 BAO.Strafen111.musterLage = .nein :=
  ⟨BAO.Strafen111.bao_zwangsstrafe_nur_nach_androhung _ euro _ rfl,
    BAO.Strafen111.bao_zwangsstrafe_nur_bei_ausstehender_leistung _ euro _ rfl, BAO.Strafen111.bao_zwangsstrafe_grenze.2,
    by decide⟩

/-- **Frage:** Mein Bescheid nennt eine kürzere Rechtsmittelfrist als das Gesetz. Ist meine Beschwerde nach der genannten Frist noch
    rechtzeitig?
    **Antwort:** Ja, wenn Sie innerhalb der gesetzlichen Frist bleiben. Es zählt die gesetzliche Frist oder die längere angegebene. -/
theorem frage_falsche_frist :
    BAO.Bescheid91.rechtzeitigBeiFalscherFrist (tagNr 2026 12 30) (tagNr 2026 12 18) ⟨tagNr 2026 12 30, some (tagNr 2027 1 4)⟩
      = .rechtzeitig := by decide +kernel

/-- **Frage:** Ich bin Händlerin und mache nur eine Einnahmen-Ausgaben-Rechnung. Brauche ich ein Wareneingangsbuch?
    **Antwort:** Ja, wenn Sie gewerblich tätig sind und keine gesetzlich vorgeschriebenen gleichwertigen Aufzeichnungen führen. Wer
    Bücher führen muss oder sie freiwillig mit Jahresabschluss führt, braucht keines. -/
theorem frage_wareneingangsbuch :
    BAO.Pflichten120.wareneingangsbuchPflicht true false false false = true ∧
    BAO.Pflichten120.wareneingangsbuchPflicht true true false false = false ∧
    BAO.Pflichten120.wareneingangsbuchPflicht true false true false = false := by decide

/-- **Frage:** Mein Hofumsatz lag 2024 und 2025 über 700 000 Euro. Muss ich schon 2026 für die Steuer Bücher führen?
    **Antwort:** Nein, aus 2024 und 2025 folgt die Pflicht erst ab 1. Jänner 2027. Waren Sie auch 2023 über der Grenze, müssen Sie
    schon 2026 Bücher führen. -/
theorem frage_buchfuehrungsgrenze_hof :
    let zwei := fun j : Nat => if j == 2024 || j == 2025 then 70000001 else 0
    let drei := fun j : Nat => if j == 2023 || j == 2024 || j == 2025 then 70000001 else 0
    BAO.Pflichten120.pflicht zwei 2026 = some false ∧ BAO.Pflichten120.pflicht zwei 2027 = some true ∧
    BAO.Pflichten120.pflicht drei 2026 = some true := by decide

end AustrianLawLean.Fragen.SteuerbescheidUndBuecher

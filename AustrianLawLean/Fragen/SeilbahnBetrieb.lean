import AustrianLawLean.SeilbG.Anlage
import AustrianLawLean.SeilbG.Genehmigung
import AustrianLawLean.SeilbG.Betrieb
import AustrianLawLean.SeilbG.Strafen

/-!
# Fragen: Seilbahnen und Schlepplifte (Bau, Betrieb, Strafen)

Beispielfragen an die Module `SeilbG/Anlage`, `SeilbG/Genehmigung`, `SeilbG/Betrieb` und `SeilbG/Strafen`. Die Antworten gelten
im Modell (siehe Dateikopf der Module) nach dem SeilbG 2003 in der Fassung vom 22. Dezember 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SeilbahnBetrieb

open AustrianLawLean.SeilbG

/-- **Frage:** Braucht ein Schlepplift eine Konzession? **Antwort:** Nein, eine Genehmigung nach § 110: Schlepplifte sind immer
nicht öffentliche Seilbahnen (§§ 6 Abs 1, 16 Abs 1 SeilbG). -/
theorem frage_schlepplift_konzession : Anlage.zulassung .schlepplift .allgemein = .genehmigung := by decide

/-- **Frage:** Für eine neue öffentliche Sesselbahn: Ist nach dem Gesetz der Landeshauptmann für die Baugenehmigung zuständig?
**Antwort:** Nein, der Bundesminister (er kann den Landeshauptmann ermächtigen, § 14 Abs 4); der Landeshauptmann erteilt die
Betriebsbewilligung (§§ 13 Abs 1 Z 3, 14 Abs 1 Z 2 SeilbG). -/
theorem frage_sesselbahn_baugenehmigung :
    Anlage.behoerde .sesselbahn .allgemein .baugenehmigung = .bundesminister ∧
    Anlage.behoerde .sesselbahn .allgemein .betriebsbewilligung = .landeshauptmann := by decide

/-- **Frage:** Sie wollen in Österreich zehn Meter neben dem Seil eine Hütte bauen; der Seilbahnbetreiber ist einverstanden und hat die
Sicherheit bestätigt. Brauchen Sie eine Ausnahmebewilligung vom Bauverbot? **Antwort:** Nein (§ 54 Satz 2 SeilbG). Ob eine Bewilligung im
Gefährdungsbereich (§ 56 Abs 1) oder nach dem Baurecht des Landes nötig ist, ist damit nicht beantwortet. -/
theorem frage_bauen_neben_seil :
    Genehmigung.bauverbot 1000 true true false = .ohneBewilligungZulaessig := by decide

/-- **Frage:** Reicht es, wenn der Betreiber nur zustimmt, aber nichts bestätigt? **Antwort:** Nein, dann ist das Bauen im
Bauverbotsbereich ohne Ausnahmebewilligung verboten (§§ 53, 54 SeilbG). -/
theorem frage_bauen_nur_zustimmung : Genehmigung.bauverbot 1000 true false false = .verboten := by decide

/-- **Frage:** Sie haben in Österreich im Bauverbotsbereich einer Seilbahn gebaut. Kann die Strafe höher als
3 000 Euro sein? **Antwort:** Nein, nach § 113 Abs 1 SeilbG nicht; wie hoch sie im Einzelfall ist, sagt das Modell nicht.
Strafen nach anderen Gesetzen sind nicht geprüft. -/
theorem frage_strafe_anrainer :
    Strafen.strafrahmen .anrainerOderFahrgast ⟨2030, 3, 1⟩ = .bisCent 300000 := by decide +kernel

/-- **Frage:** Die wiederkehrende Überprüfung war am 1. Juni 2029 fällig, der Bericht kommt am 1. Oktober 2029. Muss die Behörde den Betrieb
einstellen? **Antwort:** Nein: Die Frist darf bis zu einem halben Jahr überschritten werden (§ 3 Abs 7 SeilbÜV 2013); die
nächste Frist bleibt unverändert. -/
theorem frage_ueberpruefung_spaet :
    Betrieb.pruefstand ⟨2029, 6, 1⟩ ⟨2029, 10, 1⟩ none none = .imHalbenJahr := by decide +kernel

/-- **Frage:** Muss der Betreiber einen Unfall auf einer Sesselbahn der Sicherheitsuntersuchungsstelle des Bundes melden?
**Antwort:** Nein, nicht nach § 104 Abs 2 SeilbG: Er nennt nur Standseil-, Pendel-, Kabinen- und Kombibahnen. Andere
Meldepflichten sind nicht geprüft. -/
theorem frage_unfall_sesselbahn : Betrieb.unfallmeldepflicht .sesselbahn = false := by decide

/-- **Frage:** Braucht ein Schlepplift einen Betriebsleiter-Stellvertreter? **Antwort:** Nein, bei nicht öffentlichen
Seilbahnen reicht der Betriebsleiter (§ 81 Abs 1 SeilbG). -/
theorem frage_stellvertreter : Betrieb.mindestbestellungen .schlepplift .allgemein = 1 := by decide

/-- **Frage:** Ihr Schlepplift in Österreich ist seit der Genehmigung am 1. Juni 2030 nie in Betrieb gegangen. Gilt die
Genehmigung am 5. Juni 2035 noch? **Antwort:** Nein, sie ist nach fünf Jahren erloschen (§ 110 Abs 2 SeilbG). -/
theorem frage_genehmigung_erloschen :
    Betrieb.erloschenOhneBetrieb ⟨2030, 6, 1⟩ none ⟨2035, 6, 5⟩ = .ja := by decide +kernel

/-- **Frage:** Sie haben 2017 in Österreich eine Seilbahn ohne Betriebsbewilligung betrieben. Gilt für Sie schon der Strafrahmen bis
20 000 Euro? **Antwort:** Nein,
damals reichte er bis 10 000 Euro (§ 114 in der Fassung vor BGBl. I Nr. 79/2018). Die Verjährung
(§ 31 VStG) ist nicht geprüft. -/
theorem frage_strafe_alt : Strafen.strafrahmen .ohneBewilligung ⟨2017, 3, 1⟩ = .bisCent 1000000 := by decide +kernel

end AustrianLawLean.Fragen.SeilbahnBetrieb

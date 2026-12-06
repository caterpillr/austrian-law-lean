import AustrianLawLean.KFG.Zulassungsbesitzer
import AustrianLawLean.KFG.Lenkerauskunft
import AustrianLawLean.KFG.Zulassung
import AustrianLawLean.KFG.Strafen

/-!
# Fragen: Zulassungsbesitzer und Lenkerauskunft

Beispielfragen an die Module von AP 90. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Zulassung

/-! ## Lenkerauskunft nach dem Radarfoto -/

open KFG.Lenkerauskunft AVG.Fristen in
/-- **Frage:** Die Behörde hat mir am Dienstag, 1. Dezember 2026, schriftlich zugestellt, wer mein Auto
    gelenkt hat. Ich gebe meine Antwort am Dienstag, 15. Dezember, zur Post; sie kommt am 17. Dezember
    bei der Behörde an. Bin ich rechtzeitig?
    **Antwort:** Ja, die zwei Wochen enden am 15. Dezember, und bei der Post zählt nach dem Verstärkten
    Senat des VwGH das Datum der Postaufgabe, nicht das Einlangen (§ 103 Abs 2 KFG; VwGH 93/03/0156).
    Gegeben am 16. Dezember wäre es zu spät, und verliert die Post den Brief, ist nichts erteilt. -/
theorem frage_lenkerauskunft_postaufgabe :
    beurteile kalender2026 { schriftlich := true, zugestellt := tagNr 2026 12 1 }
      (some { einlangen := tagNr 2026 12 17, postaufgabe := some (tagNr 2026 12 15),
              inhalt := .lenkerBenannt true true }) false false = .erfuellt ∧
    beurteile kalender2026 { schriftlich := true, zugestellt := tagNr 2026 12 1 }
      (some { einlangen := tagNr 2026 12 17, postaufgabe := some (tagNr 2026 12 16),
              inhalt := .lenkerBenannt true true }) false false = .zuSpaet ∧
    beurteile kalender2026 { schriftlich := true, zugestellt := tagNr 2026 12 1 } none false false
      = .nichtErteilt := by
  decide

open KFG.Lenkerauskunft AVG.Fristen in
/-- **Frage:** Mein Auto wurde geblitzt, ich weiß nicht, wer gefahren ist. Genügt es, der Behörde
    rechtzeitig „weiß ich nicht“ zu schreiben? Und wenn ich es niemandem geliehen hatte?
    **Antwort:** Nein, „weiß ich nicht“ erfüllt die Auskunftspflicht nicht; man muss den Lenker mit Namen
    und Anschrift nennen oder die Person benennen, die Auskunft geben kann. Die Angabe, das Auto
    niemandem überlassen zu haben, genügt dagegen (§ 103 Abs 2 KFG; VwGH Ra 2024/16/0005). -/
theorem frage_lenkerauskunft_weiss_nicht :
    beurteile kalender2026 { schriftlich := true, zugestellt := tagNr 2026 12 1 }
      (some { einlangen := tagNr 2026 12 10, inhalt := .keineAngabe }) false false
      = .inhaltUnzureichend ∧
    beurteile kalender2026 { schriftlich := true, zugestellt := tagNr 2026 12 1 }
      (some { einlangen := tagNr 2026 12 10, inhalt := .niemandemUeberlassen }) false false
      = .erfuellt ∧
    beurteile kalender2026 { schriftlich := true, zugestellt := tagNr 2026 12 1 }
      (some { einlangen := tagNr 2026 12 10, inhalt := .andereAuskunftspflichtigeBenannt true })
      false false = .erfuellt := by
  decide

/-! ## Fahrzeug leihen, verkaufen, vermieten -/

open KFG.Zulassungsbesitzer in
/-- **Frage:** Darf ich mein Auto meinem Freund leihen, der keinen Führerschein hat? Und wenn er einen hat,
    gegen ihn aber ein Lenkverbot nach § 99d StVO gilt?
    **Antwort:** Nein, in beiden Fällen nicht: Der Zulassungsbesitzer darf das Lenken nur Personen
    überlassen, die die erforderliche Lenkberechtigung haben und für die kein Lenkverbot gilt
    (§ 103 Abs 1 Z 3 lit a KFG). Mit gültiger Lenkberechtigung und ohne Lenkverbot ginge es. -/
theorem frage_auto_leihen :
    ueberlassenErlaubt .mitLenkberechtigung {} = false ∧
    ueberlassenErlaubt .mitLenkberechtigung { lenkberechtigung := true, lenkverbot := true } = false ∧
    ueberlassenErlaubt .mitLenkberechtigung { lenkberechtigung := true } = true := by
  decide

open KFG.Zulassung in
/-- **Frage:** Ich habe mein Auto verkauft, der Käufer meldet es aber nicht an. Muss ich es abmelden?
    Und ich habe mein Auto nur an eine Bekannte vermietet, die es auf sich zulassen möchte: muss ich es
    abmelden?
    **Antwort:** Ja, wer nicht mehr der rechtmäßige Besitzer ist, muss das Fahrzeug abmelden
    (§ 43 Abs 4 lit c KFG). Wer es nur in Bestand gegeben hat und keine Zustimmungserklärung zu einer
    Zulassung durch den Bestandnehmer abgegeben hat, muss nicht; gibt er die Zustimmung, muss er. -/
theorem frage_abmelden :
    abmeldepflichtig { nichtMehrBesitzer := true } = true ∧
    abmeldepflichtig { nichtMehrBesitzer := true, inBestandGegeben := true } = false ∧
    abmeldepflichtig { nichtMehrBesitzer := true, inBestandGegeben := true,
                       zustimmungZurZulassungDesBestandnehmers := true } = true := by
  decide

/-! ## Handy am Steuer -/

open KFG.Strafen in
/-- **Frage:** Ein Polizist hält mich an, weil ich ohne Freisprecheinrichtung telefoniert habe. Was kostet
    das? Und wenn ich auf einem Radarfoto mit dem Handy am Ohr zu sehen bin?
    **Antwort:** Bei der Anhaltung 100 Euro mit Organstrafverfügung; verweigere ich die Zahlung, setzt
    die Behörde eine Geldstrafe bis 140 Euro fest. Beim Foto aus bildgebender Verkehrsüberwachung gibt
    es keine Organstrafverfügung, sondern eine Strafe der Behörde bis 140 Euro (§ 134 Abs 3c KFG). -/
theorem frage_handy :
    strafe .mobiltelefon .anhaltung false = .organstrafverfuegung 100 ∧
    strafe .mobiltelefon .anhaltung true = .geldstrafeBis 140 ∧
    strafe .mobiltelefon .bildgebend false = .geldstrafeBis 140 := by
  decide

end AustrianLawLean.Fragen.Zulassung

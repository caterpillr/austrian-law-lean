import AustrianLawLean.DLSG.Geltungsbereich
import AustrianLawLean.DLSG.Scheck
import AustrianLawLean.DLSG.Pflichten

/-!
# Fragen: Dienstleistungsscheck

Beispielfragen an die Module `DLSG/Geltungsbereich.lean`, `DLSG/Scheck.lean` und `DLSG/Pflichten.lean`. Die Antworten
gelten im Modell (siehe Dateikopf der Module, besonders die Lesarten zu Monatsfrist, Rundung und „erstmalig“). Ob eine
Tätigkeit „einfach“ und „haushaltstypisch“ ist, entscheidet im Einzelfall die Behörde oder das Gericht. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.Dienstleistungsscheck

/-! ## Entgeltgrenze und Preis -/

open DLSG.Geltungsbereich in
/-- **Frage:** Meine Reinigungskraft bekommt von mir für den Mai 500 Euro Stundenlohn, dazu 60 Euro Urlaubsabgeltung und 50 Euro
    anteilige Sonderzahlungen. Ist sie damit über der Entgeltgrenze von 551,10 Euro und darf ich nicht mehr mit
    Dienstleistungsscheck zahlen? **Antwort:** Nein. Urlaubsersatzleistungen und aliquote Sonderzahlungen zählen für die
    Entgeltgrenze nicht (§ 1 Abs 4 Satz 3 DLSG); es zählen nur die 500 Euro. Der Scheck selbst lautet auf 610 Euro. -/
theorem frage_zuschlaege_zaehlen_nicht :
    innerhalbGrenze ASVG.Pflichtversicherung.grenze2026 [⟨50000, 6000, 5000⟩] = true ∧
      Scheckentgelt.wert ⟨50000, 6000, 5000⟩ = 61000 := by
  decide

open DLSG.Geltungsbereich in
/-- **Frage:** Ich beschäftige dieselbe Haushaltshilfe im selben Monat an zwei Einsatzwochen mit je 300 Euro Lohn. Bleibe ich unter
    der Entgeltgrenze? **Antwort:** Nein. Die Entgeltgrenze gilt für sämtliche Entgelte eines Arbeitnehmers beim selben
    Arbeitgeber in einem Kalendermonat (§ 1 Abs 4 Satz 2 DLSG): 600 Euro liegen über 551,10 Euro, 300 Euro allein darunter. -/
theorem frage_zwei_einsaetze :
    innerhalbGrenze ASVG.Pflichtversicherung.grenze2026 [⟨30000, 0, 0⟩, ⟨30000, 0, 0⟩] = false ∧
      innerhalbGrenze ASVG.Pflichtversicherung.grenze2026 [⟨30000, 0, 0⟩] = true := by
  decide

open DLSG.Scheck in
/-- **Frage:** Wie viel kostet mich ein Dienstleistungsscheck über 100 Euro Entgelt? **Antwort:** 102 Euro. Zum Entgelt kommen 2 vH
    (§ 4 Abs 3 DLSG): 1,10 Euro Unfallversicherungsbeitrag und 0,90 Euro Verwaltungskostenanteil, den der Dienstgeber trägt. -/
theorem frage_preis_hundert_euro :
    preis 10000 = 10200 ∧ uvAnteil ASVG.Beitragsgrundlage.uv 10000 = 110 ∧
      verwaltungskostenanteil ASVG.Beitragsgrundlage.uv 10000 = 90 := by
  decide

/-! ## Einsatz und Befristung -/

open DLSG.Geltungsbereich in
/-- **Frage:** Eine Gartenhilfe soll bei mir vom 5. Mai bis zum 6. Juni 2026 aushelfen. Ist das noch ein „längstens einen Monat
    befristetes“ Arbeitsverhältnis? **Antwort:** Nein. Ein Monat ab dem 5. Mai reicht im Modell bis zum 5. Juni (am 5. Juni
    selbst ist die Frage offen: Zählung des Beginntages), der 6. Juni liegt darüber. Die Lesart zur Monatsfrist ist im
    Dateikopf von `DLSG/Geltungsbereich.lean` genannt. -/
theorem frage_ueber_einen_monat :
    hoechstensEinMonat ⟨2026, 5, 5⟩ ⟨2026, 6, 6⟩ = .nein ∧
      hoechstensEinMonat ⟨2026, 5, 5⟩ ⟨2026, 6, 4⟩ = .ja := by
  decide

open DLSG.Geltungsbereich in
/-- **Frage:** Ich lasse mit dem Dienstleistungsscheck den Hausanbau außen verputzen. Ist das ein Fall für das Gesetz?
    **Antwort:** Nein. Bauarbeiten an der Außenseite eines Hauses sind nach dem VwGH keine einfachen haushaltstypischen
    Dienstleistungen (Ro 2018/09/0007); der Einsatz fällt nicht unter das Gesetz, auch wenn alles andere passt. -/
theorem frage_hausanbau_verputzen :
    erfasst ASVG.Pflichtversicherung.grenze2026 { musterEinsatz with haushaltstypisch := .nein } = .nein := by
  decide

/-! ## Pflichten und Strafen -/

open DLSG.Pflichten in
/-- **Frage:** Meine Haushaltshilfe hat im März 2026 Schecks erhalten. Bis wann muss sie sie der Österreichischen Gesundheitskasse
    schicken? **Antwort:** Bis zum 30. April 2026, dem Ablauf des nächsten Kalendermonats (§ 3 Abs 2 DLSG). Am 1. Mai 2026 wäre es
    zu spät. -/
theorem frage_frist_schecks :
    uebermittlungsfrist ⟨2026, 3, 15⟩ = ⟨2026, 4, 30⟩ ∧ rechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 5, 1⟩ = false := by
  decide

open DLSG.Pflichten in
/-- **Frage:** Ich habe zum ersten Mal eine Haushaltshilfe ohne Arbeitsberechtigung mit Dienstleistungsscheck beschäftigt. Droht mir
    eine Geldstrafe? **Antwort:** Nein. Bei erstmaliger Übertretung wird der Arbeitgeber ermahnt und von einer Strafe abgesehen;
    erst jede weitere Übertretung kostet bis zu 200 Euro (§ 10 DLSG). Voraussetzung ist, dass die übrigen Merkmale des
    Gesetzes vorliegen (hier angenommen). -/
theorem frage_erstmalig_ermahnung :
    folge false .ja 0 = .ermahnung ∧ folge false .ja 1 = .geldstrafeBis 20000 := by
  decide

end AustrianLawLean.Fragen.Dienstleistungsscheck

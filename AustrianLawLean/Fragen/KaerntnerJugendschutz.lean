import AustrianLawLean.KJSG.Allaussagen

/-!
# Fragen: Kärntner Jugendschutzgesetz (K-JSG)

Beispielfragen an das Modul `KJSG.Allaussagen`. Die Antworten gelten im Modell (Querschnitt, Fassung
3. Dezember 2026). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KaerntnerJugendschutz

open KJSG Grundlagen

/-- **Frage:** Ich bin 16 und trinke zu Hause in Kärnten ein Bier. Ist das nach § 12 Abs 1 K-JSG verboten?
**Antwort:** Nein nach § 12 Abs 1 (nach Abs 2 Satz 2 je nach Promillewert doch verboten): Dort ist Alkohol nur bis zum vollendeten 16. Lebensjahr verboten (für jedes Alter
genau unter 16), und § 12 nennt keinen Ort. Aber Abs 2 Satz 2 begrenzt den Konsum für Jugendliche ab 16 auf weniger als
0,5 Promille: bei 0,5 Promille ist das Bier verboten, bei 0,4 nicht. Annahmen: Bier ohne gebrannten Alkohol; Blutalkohol in
Zehntelpromille (die Atemluftgrenze von 0,25 mg/l gilt alternativ und ist nicht modelliert). `stoffVerboten` allein zeigt die Promillegrenze nicht. -/
theorem frage_bier_mit_16 :
    stoffVerboten 16 .bierWein .konsumieren Ort.privat false = false ∧
    bierWeinKonsumMitPromilleErlaubt 16 4 = true ∧ bierWeinKonsumMitPromilleErlaubt 16 5 = false :=
  by decide

/-- **Frage:** Ich bin 17. Darf mir in Kärnten jemand einen Schnaps verkaufen oder schenken?
**Antwort:** Nein. Spirituosen (Getränke mit gebranntem Alkohol über 0,5 Vol.-%) sind bis zum vollendeten 18. Lebensjahr verboten (für jedes Alter 0 bis 17, § 12 Abs 2 Satz 1; für Unter-16-Jährige schon nach Abs 1) und
das Abgabeverbot (§ 12 Abs 5) folgt dem Konsumverbot ohne Heilzweck im Modell. Annahme: Getränk mit gebranntem Alkohol (mehr als 0,5 Vol.-%); Abgabe an den Jungen, kein Fall einer ärztlichen Anordnung. -/
theorem frage_schnaps_mit_17 :
    abgabeVerboten 17 .spirituose Ort.privat = true ∧ abgabeVerboten 18 .spirituose Ort.privat = false :=
  by decide

/-- **Frage:** Mein Kind ist 13 und trifft sich mit Freunden auf der Straße. Ist der Aufenthalt um 22:59 Uhr allein in Ordnung,
um 23:01 Uhr?
**Antwort:** Um 22:59 Uhr Ja, um 23:01 Uhr Nein (§ 8 Abs 1 lit a K-JSG: Verbot für Kinder „von 23.00 Uhr bis 5.00 Uhr“). Für
23:00 Uhr selbst lässt das Modell den Aufenthalt zu; das ist eine Lesart (beide Grenzen eingeschlossen), der Wortlaut
„von 23.00 Uhr“ spricht eher für ein Verbot. Annahmen: allgemein zugänglicher Ort, keine Aufsichtsperson, kein triftiger Grund. -/
theorem frage_kind_23_uhr :
    erlaubteZeit 13 (Uhrzeit.um 22 59) = true ∧ erlaubteZeit 13 (Uhrzeit.um 23 1) = false := by
  decide

/-- **Frage:** Mein 16-jähriger Sohn kommt um 3 Uhr nachts allein heim. Gibt es in Kärnten noch eine Ausgehzeit?
**Antwort:** Nein, ab dem vollendeten 16. Lebensjahr nicht mehr (§ 8 Abs 1 lit b: nur bis zum vollendeten 16.; Abs 3 bis 5 sind nicht modelliert). Das gilt für jeden
Aufenthalt; ein 15-Jähriger darf um 3 Uhr nur mit Aufsichtsperson (oder triftigem Grund an einem allgemein zugänglichen Ort); die Ausnahme minderjähriger Aufsichtspersonen nach § 4 Abs 2 prüft `aufenthaltErlaubt` nicht. -/
theorem frage_ausgehzeit_16 :
    (∀ x : Aufenthalt, 16 ≤ x.alter → aufenthaltErlaubt x = true) ∧
    erlaubteZeit 15 (Uhrzeit.um 3 0) = false :=
  ⟨fun x h => ab_16_keine_ausgehzeit x h, by decide⟩

end AustrianLawLean.Fragen.KaerntnerJugendschutz

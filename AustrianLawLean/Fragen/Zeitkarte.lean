import AustrianLawLean.EisbBFG.ZeitkarteAllaussagen

/-!
# Fragen: Entschädigung für Zeitfahrkarten (§§ 4, 5 EisbBFG)

Beispielfragen an das Modul `EisbBFG.ZeitkarteAllaussagen`. Die Antworten gelten im Modell (Fassung 10. Dezember 2026, siehe Dateikopf von
`EisbBFG.Entschaedigung`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Zeitkarte

open EisbBFG.Entschaedigung

/-- **Frage:** Ich habe eine Jahreskarte, und meine Bahn war in einem Monat nicht pünktlich genug. Der Zehntelanteil des auf den Monat entfallenden Bahnanteils beträgt
nur 25 Cent. Bekomme ich dann 50 Cent?
**Antwort:** Nein. Im Modell (§ 4 Abs 1 Z 5 EisbBFG: „Beträge von 1 bis 25 Cent … abgerundet“) ergibt 25 Cent null und erst 26 Cent 50 Cent; das gilt für jeden Betrag
(`runde50Cent_null_gdw`). Annahmen: Karte im Anwendungsbereich nach § 3, der Zehntelanteil ist der Betrag nach Abs 1 Z 5; ob das Unternehmen im Vorhinein
höhere Beträge bekanntgegeben hat, ist nicht modelliert. -/
theorem frage_25_cent :
    runde50Cent 25 = 0 ∧ runde50Cent 26 = 50 ∧ (∀ c : Nat, runde50Cent c = 0 ↔ c ≤ 25) :=
  ⟨by decide, by decide, runde50Cent_null_gdw⟩

/-- **Frage:** Ich habe eine Fünfmonatskarte, bekomme ich die Entschädigung automatisch am Ende?
**Antwort:** Nein, gesetzlich nicht vorgesehen. Im Modell wird genau ab sechs Monaten Laufzeit unaufgefordert ausgezahlt (§ 4 Abs 5 EisbBFG); bis fünf Monate ist die Entschädigung nach Ende der
Geltungsdauer geltend zu machen (§ 5 EisbBFG „kann … geltend gemacht werden“, sinngemäß mit der Jahresfrist des § 4 Abs 4). Ob ein Unternehmen freiwillig automatisch zahlt, regelt das Gesetz nicht. Annahmen: die Karte fällt unter § 3 EisbBFG, der Pünktlichkeitsgrad wurde in mindestens einem Monat verfehlt. -/
theorem frage_fuenf_monate :
    (zeitkartenEntschaedigungNach .gesamtbetragProKarte ⟨5, 15000, 2, true⟩ true).1 = false ∧
    (zeitkartenEntschaedigungNach .gesamtbetragProKarte ⟨6, 18000, 2, true⟩ true).1 = true ∧
    (∀ (l : BagatellLesart) (z : Zeitkarte) (b : Bool),
      (zeitkartenEntschaedigungNach l z b).1 = true ↔ 6 ≤ z.laufzeitMonate) :=
  ⟨by decide, by decide, unaufgefordert_gdw_ab_sechs_monate⟩

/-- **Frage:** Bei meiner Fünfmonatskarte (150 Euro) habe ich in zwei Monaten je 3 Euro Entschädigung zugute, zusammen 6 Euro. Gilt die Grenze von vier Euro
je Monat oder für die Summe?
**Antwort:** Offen: § 5 Satz 3 EisbBFG verweist auf § 9 Abs 3 Satz 2 („unter vier Euro pro Person“), und das Gesetz sagt nicht, worauf sich die Grenze bei einer Zeitkarte
bezieht. Je Einzelmonat wären es 0 Euro, bezogen auf die Summe 6 Euro; die Einzelmonats-Lesart zahlt nie mehr als die Summen-Lesart (`einzelmonat_nie_mehr_als_gesamtbetrag`).
Annahmen: Das Unternehmen wendet die Grenze an (§ 9 Abs 3 Satz 2: „können … ausgeschlossen werden“); eine dritte Lesart, „pro Person“ als Summe über alle Karten der Person, ist nicht modelliert.
Rechtsprechung im RIS: nicht gefunden. -/
theorem frage_vier_euro :
    (zeitkartenEntschaedigungNach .jeEinzelmonat ⟨5, 15000, 2, true⟩ true).2 = 0 ∧
    (zeitkartenEntschaedigungNach .gesamtbetragProKarte ⟨5, 15000, 2, true⟩ true).2 = 600 ∧
    (∀ (z : Zeitkarte) (b : Bool),
      (zeitkartenEntschaedigungNach .jeEinzelmonat z b).2 ≤ (zeitkartenEntschaedigungNach .gesamtbetragProKarte z b).2) :=
  ⟨by decide, by decide, einzelmonat_nie_mehr_als_gesamtbetrag⟩

end AustrianLawLean.Fragen.Zeitkarte

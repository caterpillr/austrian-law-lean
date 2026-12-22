import AustrianLawLean.EStG.AbfuhrHaftungAllaussagen

/-!
# Fragen: Abfuhr der Lohnsteuer und Haftung bei Bauleistungen (§§ 79 bis 82a EStG 1988)

Beispielfragen an das Modul `EStG.AbfuhrHaftungAllaussagen`. Die Antworten gelten im Modell (Fassung vom 15. Dezember 2026; Fälligkeit hier ohne Verschiebung gerechnet, nach § 210 Abs 3 BAO
verschiebt sie sich an freien Tagen; das Abrunden des Höchstbetrags ist eine Lesart). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AbfuhrHaftungAllaussagen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.EStG.AbfuhrHaftung
open AustrianLawLean.EStG.AbfuhrHaftungAllaussagen

/-- **Frage:** Ich zahle meinen Mitarbeitern den Lohn für den Vormonat regelmäßig am 15. des Folgemonats aus. Wird die Lohnsteuer dann je nach Auszahlungstag
einmal früher fällig als die Auszahlung?
**Antwort:** Nein. Im Modell (§ 79 Abs 1 Satz 2 EStG, Auszahlungsdaten ab 2000, hier ohne Verschiebung gerechnet; nach § 210 Abs 3 BAO kann der Tag bei freien Tagen nur später liegen) wird die Abfuhr für keine Auszahlung vor dem Tag der Auszahlung fällig,
auch nicht beim Vormonatsbezug: Wer am 15. Juni 2026 den Lohn für Mai zahlt, führt die Lohnsteuer für Mai spätestens am 15. Juni 2026 ab, also am selben Tag. -/
theorem frage_abfuhr_nie_vor_auszahlung :
    (∀ (z : Datum) (f : Bool), 2000 ≤ z.jahr → 1 ≤ z.monat → z.monat ≤ 12 →
      Datum.le z (abfuhrFaelligkeit (einbehaltungsmonat z f).1 (einbehaltungsmonat z f).2) = true) ∧
    einbehaltungsmonat ⟨2026, 6, 15⟩ true = (2026, 5) ∧ abfuhrFaelligkeit 2026 5 = ⟨2026, 6, 15⟩ :=
  ⟨fun z f hj h1 h2 => einbehaltungsmonat_faelligkeit_nicht_vor_zahlung z f hj h1 h2, by decide, by decide⟩

/-- **Frage:** Das Finanzamt hat mich wegen einer ausgebliebenen Lohnsteuerabfuhr erinnert, und ich habe daraufhin gezahlt. Muss es mich nach § 79 Abs 3 EStG trotzdem für den
Rückstand haftbar machen?
**Antwort:** Nein, im Modell (Lesart: die Erinnerung gehört zu beiden Fällen, auch zur unterbliebenen Abfuhr; liest man sie nur zur auffallend geringen Abfuhr, käme es bei unterbliebener Abfuhr auf sie nicht an). Im Modell verlangt die Pflicht des Abs 3 („hat … haftbar zu machen, wenn …“), dass die besondere Erinnerung erfolglos blieb: Ist sie erfolgreich, tritt die Pflicht nach Abs 3
nicht ein, gleich ob die Abfuhr zunächst unterblieb und gleich wie die Wertung „auffallend gering“ ausfällt. Ob eine Inanspruchnahme nach § 82 auf anderem Weg offen bleibt, sagt Abs 3 nicht
und führt das Modell nicht. -/
theorem frage_haftbarmachung_erinnerung_erfolgreich :
    (∀ (u : Bool) (g : AustrianLawLean.Grundlagen.Wertung.Wertung), haftbarMachen u g false = .nein) ∧
    haftbarMachen true .offen false = .nein :=
  ⟨fun u g => (haftbar_machen_faelle u g false).1 rfl, by decide⟩

/-- **Frage:** Als Auftraggeber einer Bauleistung zahle ich den Werklohn in zwei Raten. Ist die Summe der beiden Höchstbeträge der Haftung nach § 82a EStG dann höher als der Höchstbetrag bei einmaliger Zahlung?
**Antwort:** Nein. Im Modell (Lesart: je Rate auf ganze Cent abgerundet und die Höchstbeträge addiert; das Gesetz sagt zur Rundung nichts; Annahme: beide Raten im selben Kalendermonat) ist die Summe der beiden
Höchstbeträge nie höher als der Höchstbetrag auf die Summe und um höchstens einen Cent niedriger, bei Bauleistung und bei Arbeitskräfteüberlassung. Beispiel Bauleistung: zweimal 50 Cent geben 2 + 2 Cent, zusammen 100 Cent
5 Cent. Die Frage betrifft nur die Höhe des Höchstbetrags; welche Abgaben erfasst sind, hängt vom Monat der Leistung ab (`haftungUmfasstAbgabe`), und die Haftung ist außerdem nie höher als die Abgaben des Auftragnehmers. -/
theorem frage_haftung_bauleistung_raten :
    (∀ (a b : Nat) (l : Leistung),
      haftungsHoechstbetragCent a l + haftungsHoechstbetragCent b l ≤ haftungsHoechstbetragCent (a + b) l ∧
      haftungsHoechstbetragCent (a + b) l ≤ haftungsHoechstbetragCent a l + haftungsHoechstbetragCent b l + 1) ∧
    haftungsHoechstbetragCent 50 .bauleistung + haftungsHoechstbetragCent 50 .bauleistung = 4 ∧
    haftungsHoechstbetragCent 100 .bauleistung = 5 :=
  ⟨fun a b l => hoechstbetrag_teilung a b l, by decide, by decide⟩

/-- **Frage:** Ich bin Auftraggeber einer Bauleistung und habe gleichzeitig mit der Zahlung des Werklohns (Auftragssumme 1 000 Euro, gesamtes Entgelt) einen Haftungsbetrag von 49,99 Euro an das Dienstleistungszentrum
bei der Österreichischen Gesundheitskasse überwiesen, einen Cent weniger als 5 % des Werklohns. Das beauftragte Unternehmen steht nicht in der HFU-Gesamtliste. Entfällt meine Haftung?
**Antwort:** Offen. § 82a Abs 1 ordnet die Haftung an; Abs 3 nimmt sie aus, wenn das beauftragte Unternehmen in der HFU-Gesamtliste geführt wird oder der Haftungsbetrag gleichzeitig mit der Leistung an das
Dienstleistungszentrum überwiesen wird. Mit einem Cent weniger ist der volle Haftungsbetrag nicht überwiesen. Abs 3 erklärt außerdem die beiden letzten Sätze des § 67a Abs 3 ASVG für entsprechend
anwendbar; sie sind hier nicht gelesen, und ob eine zu geringe Überweisung die Haftung vermindert, ist nicht geprüft. Das Modell antwortet `offen` und nie `nein`: Die Funktion des Ausgangsmoduls
`AbfuhrHaftung` prüft nur die Ausnahmen, nicht die Haftung dem Grunde nach. Beispiel: Auftragssumme (gesamtes Entgelt) 100 000 Cent, 4 999 Cent überwiesen. -/
theorem frage_haftung_entfaellt_ein_cent_weniger :
    haftungEntfaellt false 4999 100000 .bauleistung true true = .offen ∧
    (∀ (hfu : Bool) (ue w : Nat) (l : Leistung) (g d : Bool), haftungEntfaellt hfu ue w l g d ≠ .nein) :=
  ⟨by decide, fun hfu ue w l g d => (haftung_entfaellt_gdw hfu ue w l g d).2⟩

end AustrianLawLean.Fragen.AbfuhrHaftungAllaussagen

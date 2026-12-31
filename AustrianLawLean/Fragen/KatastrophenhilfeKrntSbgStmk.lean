import AustrianLawLean.KtnKHG.Notfallplaene
import AustrianLawLean.KtnKHG.Entschaedigung
import AustrianLawLean.KtnKHG.Strafen
import AustrianLawLean.SbgKatBeirat.Sitzung
import AustrianLawLean.StmkKatMedaille.Verleihung
import AustrianLawLean.Grundlagen.Datum

/-!
# Fragen: Katastrophenhilfe in Kärnten, Salzburg und der Steiermark

Keine Rechtsauskunft. Siehe README.

Die Antworten gelten nach den geltenden Fassungen am 31. Dezember 2026, soweit die Module nichts anderes sagen. Wo ein Datum vor der
gelesenen Fassung liegt, antwortet das Modell „Das ist offen“.
-/

namespace AustrianLawLean.Fragen.KatastrophenhilfeKrntSbgStmk

open AustrianLawLean.Grundlagen

set_option maxRecDepth 4000

/-- **Frage:** Sie haben in Kärnten am 1. Jänner 2026 einen Schaden durch eine Maßnahme des Einsatzleiters erlitten. Können Sie die
Entschädigung noch am 26. Februar 2026 anmelden? **Antwort:** Ja. Die Frist sind acht Wochen ab dem Schaden, also bis zum 26. Februar 2026
(K-KHG § 8 Abs 5). -/
theorem frage_kh_krnt_anmeldung_frist :
    KtnKHG.Entschaedigung.anmeldungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 26⟩ .offen = .ja := by decide +kernel

/-- **Frage:** Ihr Schaden in Kärnten war am 1. Jänner 2026. Können Sie die Entschädigung am 27. Februar 2026 noch anmelden? **Antwort:**
Nein, die acht Wochen sind vorbei. Anders ist es nur, wenn Sie nicht in der Lage waren, Ihren Anspruch anzumelden
(K-KHG § 8 Abs 5). -/
theorem frage_kh_krnt_anmeldung_nach_frist :
    KtnKHG.Entschaedigung.anmeldungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 27⟩ .ja = .ja ∧
    KtnKHG.Entschaedigung.anmeldungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 27⟩ .nein = .nein := by decide +kernel

/-- **Frage:** Darf die Bezirksverwaltungsbehörde in Kärnten eine Verwaltungsübertretung nach dem Katastrophenhilfegesetz im Jahr 2020 mit
einer Geldstrafe von 3.000 Euro bestrafen? **Antwort:** Nein. Die Strafe darf höchstens 2.180 Euro betragen (K-KHG § 9 Abs 2). Für Taten im Jahr 2001
gilt laut Übergangsbestimmung der Betrag von 30.000 Schilling; für Taten bis 2000 ist das offen, weil die Fassung hier nicht gelesen ist. -/
theorem frage_kh_krnt_strafe_2020 :
    KtnKHG.Strafen.hoechstbetrag ⟨2020, 6, 1⟩ = .euroCent 218000 := by decide +kernel

/-- **Frage:** Ist die Auflage des Entwurfs eines externen Notfallplans in Kärnten vom 1. Jänner bis 10. Februar 2026 (41 Tage) ausreichend?
**Antwort:** Nein. Die Auflage muss mindestens sechs Wochen dauern, also 42 Tage (K-KHG § 2a Abs 5). -/
theorem frage_kh_krnt_auflage_41 :
    KtnKHG.Notfallplaene.auflageReicht ⟨2026, 1, 1⟩ ⟨2026, 2, 10⟩ = .nein := by decide +kernel

/-- **Frage:** Ist der Landes-Katastrophenhilfebeirat in Salzburg beschlussfähig, wenn bei einer ordentlichen Sitzung von 14
stimmberechtigten Mitgliedern nur sechs anwesend sind und die Einladung ordnungsgemäß war? **Antwort:** Nein, zunächst nicht: Es muss
mindestens die Hälfte da sein, also sieben Mitglieder (§ 3 Abs 4 der Geschäftsordnung). Nach 30 Minuten kann die Sitzung trotzdem stattfinden, wenn die Mehrheit der Anwesenden auf Antrag des
Vorsitzes zustimmt. -/
theorem frage_kh_sbg_beschlussfaehig :
    SbgKatBeirat.Sitzung.beschlussfaehigRegulaer .ja 14 6 = .nein ∧
    SbgKatBeirat.Sitzung.beschlussfaehigRegulaer .ja 14 7 = .ja := by decide +kernel

/-- **Frage:** Reicht in Salzburg eine Ladung am 1. Juni 2027 für eine ordentliche Sitzung des
Landes-Katastrophenhilfebeirats am 14. Juni 2027? **Antwort:** Nein. Die Ladung muss mindestens zwei
Wochen vorher erfolgen (§ 3 Abs 2 der Geschäftsordnung); am 15. Juni 2027 wäre es noch rechtzeitig. -/
theorem frage_kh_sbg_ladung :
    SbgKatBeirat.Sitzung.ladungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 14⟩ = .nein ∧
    SbgKatBeirat.Sitzung.ladungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 15⟩ = .ja := by decide +kernel

/-- **Frage:** Kann eine Person in der Steiermark die Bronze-Stufe der Steirischen Katastrophenhilfe-Medaille ein zweites Mal erhalten?
**Antwort:** Nein. Jede Stufe kann nur einmal verliehen werden (§ 1 Abs 3), auch wenn Bronze für mehrmaligen Einsatz gedacht ist. -/
theorem frage_kh_stmk_zweimal_bronze :
    StmkKatMedaille.Verleihung.verleihbar .bronze [.bronze] = .nein := by decide +kernel

/-- **Frage:** Ist in der Steiermark die Verleihung der Katastrophenhilfe-Medaille ausgeschlossen, wenn jemand rechtskräftig zu zwei Jahren unbedingter
Freiheitsstrafe wegen einer vorsätzlichen Tat verurteilt wurde, die von Amts wegen zu verfolgen ist? **Antwort:** Ja, solange die Verurteilung nicht getilgt ist, für Verleihungen ab dem
4. Mai 2019 (§ 1 Abs 4). Bei Verleihungen davor gab es diese Vorschrift nicht: nein. -/
theorem frage_kh_stmk_ausschluss :
    StmkKatMedaille.Verleihung.ausschlussDurchStrafe ⟨2020, 1, 1⟩ true true true true true false = .ja ∧
    StmkKatMedaille.Verleihung.ausschlussDurchStrafe ⟨2019, 5, 3⟩ true true true true true false = .nein := by decide +kernel

end AustrianLawLean.Fragen.KatastrophenhilfeKrntSbgStmk

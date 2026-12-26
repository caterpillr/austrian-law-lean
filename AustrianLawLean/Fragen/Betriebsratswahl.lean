import AustrianLawLean.ArbVG.WahlrechtAllaussagen

/-!
# Fragen: Betriebsratswahl (Wahlrecht, Wahlvorschlag, Sechsmonatsfrist, Funktionsunfähigkeit)

Beispielfragen an die Module `ArbVG.Wahlrecht` und `ArbVG.WahlrechtAllaussagen` (§§ 52, 53, 55, 62 ArbVG).
Die Antworten gelten im Modell (siehe Dateikopf der Module); was dem Modell als Wertung oder Tatsache zugrunde liegt, steht im Sachverhalt der Frage. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Betriebsratswahl

open AustrianLawLean.Grundlagen AustrianLawLean.ArbVG.Wahlrecht AustrianLawLean.ArbVG.WahlrechtAllaussagen
  AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich arbeite seit 31. Jänner 2026 im Betrieb, bin 30 Jahre alt und kein Angehöriger des Inhabers. Die Betriebsratswahl wird am 30. Juli 2026
    ausgeschrieben. Kann ich kandidieren? Und wenn sie einen Tag später ausgeschrieben wird? (Ich bin Arbeitnehmer, kein Heimarbeiter und kein Angehöriger eines Organmitglieds; der Betrieb ist weder neuerrichtet noch ein Saisonbetrieb.)
    **Antwort:** Nein am 30. Juli, ja am 31. Juli (nach dem Modell; der Betrieb ist weder neuerrichtet noch ein Saisonbetrieb). Wählbar ist, wer „seit mindestens
    sechs Monaten“ im Betrieb oder Unternehmen beschäftigt ist (§ 53 Abs 1 Z 2 ArbVG). Das Modell zählt bis zum Tag der Ausschreibung (**Lesart**, `ArbVG.Wahlrecht`)
    und übernimmt aus § 32 Abs 2 AVG nur die Datumszuordnung: sechs Monate nach dem 31. Jänner ist der 31. Juli, 181 Tage später. Diesen Tag selbst wertet das Modell schon
    als erfüllt (der Beginntag zählt mit). § 32 Abs 2 AVG lässt Monatsfristen aber erst „mit dem Ablauf“ dieses Tages enden; wendet man das streng an, wäre der Kandidat erst am
    1. August wählbar und die Schranken lägen bei 182 und 185 Tagen. Das Modell folgt dieser strengeren Lesart nicht; § 53 Abs 1 Z 2 nennt keine Zählregel, und ob § 32 AVG
    (über § 169 ArbVG) für eine Beschäftigungsdauer gilt, ist nicht belegt. Kürzer als 181 Tage reicht für niemanden, 184 Tage genügen immer
    (`sechsMonate_unter_181`, `sechsMonate_ab_184`; bewiesen für gültige Daten ab dem Jahr 2000). Im neuerrichteten Betrieb und im Saisonbetrieb entfällt die Frist (§ 53 Abs 5). -/
theorem frage_kandidatur_sechs_monate :
    wahlbar { beispielKandidat with beschaeftigtSeit := ⟨2026, 1, 31⟩, ausschreibung := ⟨2026, 7, 30⟩ } = nein ∧
    wahlbar { beispielKandidat with beschaeftigtSeit := ⟨2026, 1, 31⟩, ausschreibung := ⟨2026, 7, 31⟩ } = ja ∧
    Datum.toTag ⟨2026, 7, 31⟩ = Datum.toTag ⟨2026, 1, 31⟩ + 181 := by
  decide

open AustrianLawLean.ArbVG.Wahlrecht AustrianLawLean.ArbVG.WahlrechtAllaussagen in
/-- **Frage:** In unserem Betrieb arbeiten 20 Leute. Wir wollen einen Wahlvorschlag einbringen, auf dem alle drei Kandidaten selbst unterschreiben. Reicht das, und wie
    viele Unterschriften brauchen wir noch?
    **Antwort:** Nein, nicht allein. In Betrieben mit weniger als 101 Arbeitnehmern sind doppelt so viele Unterschriften nötig, wie Betriebsratsmitglieder zu wählen sind (bei 20
    Arbeitnehmern drei Mitglieder, also sechs), und Unterschriften von Wahlwerbern zählen nur bis zur Hälfte dieser Zahl (§ 55 Abs 4 ArbVG). Mit drei Unterschriften anderer
    wahlberechtigter Arbeitnehmer und den drei der Kandidaten ist der Vorschlag gültig, mit nur den drei der Kandidaten nicht (`wahlvorschlag_wahlwerber_allein`); es müssen immer
    mindestens so viele Unterstützer unterschreiben, wie Mitglieder zu wählen sind (`wahlvorschlag_iff`). -/
theorem frage_wahlvorschlag_kandidaten_unterschreiben :
    unterschriftenNoetig 20 = some 6 ∧ wahlvorschlagGueltig 20 0 3 = some false ∧ wahlvorschlagGueltig 20 3 3 = some true := by
  decide

open AustrianLawLean.ArbVG.Wahlrecht AustrianLawLean.ArbVG.WahlrechtAllaussagen AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Unser Betriebsrat hat zwei Mitglieder, eines ist ausgetreten. Ist er jetzt funktionsunfähig? Und wie wäre es bei vier Mitgliedern, von denen eines ausgetreten ist? (Kein Ersatzmitglied rückt nach.)
    **Antwort:** Ja bei zwei Mitgliedern (das Indiz des Modells ist `ja`), offen bei vier; ob dadurch die Tätigkeitsdauer endet, beantwortet der Satz nicht (er prüft nur das Indiz des § 62 Z 2, nicht `endetVorzeitig`; ob das Indiz „dauernd funktionsunfähig“ trifft, ist die Lesart unten). Der OGH sagt in RS0050976: „Scheidet bei einem Betriebsrat mit nur zwei Mitgliedern ein Mitglied aus, wird der Betriebsrat
    funktionsunfähig.“ Dass das auch die »dauernde« Funktionsunfähigkeit des § 62 Z 2 ArbVG ist, ist eine **Lesart** des Modells (Spannungen in `ArbVG.Wahlrecht`). Bei vier
    Mitgliedern ist nach dem Wortlaut („unter die Hälfte“) mit drei verbleibenden Mitgliedern die Hälfte nicht unterschritten (erst bei einem verbleibenden: ja); das Modell sagt dann nicht »nein«, sondern »offen«,
    weil die Aufzählung des § 62 Z 2 („insbesondere“) nicht abschließt (`indiz_ab_drei_mitgliedern`, `indiz_ein_ausscheiden`). -/
theorem frage_betriebsrat_ein_mitglied_weg :
    funktionsunfaehigkeitsIndiz 2 1 = ja ∧ funktionsunfaehigkeitsIndiz 4 3 = offen ∧ funktionsunfaehigkeitsIndiz 4 1 = ja := by
  decide

end AustrianLawLean.Fragen.Betriebsratswahl

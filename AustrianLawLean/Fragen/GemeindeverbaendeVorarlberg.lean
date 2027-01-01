import AustrianLawLean.VlbgGemeindeverbaende.Schulerhalterverband
import AustrianLawLean.VlbgGemeindeverbaende.Krankenhausverband
import AustrianLawLean.Grundlagen.Datum

/-!
# Fragen: Gemeindeverbände in Vorarlberg (Schulerhalterverband Sulz-Röthis, Krankenhaus und Altersheim Au)

Beispielfragen zu zwei Vorarlberger Verordnungen über Gemeindeverbände (Gesetzesnummern 20000780, 20000827).
Die Antworten gelten im Modell, für die Fassung im RIS (Geltung 2. Jänner 2027) und mit den dort genannten Lesarten.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindeverbaendeVorarlberg

open AustrianLawLean.Grundlagen (Datum)

/-- **Frage:** Ihre Gemeinde Röthis in Vorarlberg will für die Hauptschule Sulz-Röthis einen Auftrag über 800 Euro im Einzelfall vergeben. Wer entscheidet?
**Antwort:** Der Vorstand des Schulerhalterverbands Sulz-Röthis (§ 7 Abs 2 lit e der Verordnung 20000780), weil der Betrag zwischen 725 und 14.530 Euro liegt. -/
theorem frage_vergabe_800_euro :
    VlbgGemeindeverbaende.Schulerhalterverband.vergabeZustaendigkeit ⟨2027, 1, 1⟩ 80000 true
      = .vorstand := by
  decide

/-- **Frage:** Der Obmann des Schulerhalterverbands Sulz-Röthis in Vorarlberg will einen Auftrag über genau 725 Euro allein vergeben. Darf er das?
**Antwort:** Offen. Der Obmann ist nach § 8 Abs 3 lit e für Beträge bis zu 725 Euro zuständig; bei 724,99 Euro entscheidet er allein. Ob bei genau 725 Euro auch der Vorstand zuständig ist („zwischen 725 Euro und 14.530 Euro“, § 7 Abs 2 lit e), sagt der Text nicht. -/
theorem frage_vergabe_725_euro :
    VlbgGemeindeverbaende.Schulerhalterverband.vergabeZustaendigkeit ⟨2027, 1, 1⟩ 72500 true = .offen
      ∧ VlbgGemeindeverbaende.Schulerhalterverband.vergabeZustaendigkeit ⟨2027, 1, 1⟩ 72499 true = .obmann := by
  decide

/-- **Frage:** Ihre Gemeinde Warth in Vorarlberg hat 1 von 1000 Einwohnern (0,1 %). Wie hoch ist ihr Einwohneranteil für die Kosten sonstiger Insassen des Krankenhauses Au?
**Antwort:** Offen. Der Einwohneranteil wird um einen Prozentpunkt verringert (§ 3 Abs 3 der Verordnung 20000827). Das ergibt einen negativen
Anteil, den der Text nicht regelt. Für Insassen mit gewöhnlichem Aufenthalt gilt der Verpflegstag-Anteil, nicht dieser Schlüssel. -/
theorem frage_warth_einwohneranteil :
    VlbgGemeindeverbaende.Krankenhausverband.angepassterEinwohnerAnteil ⟨2027, 1, 1⟩ 1 1000 .warth = none := by
  decide

/-- **Frage:** Der Gemeindeverband Krankenhaus und Altersheim Au in Vorarlberg hat 12 Mitglieder. Genügen fünf Anwesende aus zwei Gemeinden für einen Beschluss des Verwaltungsausschusses?
**Antwort:** Nein. Der Ausschuss braucht fünf Anwesende aus mindestens drei verbandsangehörigen Gemeinden (§ 7 Abs 2 der Verordnung 20000827). -/
theorem frage_ausschuss_zwei_gemeinden :
    VlbgGemeindeverbaende.Krankenhausverband.ausschussBeschlussfaehig true 5 2 = false := by
  decide

end AustrianLawLean.Fragen.GemeindeverbaendeVorarlberg
